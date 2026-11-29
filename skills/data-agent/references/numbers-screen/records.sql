-- =====================================================================
-- YOUR NUMBERS SCREEN: what your AI sets up in your records
-- Jobs-On-Demand Flywheel Kit · part of The Data Agent (piece 8)
--
-- Who runs this: your AI, on day 2, in your own records (your Supabase
-- project, in its SQL editor). The Data Agent file, "Set up your numbers
-- screen", walks it through.
--
-- What it makes:
--   1. Three small settings tables: your business name and time zone,
--      which first source belongs to which row group on the screen, and
--      your weekly targets.
--   2. A private "numbers" area with saved views that turn your records
--      into weekly counts, by source.
--   3. One question the screen asks: numbers_screen(). It hands back
--      weekly totals only. No names, no phone numbers, no messages.
--
-- Safe to run twice. It never deletes or changes a customer record.
-- =====================================================================


-- ---------------------------------------------------------------------
-- 0. A private area for the screen's saved views.
--    It is not open to the web. Only numbers_screen() below is.
-- ---------------------------------------------------------------------
create schema if not exists numbers;
revoke all on schema numbers from public;
revoke all on schema numbers from anon, authenticated;


-- ---------------------------------------------------------------------
-- 1. Settings. Your AI fills these from Your Business Numbers Sheet.
-- ---------------------------------------------------------------------
create table if not exists numbers.screen_settings (
  id           int primary key default 1 check (id = 1),
  business_name text not null default 'My business',   -- [BUSINESS NAME]
  time_zone    text not null default 'America/New_York', -- [TIME ZONE]
  weeks_shown  int  not null default 12                 -- columns on the grid
);
insert into numbers.screen_settings (id) values (1) on conflict (id) do nothing;

-- Which first source goes in which row group on the screen.
-- first_source must be written exactly as it is in your records.
-- A first source missing from this list shows as "Other".
create table if not exists numbers.screen_sources (
  first_source text primary key,
  group_key    text not null,     -- short code, no spaces
  group_name   text not null,     -- what the screen shows
  short_name   text not null,     -- the label at the end of each graph line
  paid         boolean not null default false,  -- true if it has ad spend
  sort_order   int not null default 100
);
insert into numbers.screen_sources values
  ('Facebook ads',            'paid_social',    'Facebook and Instagram ads',     'Facebook',       true,  1),
  ('Instagram',               'paid_social',    'Facebook and Instagram ads',     'Facebook',       true,  1),
  ('Google search ads',       'google_ads',     'Google search ads',              'Google ads',     true,  2),
  ('Google pay per lead ads', 'google_ppl',     'Google pay per lead ads',        'Google pay per lead', true, 3),
  ('Google Business listing', 'google_listing', 'Google listing and free search', 'Listing',        false, 4),
  ('Google free search',      'google_listing', 'Google listing and free search', 'Listing',        false, 4),
  ('Referral',                'referral',       'Referrals and past customers',   'Referrals',      false, 5),
  ('Returning customer',      'referral',       'Referrals and past customers',   'Referrals',      false, 5),
  ('Mailer',                  'print',          'Mailers and yard signs',         'Print',          false, 6),
  ('Yard sign',               'print',          'Mailers and yard signs',         'Print',          false, 6)
on conflict (first_source) do nothing;

-- Your weekly targets, for one full week, all sources together.
-- Metric names the screen knows: spend, clicks, leads, qualified, booked,
-- showed, quoted, signed, average_job, cash_collected, cost_per_lead,
-- cost_per_booked, revenue_per_dollar, minutes_to_first_reply, lead_rate.
-- Leave one out and the screen works it out from the others where it can.
create table if not exists numbers.screen_targets (
  metric   text primary key,
  per_week numeric not null
);


-- ---------------------------------------------------------------------
-- 2. THE ONLY PART YOUR AI MAY NEED TO CHANGE.
--    These five views point the screen at your records. They are written
--    for the tables The Data Agent builds (contacts, bookings, jobs,
--    payments, ad_results). If your records use other table or column
--    names, your AI changes the "from" and the column names here, and
--    nothing below this block.
-- ---------------------------------------------------------------------

-- Every person who ever reached you, with their first source.
-- lead_at is empty for an inquiry with no phone and no email yet.
create or replace view numbers.screen_contacts as
select
  c.id            as contact_id,
  c.first_source  as first_source,
  case when c.phone is not null or c.email is not null
       then c.created_at end as lead_at,
  c.qualified_at  as qualified_at,
  c.first_reply_at as first_reply_at
from public.contacts c;

-- Every appointment: when it was booked, when the visit is, what happened.
-- visit_outcome is one of: held, no-show, cancelled, moved.
create or replace view numbers.screen_bookings as
select
  b.contact_id    as contact_id,
  b.booked_at     as booked_at,
  b.visit_date    as visit_date,
  b.visit_outcome as visit_outcome
from public.bookings b;

