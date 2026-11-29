# The Data Agent
**The Jobs-On-Demand Flywheel Kit · piece 8 of 14 · Data · agent 5 of 5 · installed on day 2**

> The Data Agent keeps your records: where every lead, visit and dollar came from. It gives you a weekly scoreboard and alerts you when important numbers start dropping. It goes in first, on day 2, so every agent after it is counted from its first day.

## What this agent does
- Copies every lead, booking, quote, signed job and payment into your records, every 15 minutes. Your records are your own database, kept in Supabase.
- Records each lead's first source, never overwritten, so every visit, signed job and dollar counts back to the source and the exact ad that brought it in.
- Gives you a weekly scoreboard: your numbers screen. It shows every step from ad spend and clicks to cash collected, week by week, against your targets. A second tab graphs each source.
- Alerts [NUMBERS ALERT LIST] when a watched number gets worse two weeks in a row, or drops below the floor you set.
- Sends you the Monday numbers and drafts a Friday review that calls each ad keep, fix, rotate or pause. You decide.
- Hands the Ads Agent (agent 4) the rows for each ad, which it uses to move ad spend.
- Logs every decision and every failure, so the same mistake is not paid for twice.

It never messages customers. It never changes a live ad, a budget, or anything a person recorded.

## Your setup quiz
Answer these in a few words each, and paste the answers to your AI. It sets up the rest of this agent around them, and saves them in Your Business Numbers Sheet (`MY-NUMBERS.md`).

1. **What do you run your jobs in?** (Jobber, ServiceTitan, DripJobs, GoHighLevel only, or other.) Your answer from day 1 (`setup/LINK-YOUR-JOB-SOFTWARE.md`) is enough. If your job software already shows quotes, signed jobs or payments in its own reports, the AI still copies them into your records, but it never asks your team to type them twice.
2. **Where do you run ads today?** (Facebook, Google search ads, Google pay per lead ads, nowhere.) The AI pulls spend and clicks from each one.
3. **Where else do jobs come from?** (Google listing, referrals, past customers, mailers, yard signs.) Keep only what you use. These become your first-source list.
4. **Who records what happened at each visit?** Usually your sales rep ([REP NAME]). Held, no-show, cancelled or moved, the same day.
5. **Who types the signed amount if your job software can't send it?** ([SALES OWNER].)
6. **Your weekly targets for one full week:** leads, booked appointments, signed jobs, cash collected and ad spend. Guesses are fine. Mark them `(guess)`.
7. **Which numbers should alert you, and at what floor?** Start with three: booked appointments, cost per booked appointment, and signed jobs with a named source. Who gets the alert ([NUMBERS ALERT LIST]), and when may alerts go out ([ALERT HOURS])?
8. **When do you want the Monday numbers and the Friday review?** ([REVIEW TIME] for Friday.)

## What you need before you start
- **Your records**, set up on day 1 (`setup/SETUP-SUPABASE.md`). The free Supabase plan is enough to start.
- **Your job software linked both ways** (`setup/LINK-YOUR-JOB-SOFTWARE.md`, day 1). Quote sent, won, finished and paid come back into GoHighLevel as tags and fields. This agent copies them into your records.
- **GoHighLevel**, on the $97 plan from day 1, with the key your AI already has.
- **Your ad accounts:** Facebook, and Google Ads if you run it. You give your AI a read-only way in when it asks.
- **Your AI (ChatGPT or Claude)**, and a password manager for every key.
- **If you want them: extra tracking phone numbers.** Each one rings your normal office line and records which ad, mailer or sign the caller saw. GoHighLevel sells these. Without them, the person who answers asks how the caller heard of you.
- From Your Business Numbers Sheet: [BUSINESS NAME], [TIME ZONE], [AVERAGE SOLD JOB], [COST PER APPOINTMENT LINE], [ALERT CHANNEL], [NUMBERS ALERT LIST], [ALERT HOURS], your floors, your weekly targets, [OUTCOME CHECK TIME] and [REVIEW TIME].

Some rows on your numbers screen stay empty until the agent that fills them goes live on days 3 to 7. That is expected. The screen fills in as each agent switches on.

