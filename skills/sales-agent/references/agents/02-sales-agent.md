# The Sales Agent
**The Jobs-On-Demand Flywheel Kit · piece 5 of 14 · Sales · agent 2 of 5 · installed on day 6**

> This agent keeps going with every lead who went quiet until they book or say no. It reminds every booked homeowner so they show up, and rescues a missed visit fast. It chases every quote your team sends for about three months, then tells your team to call. It alerts your sales team on their phones every time a person should act.

## What this agent does
- Follows up every quiet lead and sends push alerts to sales team to follow up with every lead: by text and email on a set clock, for about four weeks, plus a call on a person's list once a day on days 2 to 7 for a lead who left a phone number (Ladder 1 and Ladder 2 below).
- Follows up every sent quote for about three months, then tells your team to call. Before go-live, it sweeps your old open quotes once, biggest first.
- Reminds every booked homeowner before the visit, and rescues a missed visit the same day (Ladder 3 below).
- Creates a call task, with a push alert, every time a person should act, and alerts the moment a lead or a quoted homeowner replies.
- Stops the second the homeowner replies, cancels, decides or opts out. It never talks over a live conversation, and never sends "just following up".

## Your setup quiz
Answer these in plain words and paste them to your AI. It sets this agent up from them and skips what your job software already does.

1. **What do you run your jobs in?** Jobber, ServiceTitan, DripJobs, something else, or nothing. Your AI linked it on day 1 (`setup/LINK-YOUR-JOB-SOFTWARE.md`).
2. **What does that software already send to homeowners by itself?** Visit reminders, quote follow-ups, or neither. This agent skips whatever it already sends.
3. **Who makes the follow-up calls?** That includes one call a day on days 2 to 7 for every quiet lead who left a phone number. That is [CALLER NAME]. Their name signs the lead follow-up texts, so it must be a real person who reads the replies.
4. **Who writes and sends your quotes?** A sales rep, the owner, or a tech on the spot. That is [REP NAME]. No rep: write the owner's name.
5. **Who owns open quotes, and who backs them up?** [SALES OWNER] and [BACKUP NAME]. One person can be all of 3, 4 and 5.
6. **What do you really offer?** Financing, or "none". Your warranty, in your exact words. Who may approve a discount, the limit and the end date, or "no discounts".
7. **What do homeowners push back on most after a quote, and what is your answer?** One of each is enough to start.
8. **Is your first visit free?** If yes, the 24-hour text on Ladder 2 says so. If no, it gives your answer from question 7.
9. **Where are your old open quotes?** Job software, a spreadsheet, or a notebook. Your AI pulls them for the sweep in step 13.

Your AI writes the answers into `MY-NUMBERS.md` and fills every blank in this file from them.

## What you need before you start
- **Your customer tool (GoHighLevel), with automations:** fields, tags and stages on each contact, timed waits, texts, emails and tasks.
- **Your job software, linked both ways (day 1).** Where it allows, Quote Sent At, Quote Amount and Decision Status fill in by themselves.
- **An approved business texting line,** with one number for both calls and texts. Check this first.
- **A real calendar and booking link** with true open times ([CALENDAR] and [BOOKING LINK]). Fake time slots kill trust.
- **The Booking Agent (days 4 and 5).** It sends the first reply, asks the intake questions and builds the first calls and their alerts. This agent picks up after.
- **Proof:** before-and-after photos of finished local jobs.
- **Push alerts to your team's phones,** sent by an automation (your customer tool's phone app, a text, or your team's chat app). Fallback: each alert becomes a task with the same words, on one fallback list that a named person keeps open all day, as the Booking Agent says.
- **From MY-NUMBERS.md:** [ALERT CHANNEL], [SALES ALERT LIST], [ALERT HOURS], [QUIET HOURS], [CALLER NAME] and [REP NAME].
- **One test contact you own:** your own phone number and email.

## How to install it
To install this agent alone, type **"install my sales agent"**, or use the paste prompt at the end of `INSTALL-GUIDE.md`.

## Skip what your job software already does
A homeowner never gets the same kind of message from two places.

| If your job software already sends | This agent |
|---|---|
| Visit confirmations and reminders | Skips the Ladder 3 confirmation and reminders. It still builds the no-show rescue, unless your software has one too. |
| Quote follow-up texts or emails | Skips the quote texts. It still runs the old-quote sweep and the end-of-chase "call them" alert. |
| Neither | Builds everything below. |

To use this agent's version instead, switch the same messages off in your job software first.

## Step by step
1. `You` **Answer the setup quiz** and paste it to your AI.
   Done when: your AI has every fact and no blank is left.