-- Quotes and signed work, usually copied in from your job software.
create or replace view numbers.screen_jobs as
select
  j.contact_id    as contact_id,
  j.quote_sent_at as quote_sent_at,
  j.signed_at     as signed_at,
  j.signed_amount as signed_amount
from public.jobs j;

-- Money in: every payment, from your job software or payment account.
create or replace view numbers.screen_payments as
select
  p.contact_id as contact_id,
  p.paid_at    as paid_at,
  p.amount     as amount
from public.payments p;

-- Ad spend and clicks, one row per ad per day.
-- source must use the same words as first_source (for example "Facebook ads").
create or replace view numbers.screen_ad_days as
select
  a.day    as day,
  a.source as first_source,
  a.spend  as spend,
  a.clicks as clicks
from public.ad_results a;


-- ---------------------------------------------------------------------
-- 3. Every event, in the week it happened (Monday to Sunday, your time).
--    Booked counts in the week it was booked, showed in the week of the
--    visit, signed in the week it was signed, cash in the week it came in.
-- ---------------------------------------------------------------------
create or replace view numbers.screen_events as
with tz as (select time_zone from numbers.screen_settings where id = 1)
-- leads
select date_trunc('week', c.lead_at at time zone tz.time_zone)::date as week_start,
       c.first_source, 'leads'::text as metric, 1::numeric as value
from numbers.screen_contacts c, tz
where c.lead_at is not null
union all
-- qualified
select date_trunc('week', c.qualified_at at time zone tz.time_zone)::date,
       c.first_source, 'qualified', 1
from numbers.screen_contacts c, tz
where c.qualified_at is not null
union all
-- minutes from a new lead to the first reply
select date_trunc('week', c.lead_at at time zone tz.time_zone)::date,
       c.first_source, 'reply_minutes',
       extract(epoch from (c.first_reply_at - c.lead_at)) / 60.0
from numbers.screen_contacts c, tz
where c.lead_at is not null and c.first_reply_at is not null
union all
-- booked
select date_trunc('week', b.booked_at at time zone tz.time_zone)::date,
       c.first_source, 'booked', 1
from numbers.screen_bookings b
join numbers.screen_contacts c on c.contact_id = b.contact_id, tz
where b.booked_at is not null
union all
-- showed: the visit happened
select date_trunc('week', b.visit_date at time zone tz.time_zone)::date,
       c.first_source, 'showed', 1
from numbers.screen_bookings b
join numbers.screen_contacts c on c.contact_id = b.contact_id, tz
where b.visit_outcome = 'held' and b.visit_date is not null
union all
-- quoted
select date_trunc('week', j.quote_sent_at at time zone tz.time_zone)::date,
       c.first_source, 'quoted', 1
from numbers.screen_jobs j
join numbers.screen_contacts c on c.contact_id = j.contact_id, tz
where j.quote_sent_at is not null
union all
-- signed (count)
select date_trunc('week', j.signed_at at time zone tz.time_zone)::date,
       c.first_source, 'signed', 1
from numbers.screen_jobs j
join numbers.screen_contacts c on c.contact_id = j.contact_id, tz
where j.signed_at is not null
union all
-- signed (dollars)
select date_trunc('week', j.signed_at at time zone tz.time_zone)::date,
       c.first_source, 'signed_value', coalesce(j.signed_amount, 0)
from numbers.screen_jobs j
join numbers.screen_contacts c on c.contact_id = j.contact_id, tz
where j.signed_at is not null
union all
-- cash collected
select date_trunc('week', p.paid_at at time zone tz.time_zone)::date,
       c.first_source, 'cash_collected', coalesce(p.amount, 0)
from numbers.screen_payments p
left join numbers.screen_contacts c on c.contact_id = p.contact_id, tz
where p.paid_at is not null
union all
-- ad spend
select date_trunc('week', a.day)::date, a.first_source, 'spend', coalesce(a.spend, 0)
from numbers.screen_ad_days a
union all
-- clicks
select date_trunc('week', a.day)::date, a.first_source, 'clicks', coalesce(a.clicks, 0)
from numbers.screen_ad_days a;


-- ---------------------------------------------------------------------
-- 4. The weekly scoreboard: one row per week per source group.
--    The Data Agent's Monday numbers, Friday review and alerts read this
--    same view, so the screen and the alerts always agree.
-- ---------------------------------------------------------------------
create or replace view numbers.screen_weekly as
select
  e.week_start,
  coalesce(s.group_key, 'other') as group_key,
  coalesce(sum(e.value) filter (where e.metric = 'spend'), 0) as spend,
  sum(e.value) filter (where e.metric = 'clicks')             as clicks,
  count(*)     filter (where e.metric = 'leads')              as leads,
  count(*)     filter (where e.metric = 'qualified')          as qualified,
  count(*)     filter (where e.metric = 'booked')             as booked,
  count(*)     filter (where e.metric = 'showed')             as showed,
  count(*)     filter (where e.metric = 'quoted')             as quoted,
  count(*)     filter (where e.metric = 'signed')             as signed,
  coalesce(sum(e.value) filter (where e.metric = 'signed_value'), 0)   as signed_value,
  coalesce(sum(e.value) filter (where e.metric = 'cash_collected'), 0) as cash_collected,
  round(avg(e.value) filter (where e.metric = 'reply_minutes'), 1)     as minutes_to_first_reply