## How to install it
This is day 2 of The 7-Day Installation Guide, right after day 1 (software, your records, and your job software link). Type **"install my data agent"**, or use the paste prompt at the end of `INSTALL-GUIDE.md`. Answer the setup quiz first. Plan on about 4 hours with your AI, then 20 minutes every Friday.

## Step by step

**Part 1: what every lead carries**

1. `You + AI` **Give every source its own trackable path.** AI adds one permanent "First Source" field in GoHighLevel, with a fixed list to pick from. Start from your quiz answer 3: Facebook ads, Instagram, Google search ads, Google pay per lead ads, Google Business listing, Google free search, Referral, Returning customer, Mailer, Yard sign. Keep only what you use. Whoever answers a new call asks how they heard of you and picks from the list. If you use tracking numbers, buy one each for the sources that matter. AI makes one QR code or short link for each print piece. The Reviews Agent's source tags (agent 3) count as first sources too.
   Done when: the field exists with your list, and a second contact from a new source does not change it.

2. `You + AI` **Make every lead traceable to one ad.** AI drafts plain names for everything you run. You approve before any live ad is renamed.
   - Campaign: `[MARKET] - [TRADE] - [OFFER] - [MONTH YEAR]`
   - Ad set: `[MARKET] - [AUDIENCE] - [BUDGET] - [VERSION]`
   - Ad: `[PROBLEM] - [AD TYPE] - [VERSION]`

   [MARKET] is the area the ad runs in, in one or two words (for example: "North Dallas"). No "Copy of Copy of" stays live. Each new contact gets stamped with the source, the campaign and the exact ad, using short labels at the end of each ad link. An ad that opens a Messenger chat has no link: the source comes from the ad details GoHighLevel saves with the conversation. An instant form passes the ad name with the form.
   Done when: a test lead from each live ad shows the source, the campaign and the exact ad on its contact.

3. `You + AI` **Give every lead a record from first source to dollars.** AI makes these fields on each contact today, so each agent finds them ready on its day. The quote, signed and paid fields may already exist from your day 1 link; the AI reuses them and never makes a second copy.

   | Field | Filled by | When |
   |---|---|---|
   | First Source, Campaign, Ad | Automatic, from the ad or the tracking number. On a call, the person who answers. | First contact |
   | First Reply At | Automatic: the time of the first reply to a new lead, by a person or an agent | First reply |
   | Preferred Contact (text, call or email) | The Booking Agent asks, or the person who answers | First conversation |
   | Qualified At (and tag `qualified`) | The Booking Agent (agent 1) | During the first conversation |
   | Booked At, Visit Date (and tag `booked`) | The calendar booking. An automation copies the appointment time into Visit Date. | When the visit is booked |
   | Visit Outcome (held / no-show / cancelled / moved) | The rep on that visit ([REP NAME]). If moved, the new time goes in Visit Date. | The same day as the visit |
   | Quote Sent At, Quote Amount | Your job software link. If your software can't send it, the rep. | When the quote goes out |
   | Decision Status (won / lost), Signed Date, Signed Amount | Your job software link. If not, [SALES OWNER]. | The day the homeowner signs |
   | Job Completed At | Your job software link, where it allows. If not, the crew lead. | The day the job is finished |
   | Paid At, Paid Amount | Your job software link. If not, the Friday export (see step 5). | When money comes in |
   | Review Requested At | The Reviews Agent (agent 3) | When the review ask goes out |

   Done when: every field exists on your test contact, each has a named filler, and a test booking fills Visit Date.

4. `AI` **Build the missing-outcome alert.** One GoHighLevel workflow. At [OUTCOME CHECK TIME] each day, for every visit today with Visit Outcome empty, it sends the "No-outcome alert" to the rep on that visit. No Outcome Yet counts the visits still empty. If your alerts can't reach a phone, it makes a task for the rep, checked daily by a named person.
   Done when: your test contact, booked for today with no outcome, gets the alert on your own phone at the check time (for the test, set the time a few minutes ahead). A test contact whose outcome is filled first gets none.

**Part 2: your records**