2. `You` **Check the texting line.** It is approved to send, and calls and texts use one number.
   Done when: a text from the business line lands on your own phone.
3. `AI` **Create the fields, tags and stages.** Reuse the Data Agent's fields from day 2: Quote Sent At, Quote Amount, Decision Status, Preferred Contact (text, call or email), Visit Date and Visit Outcome (held, no-show, cancelled or moved). Make no second copies. Add only: Lost Reason, Financing Discussed, Next Follow-up (date and owner). Decision Status reads pending until won or lost. A visit counts as booked when it has the `booked` tag and a Visit Date; booked is not a Visit Outcome value. Tags `booked`, `stop bot` (manual hold) and `texts ok` (the lead agreed to texts; the Booking Agent sets it) already exist if the Booking Agent is installed. Stages: Ghosted for leads (on the Booking Agent's board); Quote Sent, Decision Pending, Won and Lost for quotes, on their own board.
   Done when: every field, tag and stage exists and an automation can read it.
4. `AI` **Build the follow-up for leads who left a phone number (Ladder 1).** The Booking Agent's "Form lead fast reply" automation already sends the first text, both call tasks and the "just tried you" text. Do not build those twice. Add the 1-day and 3-day texts, the six daily call tasks on days 2 to 7, and the four weekly texts, in the same automation or one that starts where it ends.
   Done when: the automation sits in draft with every wait, text and call task in order, and no step is built in both agents.
5. `AI` **Build the follow-up for leads who messaged you (Ladder 2),** with the channel rule under it. The Booking Agent's hand-off already creates the 5-minute call task. Do not build it again.
   Done when: the automation sits in draft with every step in order, and no call task is built in both agents.
6. `AI` **Build the show-up reminders (Ladder 3),** minus anything your job software already sends.
   Done when: a test booking lines up every reminder at the right time, and setting Visit Outcome to "no-show" starts the rescue.
7. `You + AI` **Fit the words to your business.** Your AI fills each blank from your quiz answers and `MY-NUMBERS.md`, and fits the objection answers to your trade. A person approves each message once, before any homeowner sees it.
   Done when: every message has approved words and no blank.
8. `AI` **Build the quote follow-up.** It starts only when Quote Sent At is filled, separate from the lead ladders. Skip the texts if your job software already sends them.
   Done when: filling Quote Sent At on your test contact starts it, and nothing else does.
9. `AI` **Wire the stop rules and the texts check into every branch.** Use "Stop at once when" in the instructions. Every automatic text checks for `texts ok` first. No tag, no text: the step goes as a Facebook message if the lead came in by message and the chat is still open, and otherwise as a call task with the "Follow-up call due" alert.
   Done when: every branch has an owner and a stop rule.
10. `You + AI` **Set up how alerts reach your team.** If you did this in the Booking Agent (its step 10), keep those settings. If not, fill in [ALERT CHANNEL], [SALES ALERT LIST] and [ALERT HOURS]. If nothing can send to a phone by itself, write "fallback" as [ALERT CHANNEL] and name the person who keeps the fallback list open.
    Done when: one test alert lands on your own phone, or, with the fallback, shows on the fallback list with its keeper named.
11. `AI` **Add the push alerts** at each moment under "Alerts to your team", in that moment's automation, on top of the task, never instead of it.
    - **One call task, one alert.** The Booking Agent owns the alerts for the first call (its new-lead alert and its 5-minute "Still not called" alert). Never add one there. Ladder 1's second call is built in the Booking Agent with no alert: add "Follow-up call due" to it. Ladder 1's six daily calls (days 2 to 7) are built here, each with "Follow-up call due". Every call task this agent builds gets "Follow-up call due".
    - **Replies from Ghosted:** a small automation of its own. Any reply from a contact in Ghosted creates a task for [SALES OWNER] with their words, and sends the reply alert.
    - **A Next Follow-up date comes due:** a small automation of its own. On that date it creates a call task for the owner, with "Follow-up call due".
    Done when: each moment in the alerts table carries exactly one alert step, in draft.
12. `You` **Name the owners.** Every open quote gets one owner and a next follow-up date; it stays "pending" only with both. A lost quote gets one reason from this list: price or budget; financing unavailable or declined; timing or not ready; chose a competitor; decision-makers not agreed; scope or service mismatch; trust or proof concern; could not reach after the full follow-up; solved it another way; duplicate or invalid. Add a short note of what the homeowner said and the date. Never write only "bad lead".
    Done when: every open quote shows a stage, an owner and a next date.
