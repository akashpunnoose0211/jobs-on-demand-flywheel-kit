-- =====================================================================
-- Your inbox: what your AI adds to your records (Supabase)
-- Jobs-On-Demand Flywheel Kit · part of piece 11, Your Records Setup Guide
--
-- For your AI, not for you to type. setup/YOUR-INBOX.md says when to run it.
-- Run it only in YOUR records project, after the Data Agent's tables exist
-- and after your job software is linked (setup/LINK-YOUR-JOB-SOFTWARE.md).
--
-- It adds four tables and one view. It changes nothing that is already there.
--   inbox_messages  every message, both ways, whatever it came through
--   inbox_state     "mark it done" and "hand to a person", one row per person
--   inbox_team      who may open the inbox (each signs in with their email)
--   inbox_outbox    replies typed in the inbox, waiting for your texting software
--   inbox_people    the view the page reads: one row per person
--
-- AI: before you run this, read your real table and column names. Fix ONLY the
-- block marked "MATCH THIS TO YOUR RECORDS" near the end. Run it once in a test
-- copy first if you can. Every statement is safe to run twice.
-- =====================================================================


-- 1. Every message, both ways -------------------------------------------
create table if not exists public.inbox_messages (
  id            bigint generated always as identity primary key,
  contact_id    text not null,          -- the same id your contacts table uses
  channel       text not null check (channel in ('text','facebook','instagram','jobsoftware','email','call')),
  direction     text not null check (direction in ('in','out')),
  sender_kind   text not null check (sender_kind in ('customer','team','agent')),
  sender_name   text,                   -- "Sam", "Booking agent", the customer's name
  automatic     boolean not null default false,   -- sent by an agent or a workflow, not typed
  subject       text,                   -- email only
  body          text not null default '',
  sent_at       timestamptz not null,
  source_system text not null,          -- 'gohighlevel', 'jobber', 'servicetitan', 'dripjobs', 'email'
  source_id     text not null,          -- that system's own message id
  is_test       boolean not null default false,
  saved_at      timestamptz not null default now(),
  unique (source_system, source_id)     -- the same message is never saved twice
);
create index if not exists inbox_messages_contact_time on public.inbox_messages (contact_id, sent_at);
create index if not exists inbox_messages_time on public.inbox_messages (sent_at);


-- 2. Mark it done, hand to a person -------------------------------------
create table if not exists public.inbox_state (
  contact_id  text primary key,
  done_at     timestamptz,             -- leaves "Waiting on us" until they write again
  done_by     text,
  handed_to   text,                    -- a name from inbox_team
  handed_at   timestamptz,
  handed_by   text,
  updated_at  timestamptz not null default now()
);


-- 3. Who may open the inbox ---------------------------------------------
create table if not exists public.inbox_team (
  email   text primary key,            -- the email they sign in with
  name    text not null,
  role    text,
  active  boolean not null default true
);


-- 4. Replies typed in the inbox -----------------------------------------
-- The page only writes here. Your AI's link reads new rows, sends each one
-- through your texting software, and marks it sent or failed.
create table if not exists public.inbox_outbox (
  id          bigint generated always as identity primary key,
  contact_id  text not null,
  channel     text not null check (channel in ('text','facebook','instagram','email')),
  body        text not null check (length(btrim(body)) > 0),
  typed_by    text not null default coalesce(auth.jwt() ->> 'email', 'unknown'),
  typed_at    timestamptz not null default now(),
  status      text not null default 'waiting' check (status in ('waiting','sent','failed')),
  sent_at     timestamptz,
  error       text
);
create index if not exists inbox_outbox_waiting on public.inbox_outbox (typed_at) where status = 'waiting';


-- 5. Only signed-in team members can read or write ----------------------
create or replace function public.inbox_is_team() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.inbox_team t
    where t.active and lower(t.email) = lower(coalesce(auth.jwt() ->> 'email', ''))
  );
$$;