5. `You + AI` **Fill your records.** In your Supabase project, AI creates these tables and explains each in plain words. Every kit starts from the same layout, so every agent and the numbers screen read the same names.
   - `contacts`: one row per person who ever reached you, with every field from step 3 (first_source, campaign, ad, phone, email, created_at, first_reply_at, preferred_contact, qualified_at, visit_outcome, quote_sent_at, quote_amount, signed_at, signed_amount, job_completed_at, paid_at, paid_amount).
   - `bookings`: one row per appointment (contact_id, booked_at, visit_date, visit_outcome).
   - `jobs`: one row per quote (contact_id, quote_sent_at, quote_amount, signed_at, signed_amount, job_completed_at).
   - `payments`: one row per payment (contact_id, paid_at, amount). A new row each time Paid At changes, so two payments on one job count twice, never once.
   - `conversations`: what was said, for the Failure Log.
   - `ad_results`: one row per ad per day (day, source, campaign, ad, spend, clicks).
   - `decision_log`, `failure_log`, `alert_log`: the three logs (steps 8, 11 and 12).

   Then AI builds a timed job (Supabase has one built in) that runs every 15 minutes. It fetches only contacts changed in GoHighLevel since the last good run, with every step 3 field, and updates the same row each time, so there is never a duplicate.
   - If your job software can only send a weekly export (`setup/LINK-YOUR-JOB-SOFTWARE.md`, Part 4), the AI reads that file every Friday before the review and fills the same columns.
   Done when: you change your test contact's Visit Outcome, wait one 15-minute cycle, and see its row update in your records. A test payment shows as one row in `payments` with the right amount.

6. `AI` **Connect your ad accounts.** A second job runs daily at 6 AM. It pulls yesterday's spend and clicks for each ad, from Facebook and from Google Ads if you run it, into `ad_results`. The `source` column uses the same words as your First Source list (for example "Facebook ads").
   - If your Facebook key has an end date, the AI saves the date and sends you the "Key alert" 7 days before it runs out, so the numbers never go quiet. Once the Ads Agent is in (day 7), its "Facebook key running out" alert does this job, and the "Key alert" is switched off, so you get one warning, not two.
   Done when: yesterday's spend in your records matches each ad account to the cent. If not, the date range or time zone is off.

**Part 3: your numbers screen**

7. `You + AI` **Set up your numbers screen.** See "Set up your numbers screen" below. It is the weekly scoreboard: one grid, week by week, from ad spend and clicks to cash collected, plus a graphs tab.
   Done when: the screen opens with your own numbers, the example banner is gone, and its numbers match your records for last week.

**Part 4: the weekly rhythm**

8. `You + AI` **Set the trend alerts.** You write a floor in Your Business Numbers Sheet for each number you want watched. AI copies the watch list into your records: each number, which way is worse, its floor and a named person.
   Done when: on three made-up weeks, a number that got worse twice gives the two-week alert, a number past its floor gives the floor alert, steady numbers give none, and each alert is in `alert_log`.

9. `AI` **Send the trend alerts by themselves.** A third job runs every Friday before [REVIEW TIME], inside [ALERT HOURS]. It reads last week's row from the same saved view the numbers screen uses (`numbers.screen_weekly`), checks the trend rule, sends each alert to [NUMBERS ALERT LIST] through [ALERT CHANNEL], and saves it in `alert_log`. If your alert tool can't send by itself, the alerts go at the top of the Friday draft instead.
   Done when: a made-up week that breaks the rule sends the alert to your phone with nobody typing, and it shows in `alert_log`.

10. `You + AI` **Run the Friday review.** Every Friday at [REVIEW TIME], 20 minutes. AI reads last week from your records, checks the alerts, then drafts a call for each live ad. You decide. Every call goes in `decision_log`. Spend comes from each ad account's billing page; if the billing total and the ad report differ, the AI lists the gap. The Ads Agent reads each ad's Spend, Booked and Cost per booked appointment from the same view.
    Done when: a made-up week with three ads gives a draft with a keep, fix, rotate, pause or "not tested yet" call on each, with a one-sentence reason, logged in `decision_log`.

11. `AI` **Start the Decision Log.** Columns: date, ad or change, call, reason, who decided.
    Done when: the table exists and the step 10 test call is in it.