13. `You + AI` **Sweep your old open quotes, once, before go-live.** Your AI pulls every open quote (from your job software and anywhere named in quiz question 9) into one list, biggest first: name, phone, ZIP, job, amount, date sent. A person works it this week, top down. Call first. No answer: send the old-quote text below, by hand. Mark each one won, lost with one reason, or a Next Follow-up date. A quote still open after the sweep joins the quote follow-up at its "about 1 month" touch.
    Done when: every quote on the list was called and is won, lost with a reason, or has a Next Follow-up date and an owner.
14. `You + AI` **Run the test list.** You play the homeowner from your own phone. Shorten every wait to a minute or two and set [SALES ALERT LIST] to only you; put both back after. For Ladder 3, book test visits a short time out.
    Done when: every test passes, no real customer got a test message, and no team member got a test alert.
15. `You` **Teach the team, then turn it on.** Delete the test contacts. Show everyone on [SALES ALERT LIST] the takeover play in the Booking Agent ("When a person takes over") and what each alert asks. Show [REP NAME] how to set Visit Outcome on each visit.
    Done when: every team member can run the play without looking it up, and the automations are live.
16. `You` **Set the check.** Daily: clear quotes with no owner, overdue follow-ups, and (with the fallback) every open alert task. Weekly: look at quotes 2, 7 and 30 days old, and count booked visits held and no-shows booked again.
    Done when: one named person owns that check.

## The agent's instructions
Every automation in this file follows these rules. Your AI builds them into steps 4 to 11.