from numbers.screen_events e
left join numbers.screen_sources s on s.first_source = e.first_source
where e.week_start is not null
group by 1, 2;


-- ---------------------------------------------------------------------
-- 5. The one question the screen asks. It returns the same shape as
--    example-data.json, so the page needs no other change.
-- ---------------------------------------------------------------------
create or replace function public.numbers_screen()
returns json
language sql
stable
security definer
set search_path = numbers, public
as $$
with st as (
  select * from numbers.screen_settings where id = 1
),
today as (
  select (now() at time zone st.time_zone)::date as d, st.time_zone, st.weeks_shown from st
),
wk as (
  select gs::date as week_start
  from today,
       generate_series(date_trunc('week', today.d) - ((today.weeks_shown - 1) * interval '1 week'),
                       date_trunc('week', today.d),
                       interval '1 week') gs
),
groups as (
  select group_key,
         min(group_name) as group_name,
         min(short_name) as short_name,
         bool_or(paid)   as paid,
         min(sort_order) as sort_order
  from numbers.screen_sources
  group by group_key
),
year_rows as (
  select w.group_key,
         sum(w.spend) as spend, sum(w.clicks) as clicks, sum(w.leads) as leads,
         sum(w.qualified) as qualified, sum(w.booked) as booked, sum(w.showed) as showed,
         sum(w.quoted) as quoted, sum(w.signed) as signed, sum(w.signed_value) as signed_value,
         sum(w.cash_collected) as cash_collected
  from numbers.screen_weekly w, today
  where w.week_start >= date_trunc('year', today.d)::date
  group by w.group_key
),
year_reply as (
  select coalesce(s.group_key, 'other') as group_key,
         round(avg(e.value), 1) as minutes_to_first_reply
  from numbers.screen_events e
  left join numbers.screen_sources s on s.first_source = e.first_source, today
  where e.metric = 'reply_minutes' and e.week_start >= date_trunc('year', today.d)::date
  group by 1
)
select json_build_object(
  'example', false,
  'business_name', (select business_name from st),
  'updated_at', now(),
  'week_starts_on', 'Monday',
  'sources', (select coalesce(json_agg(json_build_object(
                 'key', g.group_key, 'name', g.group_name,
                 'short', g.short_name, 'paid', g.paid) order by g.sort_order), '[]'::json)
              from groups g),
  'targets_per_week', (select coalesce(json_object_agg(t.metric, t.per_week), '{}'::json)
                       from numbers.screen_targets t),
  'weeks', (select coalesce(json_agg(json_build_object(
               'week_start', wk.week_start,
               'days_counted', least(7, (select d from today) - wk.week_start + 1),
               'by_source', (select coalesce(json_object_agg(w.group_key, json_build_object(
                                 'spend', w.spend, 'clicks', w.clicks, 'leads', w.leads,
                                 'qualified', w.qualified, 'booked', w.booked, 'showed', w.showed,
                                 'quoted', w.quoted, 'signed', w.signed,
                                 'signed_value', w.signed_value, 'cash_collected', w.cash_collected,
                                 'minutes_to_first_reply', w.minutes_to_first_reply)), '{}'::json)
                             from numbers.screen_weekly w
                             where w.week_start = wk.week_start)
             ) order by wk.week_start), '[]'::json)
            from wk),
  'year_totals', (select coalesce(json_object_agg(y.group_key, json_build_object(
                     'spend', y.spend, 'clicks', y.clicks, 'leads', y.leads,
                     'qualified', y.qualified, 'booked', y.booked, 'showed', y.showed,
                     'quoted', y.quoted, 'signed', y.signed,
                     'signed_value', y.signed_value, 'cash_collected', y.cash_collected,
                     'minutes_to_first_reply', r.minutes_to_first_reply)), '{}'::json)
                  from year_rows y
                  left join year_reply r on r.group_key = y.group_key)
);
$$;

-- The screen's read-only key may ask this one question, and nothing else.
revoke all on function public.numbers_screen() from public;
grant execute on function public.numbers_screen() to anon, authenticated;


-- ---------------------------------------------------------------------
-- 6. Checks your AI runs after setup (read only).
-- ---------------------------------------------------------------------
-- Every first source in your records has a row group (empty is good):
--   select distinct first_source from numbers.screen_contacts
--   where first_source not in (select first_source from numbers.screen_sources);
-- Last week, by source:
--   select * from numbers.screen_weekly
--   where week_start = date_trunc('week', now())::date - 7 order by group_key;
-- What the screen will get:
--   select public.numbers_screen();