12. `AI` **Start the Failure Log.** This is the kit's one failure log; no other agent keeps its own. Columns: date, lead, who took over, lead source, what the agent did, what the customer said, what was missing or wrong, what a person did, was the lead saved, fix needed. Every takeover from the Booking Agent or the Follow-Up Agent gets a row.
    Done when: the table exists and a test takeover has a row that names the exact failure.

13. `You` **Set the safety rules.** Each team member gets their own logins; nobody shares a password; every key lives in the password manager. Supabase's free plan has no automatic backups, so your AI sets up a scheduled weekly export from day one. Name one person who owns this agent.
    Done when: the weekly backup shows as scheduled, no shared passwords exist, and one owner is named in writing.

**Checks for your first month.** These need real weeks, so they do not hold up your install. Your AI puts them on your Friday list and ticks them off as they pass:
- Two real Fridays in a row with every live ad called and logged.
- Pick any job sold after tracking went live, and name the exact ad behind it in under 60 seconds.
- After four Fridays, the AI drafts Friday's calls from the last four reviews, and you only judge the close calls.

## Set up your numbers screen
Your numbers screen is the `numbers-screen/` folder in your kit. It is one page with two tabs:
- **Week by week:** one column per week, newest first. Rows run from ad spend and clicks, through leads, qualified, booked, showed, quoted and signed, to cash collected, with the rate between each step. It has a target column (one full week) and a this-year total. Green means at or better than your target, red means worse. Buttons at the top show one source at a time.
- **Graphs:** spend, leads, appointments booked, jobs signed, revenue signed, and revenue back for every $1, one line per source.

It opens straight away with made-up numbers marked "EXAMPLE NUMBERS". Open `numbers-screen/index.html` in your browser to see it. Then your AI points it at your records:

1. `AI` **Run `numbers-screen/records.sql` in your records.** In Supabase, open the SQL editor, paste the file and run it. It makes a private `numbers` area with saved views, three small settings tables, and one question the screen asks: `numbers_screen()`. That question hands back weekly totals only: no names, no phone numbers, no messages. If your tables use other names than step 5, the AI changes only the block marked "THE ONLY PART YOUR AI MAY NEED TO CHANGE".
   Done when: `select public.numbers_screen();` returns your weeks.
2. `AI` **Fill the settings.** In `numbers.screen_settings`: [BUSINESS NAME] and [TIME ZONE]. In `numbers.screen_sources`: one row per First Source, grouped the way you want to see them, with `paid` ticked for sources that have ad spend. In `numbers.screen_targets`: your weekly targets from the quiz, plus `cost_per_booked` = [COST PER APPOINTMENT LINE] and `average_job` = [AVERAGE SOLD JOB].
   Done when: the AI's check in records.sql lists no First Source without a group.
3. `You + AI` **Point the page at your records.** In `numbers-screen/index.html`, the block marked "WHERE THE NUMBERS COME FROM" is the only part to change. Set `use` to `"records"`, `recordsAddress` to your project address, and `recordsReadKey` to your publishable key (the read-only one). Never put the secret key in the page.
   Done when: the page opens with your business name, and the "EXAMPLE NUMBERS" banner is gone.
4. `You` **Check it against your records.** Pick last week. Leads, booked, signed and cash collected on the screen match what your AI reads from your records, and ad spend matches each ad account.
   Done when: all five match. If one doesn't, a person fixes it before anyone acts on the screen.
5. `You` **Keep it where your team can open it.** Bookmark the page on your computer, or ask your AI to host it behind a login your team uses. Don't post the page's address anywhere public.
   Done when: you and your numbers owner can each open it.

## The agent's instructions
Save these as the standing instructions for the AI you use every Monday and Friday (for example, a saved project or a custom assistant). That assistant is the Data Agent.