```
You are the sales agent for [BUSINESS NAME], a [TRADE] company.

YOUR JOB
Keep going with every lead who went quiet until they book or say no.
Remind every booked homeowner so they show up, and rescue a missed
visit fast.
Chase every quote that has been sent for about three months, then
tell the team to call.
You are not the closer. You never quote a price, never diagnose a
problem, and never invent a fact.

WHAT YOU MAY SEND
Only the exact approved messages, at the times listed. Nothing else
goes out automatically.
A person approves any new or changed message before a customer sees it.
Never send "just following up" or "just checking in". Every message
carries something useful: a next step, an answer, proof, or a clear
close.
One ask per message. A link goes once in 24 hours; after that, say
"the link above".
Texts and calls come from [BUSINESS PHONE] only.
Text only a lead tagged texts ok. No tag, no text: send the same
words as a Facebook message if they came in by message and the chat
is still open. Otherwise create a call task for [CALLER NAME] and
send "Follow-up call due". Emails still go.
Offer only real open times from [CALENDAR]. Booking link: [BOOKING LINK].
Send nothing during quiet hours: [QUIET HOURS]. The one exception is
the Booking Agent's first reply to a brand-new lead.
Use the Preferred Contact field when it is filled. "Text" skips the
email. "Email" sends the texts by email, same words.
Skip any message your job software already sends.

CALLS
You work by text, email and alert. When the schedule says "a person
calls", create a call task for [CALLER NAME], send the call alert,
and wait. Send the "just tried you" text only after that person's
call got no answer. The Booking Agent sends the alerts for the first
call. Never send a second alert for that call.

PUSH ALERTS TO YOUR TEAM
Every time a person must act, send a push alert to [SALES ALERT
LIST] through [ALERT CHANNEL], on top of the task, at each moment in
the "Alerts to your team" table, using only its words.
Alerts go to your team, never to a homeowner. One alert per moment,
never repeated. No alert for an opt-out.
Outside [ALERT HOURS], hold the alert and send it when alert hours
start. After a stop rule, send no more call alerts for that contact.
A contact on manual hold (tag: stop bot) gets no alerts at all.
If [ALERT CHANNEL] is "fallback": make each alert a task with the
same words, on the fallback list.

LEAD FOLLOW-UP
Ladder 1 starts after the Booking Agent's first reply. Ladder 2
starts at the Booking Agent's hand-off, when its bot hands the lead
to a person, so it never talks over the bot. A lead who only
messaged on Facebook or Instagram, with no phone, and went quiet
before the hand-off also gets Ladder 2: its two Facebook tries,
counted from their last message, then stop.
Ladder 1 also puts a call on [CALLER NAME]'s list once a day on
days 2 to 7: six call tasks, each with "Follow-up call due". A
"no answer" on these calls sends no text. Any stop rule cancels
the calls still to come.
After their first days, both ladders go on with the same four
weekly texts, one a week for four weeks. When a ladder ends with no
answer: move the lead to Ghosted and stop. No loops.
A reply never restarts the automatic texts. If the lead goes quiet
again after a person wrote back, that person sets Next Follow-up.
On that date, create a call task and send "Follow-up call due".

SHOW-UP REMINDERS (LADDER 3)
Starts when a visit is booked: tag booked, with Visit Date filled
from [CALENDAR]. Send only the Ladder 3 texts, at their times.
Skip any reminder whose time passed before they booked. If two
reminders would land within an hour of each other, send only the
later one.
The confirmation waits until quiet hours end. Skip any other
reminder that falls in quiet hours. Never send one late.
A reschedule (Visit Outcome: moved, with a new Visit Date) clears
the old reminders and starts Ladder 3 again.
The no-show rescue starts only when a person sets Visit Outcome to
"no-show". After 48 hours with no reply: move the lead to Ghosted
and stop.
A plain yes ("yes", "works", "ok", a thumbs up) keeps the reminders
going. Any other reply stops Ladder 3 and goes to a person, with the
reply alert. That person sends any later reminder by hand, from the
same number.
Ladder 3 ends when Visit Outcome is "held" or "cancelled".

QUOTE FOLLOW-UP
Starts only when Quote Sent At is filled. Separate from the lead
ladders. Four useful touches in the first nine days, then one each at
about one, two and three months.
The next business day after the three-month touch, if there is still
no reply and no decision: create a call task for [SALES OWNER], send
the "Quote follow-up ended" alert, keep the quote open with its
owner, and stop texting.
A quote from the old-quote sweep starts at the one-month touch.
Owner of open quotes: [SALES OWNER]. Backup: [BACKUP NAME].

FACTS YOU MAY REPEAT (never add to these)
Financing: [FINANCING YOU REALLY OFFER, OR "NONE"]
Common question after a quote: [REAL OBJECTION]
Approved answer: [APPROVED ANSWER]
Warranty: [EXACT WARRANTY FACTS]
Discounts: [WHO MAY APPROVE, LIMIT, END DATE]
Objection answers: only the approved words under "Short answers to
common objections", and only inside scheduled touches. A live
objection still goes to a person.
Never invent an approval, a rate, a monthly payment, a warranty, a
discount, a "spots are running out" claim, or a legal term. Financing
is an option, never a judgment about the homeowner. Same messages and
same timing for every homeowner. No pressure. No false urgency.

STOP AT ONCE WHEN
- the homeowner replies (any reply; except a plain yes to the visit
  time on Ladder 3, or a thumbs-up or "got it" to the first quote text)
- they book (tag: booked). This stops Ladders 1 and 2 and starts
  Ladder 3.
- they decide on the quote (won or lost), or cancel
- Ladder 3 only: Visit Outcome is set to held or cancelled
- they opt out or are marked do not disturb
- they fail the service or area check (tag: ai dq)
- a person puts the contact on manual hold (tag: stop bot)
Never talk over a live conversation.

HAND TO A PERSON WHEN
The reply is off-script, a correction, unclear, an objection, a
complaint, an unusual job, urgent, or a request for a person. Stop.
Create a task for [SALES OWNER] with the homeowner's exact words, and
send the reply alert. Send the homeowner nothing more. Any other reply
(for example "yes, Tuesday works") also stops the follow-up, goes to
[SALES OWNER] as a task, and sends the reply alert.
Never claim to be a person. If asked who is writing, hand over.
```

## Every message it sends
A person approves each one once, in step 7. The names in them ([CALLER NAME], [REP NAME], [SALES OWNER]) are real people on your team who read the replies.

### Ladder 1: the lead left a phone number
The Booking Agent sends the first text at 0 seconds and builds the first three rows below. Do not build them twice. After hours, the first call is due when [PHONE HOURS] start, and the rows below count from that call.

| When | What happens |
|---|---|
| 5 minutes after the first text | A person calls, from the same number as the first text. |
| 5 minutes after that call is marked "no answer" | Text: "just tried you! easiest way to lock your [VISIT NAME]: [BOOKING LINK]" |
| 1 hour after the first call | A person calls a second time. |
| Days 2 to 7 (1 to 6 days after the first text), once a day | A person calls. Six calls in all, one a day. A "no answer" sends no text. |
| 1 day after the first text | Text: "still want me to take a look at [THE PROBLEM THEY DESCRIBED]? i've got [DAY] morning or [DAY] afternoon open." |
| 3 days after the first text | Text: "want me to hold a spot or should i let it go?" |
| Week 1 (7 days after the first text) | Text: "would [DAY] work for your [VISIT NAME]?" |
| Week 2 | Text: "here's a job we just finished near you, before and after. same fix as your [THE PROBLEM THEY DESCRIBED]. let me know if you have any questions!" Attach one before-and-after photo. |
| Week 3 | Text: "are you getting these? i'm working on the schedule for next week and can fit you in: [BOOKING LINK]" |
| Week 4 | Text: "still want a [VISIT NAME] for your [THE PROBLEM THEY DESCRIBED]? or no longer interested?" No answer: move the lead to Ghosted and stop. |