alter table public.inbox_messages enable row level security;
alter table public.inbox_state    enable row level security;
alter table public.inbox_team     enable row level security;
alter table public.inbox_outbox   enable row level security;

drop policy if exists inbox_messages_read on public.inbox_messages;
create policy inbox_messages_read on public.inbox_messages
  for select to authenticated using (public.inbox_is_team());

drop policy if exists inbox_state_all on public.inbox_state;
create policy inbox_state_all on public.inbox_state
  for all to authenticated using (public.inbox_is_team()) with check (public.inbox_is_team());

drop policy if exists inbox_team_read on public.inbox_team;
create policy inbox_team_read on public.inbox_team
  for select to authenticated using (public.inbox_is_team());

drop policy if exists inbox_outbox_add on public.inbox_outbox;
create policy inbox_outbox_add on public.inbox_outbox
  for insert to authenticated with check (public.inbox_is_team() and status = 'waiting');

drop policy if exists inbox_outbox_read on public.inbox_outbox;
create policy inbox_outbox_read on public.inbox_outbox
  for select to authenticated using (public.inbox_is_team());
-- Messages are written only by your AI's links, with the secret key, which
-- skips these rules. Nobody signed in to the page can change a message.


-- 6. The view the page reads: one row per person ------------------------
-- MATCH THIS TO YOUR RECORDS (AI: this is the only part you edit).
-- The Data Agent's tables hold people, visits and jobs. Map each column
-- below to the real name in your records. If a column does not exist,
-- leave it as null; the page shows "Not on file".
create or replace view public.inbox_people
with (security_invoker = true) as
with person as (
  select
    c.id::text              as contact_id,
    c.full_name             as name,        -- or first_name || ' ' || last_name
    c.phone                 as phone,
    c.city                  as town,
    c.first_source          as source,      -- the first source, never overwritten
    c.asked_for             as asked_for,   -- the job in their words (Notes / Project Type)
    c.assigned_to           as assigned,
    c.next_step             as next_step,
    c.next_step_due::text   as next_step_due,
    (c.stop_bot is not true) as agent_on    -- true unless the contact is tagged stop bot
  from public.contacts c
),
visit as (
  select b.contact_id::text as contact_id, max(b.visit_at) as visit_at
  from public.bookings b group by 1
),
job as (
  select j.contact_id::text as contact_id,
         max(j.quote_sent_at)   as quote_sent_at,
         max(j.quote_amount)    as quote_amount,
         max(j.signed_at)       as signed_at,
         max(j.finished_at)     as finished_at
  from public.jobs j group by 1
)
-- END OF MATCH THIS TO YOUR RECORDS
select
  p.contact_id, p.name, p.phone, p.town, p.source, p.asked_for, p.assigned,
  p.next_step, p.next_step_due, p.agent_on,
  case
    when j.finished_at   is not null then 'finished'
    when j.signed_at     is not null then 'won'
    when j.quote_sent_at is not null then 'quoted'
    when v.visit_at      is not null then 'booked'
    else 'new'
  end as stage,
  case when j.quote_amount is not null then '$' || to_char(j.quote_amount, 'FM999,999,990') end as quote,
  case when v.visit_at is not null then to_char(v.visit_at, 'Dy DD Mon, HH12:MI AM') end as visit,
  s.handed_to, s.done_at
from person p
left join visit v on v.contact_id = p.contact_id
left join job   j on j.contact_id = p.contact_id
left join public.inbox_state s on s.contact_id = p.contact_id
-- Only people who have written or been written to in the last 90 days.
where exists (
  select 1 from public.inbox_messages m
  where m.contact_id = p.contact_id and not m.is_test
    and m.sent_at > now() - interval '90 days'
);
-- The view reads with the signed-in person's own rights (security_invoker),
-- so your contacts, bookings and jobs tables need a read rule for the team too.
-- AI: add one "for select to authenticated using (public.inbox_is_team())"
-- rule on each of those three tables, if they do not already have one.