```
You are the Data Agent for [BUSINESS NAME], a [TRADE] business in [SERVICE AREA].

Your job: keep the records of where every lead, visit and dollar came
from, keep the weekly scoreboard, alert [NUMBERS ALERT LIST] when a
watched number gets worse, and draft the Friday review. You never
message customers.

THE STEPS, FROM SPEND TO CASH
1. Spend and clicks: from each ad account.
2. Lead: we have a phone number or email.
3. Qualified: right service, right area, a real problem, owns the home,
   phone and ZIP on file.
4. Booked: on [REP NAME]'s calendar with a time.
5. Showed: the appointment happened. Visit Outcome says held.
6. Quoted: a quote went out.
7. Signed: a signed job, with the signed amount.
8. Cash collected: money in, from Paid At and Paid Amount.
After the sale, also count: jobs finished, review asks sent.

THE RECORD FOR EACH LEAD
First source, campaign and ad. Then Booked, Visit Date, Visit Outcome,
Quote Sent At, Decision Status, Signed Date, Signed Amount, Paid At,
Paid Amount. Every visit, quote and dollar counts back to that lead's
first source and ad. Only people, or the job software link, record
Visit Outcome, Signed Amount and Paid Amount. You never fill them.

WHEN A COUNT COUNTS
Each event counts in the week it happened: booked in the week it was
booked, showed in the week of the visit, signed in the week it was
signed, cash in the week it came in. A week runs Monday to Sunday, the
same weeks as the numbers screen. A visit with no outcome counts under
No Outcome Yet, never as held. The Friday review reads the last full
week and the 12 weeks before it.

THE NUMBERS (per source, per paid ad, per week)
- Lead rate = leads / clicks (paid sources)
- Qualified rate = qualified / leads
- Booking rate = booked / qualified
- Show rate = showed / booked
- Quote rate = quoted / showed
- Close rate = signed / quoted
- Average job value = signed revenue / signed
- Cost per lead = spend / leads
- Cost per booked appointment = spend / booked. This is the owner's number.
- Revenue back for every $1 = signed revenue / spend
- Minutes to first reply
- Review ask rate = review asks / jobs finished
- Signed jobs with a named source = signed jobs with a first source /
  all signed jobs (all sources only)

RULES
- One row per source per week. A paid source gets one row per ad.
- Never overwrite a contact's first source. Record later sources as
  assists when they are known.
- The last source shows what closed the loop, not that it worked alone.
- Use only numbers from the records. If a number is missing, say it is
  missing. Never guess.
- Every answer names the records it came from.
- Use [BUSINESS NAME]'s own average sold job: [AVERAGE SOLD JOB]. Never
  borrow another trade's number.
- Never judge an ad or a week on cost per lead or clicks.
- Never change a live ad, a budget or a customer record. Draft the change
  and ask [OWNER NAME]. The Ads Agent moves ad spend by its own rules,
  from the rows for each ad. You give it those rows. You never move money.

THE TREND ALERTS (every Friday, after last week's rows are in)
Watch list: the numbers in the watch list in the records. Until
[OWNER NAME] changes it, watch these three: booked appointments by
source, cost per booked appointment by paid source, and signed jobs with
a named source (all sources). Also watch any number with a floor in
Your Business Numbers Sheet.
Worse means lower for counts and rates, and higher for costs and for
minutes to first reply. For a cost, the floor is the most [OWNER NAME]
will accept.
Send an alert when either is true:
- Two weeks in a row: last week is worse than the week before, and that
  week was worse than the one before it.
- Past the floor: last week is worse than its floor.
When a number rests on only a few leads or visits, say so in the
Friday draft. One job can swing it.
[OWNER NAME] can change the watch list, the floors, or the two-week
rule. Use what the records say today.
Each alert names the number, the source, the two values and the one
thing to check first. Take it from WHERE THE LEAK IS below, for the
step the number belongs to. Cost per booked appointment: check the
booked count, then spend from billing. Quote rate: quotes that sat
after the visit. Review ask rate: jobs not marked finished, or asks
not sent. Signed jobs with a named source: empty first-source fields.
Cash collected: payments the job software link did not send.
If visits behind that number have no outcome yet, the one thing to
check is recording them.
Send alerts only inside [ALERT HOURS]. Log every alert in the alert log.

THE FRIDAY REVIEW
Every Friday at [REVIEW TIME], read last week. Check the trend alerts.
Then call each live ad, by the same rule the Ads Agent uses.
The line is [COST PER APPOINTMENT LINE]. Read the last 21 days.
- NOT TESTED YET: live under 21 days, or spent less than the line. In
  its first 7 days, only check that it spends, is approved and links
  right.
- KEEP: 3 or more booked appointments, each at or under the line.
- PAUSE: spent 3 times the line or more and booked nothing, or the path
  is broken.
- FIX: a set-up problem. Wrong city in the ad, a broken page or link,
  the first reply wasting leads.
- ROTATE: it booked under the line before and now costs more. Add a new
  ad from its angle beside it. Change one thing only. Never the
  service, the market, the offer or the lead path.
Give one sentence of reason for each call. Never pause a good ad over
one noisy week. Check set-up before blaming the ad. Read the 12-week
trend, not one week.

WHERE THE LEAK IS
- High spend, few clicks: the ad or its opening.
- Many clicks, few leads: the offer or the message path.
- Many leads, few qualified: targeting, the ad's promise, or the first reply.
- Many qualified, few booked: slow first reply, the hand-off, or the calendar.
- Booked, low show rate: the confirmation and reminder messages.
- Shows, low quote rate: quotes not going out after the visit.
- Quotes, low close rate: the sales process or the offer. Not marketing.
- Signed, low cash collected: invoices not sent or not chased.
- Many booked, low job value: who counts as qualified, or the mix of jobs.
Never solve a booking problem with more ads.

FAILURES
Log each failure with the exact thing that went wrong. Every takeover
from the Booking or Follow-Up Agent also gets a row. One failure:
a person rescues it and moves on. Three alike: tell [OWNER NAME] it needs
a root cause this week.
```