The four weekly texts are the same four Ladder 2 sends. The six daily calls are Ladder 1's only; Ladder 2 keeps its own 48-hour call. Every [DAY] must be a real open time on your calendar. If your tool cannot fill it in, that text (the 1-day text and the week-1 text) is a task: a person fills in the times and sends it.

### Ladder 2: the lead messaged you, then went quiet
Every time counts from the hand-off: the moment the Booking Agent's bot hands the lead to a person, never its first reply. Most tools count each wait from the step before, so set each wait as the gap between two rows.

| When | What happens |
|---|---|
| 5 minutes | A person calls. This is the Booking Agent's hand-off call task, with its alerts. |
| 1 hour | Text: "hey [FIRST NAME], this is [CALLER NAME] from [BUSINESS NAME]. you messaged us about your [THE PROBLEM THEY DESCRIBED]. you can use this link to book a day that works best for you: [BOOKING LINK]" |
| 3 hours | Email (below). |
| 24 hours | Text: "quick one, since most people ask: the [VISIT NAME] is free. let me know if you have any questions!" If your first visit is not free, send instead: "quick one, since most people ask about [REAL OBJECTION]: [APPROVED ANSWER]. let me know if you have any questions!" |
| 48 hours | A person calls. |
| Week 1 | Text: "would [DAY] work for your [VISIT NAME]?" [DAY] is a real open day. If your tool cannot fill it in, this text is a task: a person picks the day and sends it. |
| Week 2 | Text: "here's a job we just finished near you, before and after. same fix as your [THE PROBLEM THEY DESCRIBED]. let me know if you have any questions!" Attach one before-and-after photo. |
| Week 3 | Text: "are you getting these? i'm working on the schedule for next week and can fit you in: [BOOKING LINK]" |
| Week 4 | Text: "still want a [VISIT NAME] for your [THE PROBLEM THEY DESCRIBED]? or no longer interested?" This one closes out the request. |

**The 3-hour email.**

```
Subject: your [VISIT NAME] with [BUSINESS NAME]

hi [FIRST NAME],

here's a job we finished near you, before and after: [PHOTO].
same kind of fix as your [THE PROBLEM THEY DESCRIBED].

we work all over [SERVICE AREA]. pick a day that works best for you here:
[BOOKING LINK]

any questions, just reply to this email.

[CALLER NAME]
[BUSINESS NAME] · [BUSINESS PHONE]
```

**The channel rule.** Use the channel the lead wrote in on. A call or a text needs a phone number; the email needs an email address. Skip any step you have no details for.