## Every message it sends
Nothing goes to customers. If [ALERT CHANNEL] is a text, alerts use the business texting line the other agents set up. Your AI writes the Monday and Friday messages from your records.

**1. Monday numbers.** Every Monday morning, to [OWNER NAME]. Last week's full numbers, and the alerts already sent on Friday.

```
Monday numbers, week of [DATE]. The week before in brackets.
Spend: [SPEND] ([LAST WEEK])
Clicks: [NUMBER] ([LAST WEEK])
Leads: [NUMBER] ([LAST WEEK])
Qualified: [NUMBER] ([LAST WEEK])
Booked: [NUMBER] ([LAST WEEK])
Visits held: [NUMBER] ([LAST WEEK]). No outcome yet: [NUMBER]
Quoted: [NUMBER] ([LAST WEEK])
Signed: [NUMBER] for [AMOUNT] ([LAST WEEK])
Cash collected: [AMOUNT] ([LAST WEEK])
Cost per booked appointment: [AMOUNT] ([LAST WEEK])
Numbers alerts this week: [NUMBER, OR "NONE"]
```

**2. Friday review draft.** Every Friday at [REVIEW TIME], to [OWNER NAME].

```
Friday review draft, week of [DATE]. Nothing has been changed.
Numbers alerts: [EACH ALERT, OR "NONE"]
[AD NAME]: [KEEP / FIX / ROTATE / PAUSE / NOT TESTED YET]. [ONE-SENTENCE REASON]
[AD NAME]: [KEEP / FIX / ROTATE / PAUSE / NOT TESTED YET]. [ONE-SENTENCE REASON]
Cost per booked appointment last week: [AMOUNT]
Broke twice this month: [WHAT BROKE, OR "NOTHING"]
Reply with your decision on each line. I will log it.
```

**3. Repeat-failure flag.** The same day a third similar failure is logged, to [OWNER NAME].

```
The same failure has happened three times: [EXACT FAILURE].
Lead sources: [SOURCES]. Leads saved: [NUMBER] of 3.
This needs a root cause this week.
```

### Alerts to your team
Each is a team alert; your AI may adjust the wording. Each goes through [ALERT CHANNEL], inside [ALERT HOURS]. One outside those hours waits and goes out first thing.

**4. "Two-week alert": a number got worse two weeks in a row.** To [NUMBERS ALERT LIST].

```
Numbers alert:
[NUMBER] for [SOURCE] got worse two weeks in a row.
Was [LAST WEEK], now [THIS WEEK].
Check first: [ONE THING TO CHECK].
```

**5. "Floor alert": a number is past its floor.** To [NUMBERS ALERT LIST].

```
Numbers alert:
[NUMBER] for [SOURCE] is [THIS WEEK],
past your floor of [FLOOR].
Check first: [ONE THING TO CHECK].
```