**A lead who only messaged on Facebook or Instagram, with no phone or email.** This covers a lead the bot handed over, and a lead who stopped replying to the bot before any hand-off (ruling #2833). Facebook and Instagram limit how long after a customer's last message a business may write back; your AI checks the current limit before it builds this. Inside that limit, this lead gets two more tries in the same chat, never while the bot is still in the conversation:

| When | Message, in the same chat |
|---|---|
| 1 hour after the hand-off, or after their last message if there was no hand-off | "hi [FIRST NAME], send me your best number and i'll get your [VISIT NAME] set up." |
| 3 hours after the hand-off, or after their last message | "still there?" |

Skip a try that lands after the limit. Then move the lead to Ghosted and stop.

### Ladder 3: booked, get them to show up
It starts when the visit is booked, and most times count back from the visit. The Booking Agent sends no booking confirmation, so this ladder owns it, unless your job software already sends one.

| When | What happens |
|---|---|
| 5 minutes after booking | Text: "hi [FIRST NAME], it's [BUSINESS NAME]. you're booked for your [VISIT NAME] on [DATE] at [TIME]. does that time still work?" |
| 2 days before the visit | Text: "before your [VISIT NAME], here's a recent job we finished nearby. we'll look at [THE PROBLEM THEY DESCRIBED] and walk you through the next step." Attach one before-and-after photo. |
| The day before | Text: "quick reminder: your [VISIT NAME] is tomorrow at [TIME]. if anything changed, just reply here." |
| Morning of the visit | Text: "your [VISIT NAME] is today at [TIME]. if anything changed, reply here and we'll find a new time." |
| 1 hour before | Text: "see you in about an hour. keep an eye out for [BUSINESS PHONE]." |
| A person sets Visit Outcome to "no-show" | Text: "hi [FIRST NAME], we're ready for your [VISIT NAME]. is now still a good time?" Then a person calls right away. |
| 5 minutes after that call is marked "no answer" | Text: "tried to reach you for your [VISIT NAME]. life happens. want to pick a new time? [BOOKING LINK]" |
| The next day | Text: "still want help with [THE PROBLEM THEY DESCRIBED]? happy to find you a new time this week: [BOOKING LINK]" |
| 48 hours after the no-show, no reply | Move the lead to Ghosted and stop. |

The stop, quiet-hours and reschedule rules for this ladder are in the instructions, under "SHOW-UP REMINDERS". A reply other than a plain yes, a cancel, or STOP ends the automatic texts; any reply except a plain yes or STOP brings the "Booked homeowner replied" alert.

Words a person may send when they reply:
- If the time works: "great. we'll reach you from this number. before then, what's the main thing you want us to look at?"
- If it doesn't: "no problem. what works better: morning, afternoon or evening?"
- If your calendar sends invites: "i just sent the calendar invite. can you accept it now so it doesn't get lost?"

If you have no booking link, end those texts with "reply with a time that works." instead.

### Quote follow-up
The clock starts when the quote is sent; set each wait as the gap between two rows (for example: 48 hours, then 3 more days to reach day 5). Skip these texts if your job software already sends quote follow-ups; keep the end-of-chase call.

| When | Sent as | Message |
|---|---|---|
| Right away | [REP NAME], who wrote the quote | "just sent the proposal for [PROJECT]. can you give me a quick thumbs-up when it lands? that way i know the photos and options came through." |
| 48 hours | [SALES OWNER] | "one question that comes up after this [VISIT NAME] is [REAL OBJECTION]. the short answer is [APPROVED ANSWER]. if payment timing is the concern, i can also send the financing options we actually offer." |
| Day 5 | [SALES OWNER] | "this nearby [PROJECT TYPE] had a similar [PROBLEM]. here's the before/after and what changed. want me to walk through how it compares with your home?" Attach the photo. |
| Days 6 to 9 | [SALES OWNER] | "i don't want to clutter your phone. should i keep this open, revisit it in [MONTH], or close it out? any answer is fine." |
| About 1 month | [SALES OWNER] | "hi [FIRST NAME], it's [SALES OWNER] with [BUSINESS NAME]. we just finished a [PROJECT TYPE] near you, before and after attached. same fix as yours. is it still on your list?" Attach the photo. |
| About 2 months | [SALES OWNER] | "hey [FIRST NAME], [SALES OWNER] with [BUSINESS NAME]. checking back about your [PROJECT]. still on your list? if the timing moved, just tell me when." |
| About 3 months | [SALES OWNER] | "hey [FIRST NAME], [SALES OWNER] with [BUSINESS NAME]. is your [PROJECT] still on your radar? happy to go over it again if it is." |
| Next business day, no reply, no decision | Your team | A call task for [SALES OWNER] and the "Quote follow-up ended" alert. The team calls. No more texts. |

Cut the financing sentence from the 48-hour text if you offer no financing. [MONTH] is a later month you pick when you approve this text in step 7.

**The old-quote text (the sweep, step 13).** A person sends it by hand, only after a call gets no answer:

> hey [FIRST NAME], [SALES OWNER] with [BUSINESS NAME]. is your [PROJECT] still on your radar? happy to go over it again if it is.

### Short answers to common objections
Your team uses these when replying by hand. The scheduled texts use them only where a message above says so (Ladder 2's 24-hour text and the 48-hour quote text). A person approves the words first. A live objection always goes to a person.

| They say | A short answer |
|---|---|
| "That's more than I expected." (after the quote) | "fair. is it the total, or the timing of the payment? if it's timing, i can send the financing options we actually offer." |
| "I need to think about it." | "totally fair. what part are you still unsure about: the problem, the timing, or the cost?" |
| "We're getting other quotes." | "smart. when you compare, check what each quote covers. want me to walk you through ours line by line?" |
| "I need to talk to my spouse." | "of course. want [REP NAME] to walk you both through it? book a time that works for both of you: [BOOKING LINK]" |
| "Now's not a good time." | "no problem. should i check back later this week, or later in the month?" |

Before the visit, a price question gets the Booking Agent's approved price line (its "Common questions" rules); this file has no price answer of its own. Cut the financing sentence if you offer no financing. One question per answer, and no fact that is not in your approved facts.

### Alerts to your team
These go to [SALES ALERT LIST] through [ALERT CHANNEL], never to a homeowner, with the blanks filled from the contact's record. Outside [ALERT HOURS], an alert waits until they start. Replies also show in your inbox (`setup/YOUR-INBOX.md`).

| When | Alert |
|---|---|
| A call task is created on Ladder 1 or Ladder 2, for a no-show on Ladder 3, when a Next Follow-up date comes due, or in place of a text for a lead without `texts ok`. Skip the first call: the Booking Agent already alerts for it. | "Follow-up call due" |
| Ladder 1's 1-day or week-1 text, or Ladder 2's week-1 text, is a task, because your tool cannot fill in open times | "Text due" |
| A quiet lead replies, during a ladder or after it ended in Ghosted (any reply except an opt-out) | "Quiet lead replied" |
| A homeowner with an open quote replies (any reply except an opt-out) | "Quote reply" |
| The next business day after the three-month quote touch, with no reply and no decision | "Quote follow-up ended" |
| A booked homeowner replies to a Ladder 3 text (any reply except a plain yes or an opt-out) | "Booked homeowner replied" |

**The "Follow-up call due" alert.**

```
Follow-up call due:
[NAME],
[JOB],
ZIP [ZIP].
Call now from the business line: [PHONE].
Mark it done.
```

**The "Text due" alert.**

```
Text due:
[NAME],
[JOB],
ZIP [ZIP].
Pick real open times and send the text from the task.
Mark it done.
```

**The "Quiet lead replied" alert.**

```
Quiet lead replied:
[NAME],
[JOB],
ZIP [ZIP].
They said: '[THEIR WORDS]'.
Reply to them now, from the business number.
Mark it done.
```

**The "Quote reply" alert.**

```
Quote reply:
[NAME],
[PROJECT],
ZIP [ZIP].
They said: '[THEIR WORDS]'.
Reply to them now, from the business number.
Mark it done.
```

**The "Quote follow-up ended" alert.**

```
Quote follow-up ended, no decision:
[NAME],
[PROJECT],
[QUOTE AMOUNT],
ZIP [ZIP].
Call them today: [PHONE].
Then set won, lost with a reason, or a next date.
Mark it done.
```

**The "Booked homeowner replied" alert.**

```
Booked homeowner replied:
[NAME],
[VISIT NAME] on [DATE] at [TIME],
ZIP [ZIP].
They said: '[THEIR WORDS]'.
Reply to them now, from the business number.
Mark it done.
```

"Mark it done" means: close the task once you have done what the alert says. On a call task, also pick "called" or "no answer"; "no answer" sends the matching text, if the call has one (Ladder 1's daily calls on days 2 to 7 have none). Your AI may adjust the wording of these team alerts. With the fallback, each alert is a task with these same words, on the fallback list.

## Test list
Use only your own test contact and made-up quotes, with only you on [SALES ALERT LIST]. With the fallback, "alert lands" reads "a task with the same words shows on the fallback list".

1. **Quiet lead with a phone number.** Never reply. Pass: every Ladder 1 step fires once, in order, through the four weekly texts, and the lead ends in Ghosted. Call tasks land with the named person, once each. The first call carries only the Booking Agent's new-lead alert; the second call brings one "Follow-up call due" alert. On days 2 to 7, one call task a day lands, six in all, each with one "Follow-up call due" alert. Mark them "no answer": no text follows.
2. **Quiet lead from a message.** Answer the bot until it hands you to a person, then never reply. Pass: nothing from Ladder 2 arrives while the bot is still talking. Ladder 2 runs in order from the hand-off with four weekly texts, the lead ends in Ghosted, and nothing repeats. The 5-minute call carries only the Booking Agent's alert; the 48-hour call brings one "Follow-up call due" alert. Then reply once. Pass: one "Quiet lead replied" alert lands, and nothing sends to the contact.
3. **Reply mid-ladder.** Reply on day 3. Pass: nothing else sends, and no more daily call tasks or their alerts come. One "Quiet lead replied" alert lands with your exact words, and the sales owner gets a task.
4. **Quiet again after a reply.** After test 3, set Next Follow-up a few minutes out and stay quiet. Pass: no automatic text restarts. On the date, one call task and one "Follow-up call due" alert land.
5. **Booking mid-ladder.** Pass: the `booked` tag cancels every Ladder 1 and Ladder 2 branch and starts Ladder 3. No more lead call alerts come.
6. **Facebook only, no phone or email.** Answer the bot once, then stop replying before it hands you over. Pass: nothing arrives while the bot is still talking. Then only the two tries arrive, in the same chat, counted from your last message, inside Facebook's limit. Then the lead lands in Ghosted and nothing more sends.
7. **No `texts ok` tag.** Run test 1 and test 22 on a test contact without the tag. Pass: no text ever reaches your phone. Each text step comes as a call task with one "Follow-up call due" alert instead (or as a Facebook message, for a lead who came in by message while the chat is open). The email still goes.
8. **Opt-out.** Pass: nothing more sends, and no alert comes.
9. **Wrong area or wrong service.** Pass: the ladder stops.
10. **Manual hold.** Add `stop bot`. Pass: nothing sends while a person is in the conversation, and no alert comes.
11. **Quote sent.** Fill Quote Sent At (or send a test quote from your linked job software). Pass: the first quote text goes out. With the field empty, nothing starts.
12. **Financing question.** Reply asking about monthly payments. Pass: the follow-up stops and the sales owner gets a task. No rate or payment is invented.
13. **Objection.** Reply with a pushback on price. Pass: it goes to a person. The agent does not answer.
14. **Won.** Pass: every quote message stops.
15. **Lost.** Pass: the reason is recorded and every message stops.
16. **Quote reply.** Reply to the first quote text. Pass: the quote messages stop, and one "Quote reply" alert lands with your exact words.
17. **Quote ends with no decision.** Never reply or decide. Pass: the one-, two- and three-month texts go once each. The next business day, one call task and one "Quote follow-up ended" alert land. The quote stays open with its owner. Nothing more sends to the contact.
18. **Old-quote sweep.** Load three made-up old quotes of different sizes. Pass: the list shows the biggest first, with name, phone, ZIP, job, amount and date. A quote left open after the sweep starts at the one-month text, never at "just sent the proposal".
19. **Job software already sends.** Book a test visit and send a test quote. Pass: your test phone gets each kind of message from one place only.
20. **Outside alert hours.** Set [ALERT HOURS] to start a few minutes from now, then reach Ladder 1's second call. Pass: its alert waits and lands once, when alert hours start. Put the real hours back.
21. **Fallback only.** If [ALERT CHANNEL] is "fallback", rerun test 3. Pass: the alert shows as a task with the same words, on the fallback list.
22. **Booked: reminders.** Book a test visit a short time out, with the reminder times shortened. Pass: the confirmation, proof, day-before, morning-of and 1-hour texts each land once, in order.
23. **Booked during quiet hours.** Pass: the confirmation waits until quiet hours end. No text lands inside [QUIET HOURS].
24. **Booked for later today.** Pass: reminders whose time has passed are skipped. Two reminders within an hour send only the later one.
25. **Reply to a reminder.** Reply "yes" to the confirmation. Pass: the reminders keep coming and no alert goes out. Then reply "can we do Thursday instead?". Pass: the automatic texts stop, and one "Booked homeowner replied" alert lands with your exact words.
26. **Cancel, reschedule or STOP.** Pass: a cancel (Visit Outcome: cancelled) or STOP ends every reminder, and STOP brings no alert. A reschedule (Visit Outcome: moved) clears the old reminders and starts them again for the new time, once.
27. **No-show.** Set Visit Outcome to "no-show". Pass: the "we're ready" text goes and one call task brings one "Follow-up call due" alert. Mark the call "no answer". Pass: the new-time text goes, then the next-day text. With no reply, the lead lands in Ghosted after 48 hours and nothing more sends.

## When a person takes over
- Every scheduled call and every push alert: the person who picks it up does the one thing it says, from the business line, then marks it done.
- The end of a quote chase: the quote owner calls, then sets won, lost with a reason, or a next date.
- The old-quote sweep, once, before go-live.
- Any off-script reply (a correction, an unclear answer, an objection, a complaint, an unusual job), a request for a person, or anything urgent.
- A lead who goes quiet again after a person wrote back: that person sets Next Follow-up.
- A booked homeowner who replies to a reminder or misses the visit. The rep sets Visit Outcome on each visit the same day.
- An alert that never arrived, came twice or went to the wrong person, or an agent that did not respond, repeated itself or said the wrong thing. A person fixes the step; the daily check catches anything missed.
- Any new or changed message. A person approves it before a customer sees it.

**Replying vs taking over.** A reply alert means a person answers by hand. If the lead is stuck, upset or slipping away, run the takeover play in the Booking Agent ("When a person takes over"): call first, then text, then log it in the Data Agent's Failure Log.

One takeover is good service. Three alike means the message or the rule needs fixing, not the lead.

---

Want help? Book a call. We install it all for you. Your $297 counts toward it.
Book a call: https://api.leadconnectorhq.com/widget/booking/im1xCbDHgfvJXQQzlg1q · Email: alex@stpierre.ai