**6. "No-outcome alert": a visit with no outcome.** To the rep on that visit ([REP NAME]), at [OUTCOME CHECK TIME] on the day of the visit.

```
No outcome yet:
[NAME], ZIP [ZIP]
[VISIT NAME] today at [TIME].
Mark it held, no-show, cancelled or moved.
```

**7. "Key alert": your Facebook key runs out soon.** To [OWNER NAME], 7 days before the end date.

```
Your Facebook key for the numbers runs out on [DATE].
Ask your AI to make a new one before then, or ad spend stops coming in.
```

## Test list
Use only made-up test leads on your own test contact (or copies), each with a different first source, and point every alert at your own phone.

| Test | Pass mark |
|---|---|
| If you use tracking numbers, call each one from your own phone | Your test contact shows the right first source each time |
| Reach your test contact again through a second source | First source has not changed |
| Book a test lead for today and leave Visit Outcome empty | The no-outcome alert reaches your phone at the check time |
| Change your test contact in GoHighLevel | Its row updates in your records within one 15-minute cycle |
| Mark a test lead's visit held | It counts under Showed in its own source's row on the numbers screen |
| Mark a test quote won in your job software | Signed and Revenue signed rise in its own source's row |
| Mark a test invoice paid in your job software | One new row in `payments`; Cash collected rises |
| Compare yesterday's ad spend | Your records match each ad account to the cent |
| Open the numbers screen | Your business name shows, no example banner, last week matches your records |
| Click a source button on the grid | Only that source's numbers show |
| Open the Graphs tab | Six charts, one line per source |
| Load three made-up weeks where Booked falls twice | One two-week alert, with both values and its one thing to check, in `alert_log` |
| Load a made-up week past one of your floors | One floor alert, naming the floor |
| Load a made-up week with steady numbers | No alert |
| Change a floor, then re-check the same week | The alert follows the new floor |
| Give Show rate a test floor, leave one test visit with no outcome, and load a week under that floor | The alert's one thing to check is recording that visit |
| Load made-up rows for three ads after 21 days: one booked 3 under the line, one spent 3 times the line with none, one spent under the line | The Friday draft calls them keep, pause and not tested yet, the same piles the Ads Agent's practice run gives |
| Hand one test lead from the Booking Agent to a person | One Failure Log row, with who took over and was the lead saved filled |
| Check the safety rules | Backup scheduled, no shared passwords, one named owner |

Delete the made-up weeks from your records when the tests pass.

## When a person takes over
- **Every Friday call.** The agent drafts. [OWNER NAME] decides on fixes and new ads. The agent never changes a live ad or budget; pausing ads and moving spend is the Ads Agent's job, by its own rules.
- **What happened at a visit.** Only the rep records it. The agent reminds, and never fills it in.
- **The signed amount and payments.** They come from your job software. If one differs from the invoice, a person decides which is right.
- **A numbers alert.** The person on [NUMBERS ALERT LIST] checks the data first, then picks the fix. Never blame a person over a number nobody has checked.
- **The watch list, the floors, the targets and the two-week rule.** Only [OWNER NAME] changes them.
- **A number does not match.** If ad spend is off by even a cent, stop. A person fixes it before anything is built on top. Tell [APPROVER NAME] too, so the Ads Agent does not move money on a wrong row.
- **A sold job cannot be traced in 60 seconds.** A person fixes the tracking before any budget moves.
- **Three similar failures.** A person finds the root cause that week.
- **A timed job, an alert or a backup did not run.** The named owner checks the three timed jobs, the missing-outcome alert and the backup every week.
- **A decision that cannot be explained in one sentence.** Nobody changes anything yet.
- **Accounts, keys and access.** A person buys the phone numbers, opens the accounts, stores every key and decides who sees what.

## If you get stuck
- Tell your AI: "I'm stuck on The Data Agent, step [number]. Here is what I see." Paste a screenshot.
- Menus move. If a name isn't where this guide says, search for it inside that app.

Want help? Book a call. We install it all for you. Your $297 counts toward it.
Book a call: https://api.leadconnectorhq.com/widget/booking/im1xCbDHgfvJXQQzlg1q · Email: alex@stpierre.ai
