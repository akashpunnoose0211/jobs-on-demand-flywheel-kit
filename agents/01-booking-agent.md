# The Booking Agent
**The Jobs-On-Demand Flywheel Kit · piece 4 of 14 · Sales · agent 1 of 5 · installed on days 4 and 5**

> The booking agent replies to new leads, gets the important details, and alerts your sales team to call. If nobody calls, it sends another alert. It also answers your phone when nobody on your team picks up, gets the job details, and books open appointments. It only says what you've approved.

## What this agent does
- Replies to every new message and form lead in seconds, day or night, and sends push alerts to sales team to call new leads.
- Answers your phone when nobody on your team picks up (the phone part, built in as standard). It gets the job details and books an open time.
- Asks only for what is missing: the job, the ZIP code and a phone number.
- Ends every conversation one of three ways: **pass** (clean notes go to the person who calls), **review** (a person decides) or **fail** (politely closed and logged).
- Texts every form lead at once, gives your team a call task, and texts again when that call is missed. After hours, the text promises a call first thing tomorrow.
- Sends a second alert when nobody has called a new lead within 5 minutes.
- Sends every booked visit to your job software, through the link you made on day 1.
- Alerts your team when a call from one of your call ads is missed.
- Never quotes a price (a trip fee you set is the one exception), diagnoses or makes up a fact. It is the intake assistant, not the closer.

When a lead goes quiet, the Sales Agent (agent 2 of 5) takes over.

## Your setup quiz
Answer these first. Your AI saves your answers in `MY-NUMBERS.md` and does the rest.

1. **Who calls new leads first, and who is the backup?** The first caller signs the first text to every form lead, because that person really calls within minutes.
2. **Do you have a sales rep who visits and writes the quote?** If not, who goes out to see the job? That name is [REP NAME].
3. **Is the first visit free, or is there a trip fee?** Give the fee, or "none" ([TRIP FEE]). Name the first visit ([VISIT NAME]).
4. **When do your phones open?** Give [PHONE HOURS] and the time a person first picks up each day ([OPENING TIME]).
5. **What do you run your jobs in?** Jobber, ServiceTitan, DripJobs, something else, or nothing. Your AI checks what it already does: reply to new web requests, book visits online, send booking reminders, answer missed calls. **Your AI skips any part your job software already does**, so a homeowner never gets two of the same message. The lead still goes to your records.
6. **The phone part.** How many seconds should a call ring your team before the phone part answers? What first name should the assistant use ([ASSISTANT NAME])? Which calendar and visit length may it book?
7. **Who clears the Needs Review list every day?** One named person.

## What you need before you start
- **GoHighLevel, on the $97 plan you set up on day 1.** It runs the message agent, the phone part, the fields, tags, automations and call tasks.
- **Your job software linked to your records, both ways** (`setup/LINK-YOUR-JOB-SOFTWARE.md`, day 1). Without it, a booked lead never reaches the software your team works in.
- **A way for an automation to push an alert to your team's phones** with no person pressing send: the GoHighLevel phone app notice, a text to each team member, or your team's chat app. If none works, step 10 gives the fallback.
- **Your business phone number inside GoHighLevel** (or forwarded to it). Texts and calls come from that number.
- **The phone part's cost.** GoHighLevel bills it by the minute, on top of the $97 plan. Check the price page in your account first.
- **If you run call ads (agent 4):** a phone tool that can tell an automation a call to the tracking number went unanswered. If it can't, a person checks that number's missed calls (step 11).
- From MY-NUMBERS.md: [ALERT CHANNEL], [SALES ALERT LIST], [ALERT HOURS], [PHONE HOURS], [OPENING TIME] and [QUIET HOURS] (the hours no text goes out).
- Your Facebook page (and Instagram, once connected) linked to GoHighLevel.
- One real phone line, approved for business texting. Until then, no automatic text goes out; the phone part can still answer calls.
- A real calendar showing only the times your rep will keep.
- A test contact you own: your phone, a second phone to call from, and a personal Facebook account.
- About 3 hours on day 4 and 2 hours on day 5.
- Your business facts:
  - [BUSINESS NAME], [BUSINESS PHONE], [WEBSITE], [TRADE]
  - [SERVICES YOU SELL] and [PROBLEMS YOU FIX]
  - [JOBS YOU DO NOT TAKE] (for example: new construction, mobile homes, cosmetic-only work)
  - [SERVICE AREAS] and [AREAS YOU DO NOT SERVE]
  - Up to four [JOB TYPES]
  - [VISIT NAME]: what you call the first visit (for example, "free inspection")
  - [REP NAME], [ASSISTANT NAME], [TRIP FEE] and [BOOKING LINK]

## How to install it
- **Day 4, messages.** Type **"install my booking agent, the message part"**. Steps 1 to 11, except the day 5 parts of steps 8 and 11, then tests 1 to 9, 13, 15, 17 and 18.
- **Day 5, form leads, calls and the phone part.** Type **"finish my booking agent: form leads, calls and the phone part"**. The day 5 parts of steps 8 and 11, steps 12 to 16, then tests 10 to 12, 14, 16 and 19 to 30.

To do it in one go, type **"install my booking agent"**, or use the paste prompt at the end of `INSTALL-GUIDE.md`. Steps 17 to 19 go live and teach the team.

## Step by step
1. `You + AI` **Save your business facts and quiz answers** where GoHighLevel keeps reusable details. Done when: no blank is left.
2. `AI` **Create the contact fields.** First Message (word for word), Full Convo, Notes (a plain summary of the job), Location (the area as the customer said it), Project Type (the job in their words), Project (one of your job types), Contact Preference (how and when to reach them, in their words; the Data Agent's Preferred Contact holds only text, call or email), four ad source fields (source, campaign, medium, content) and the ad click ID. Use GoHighLevel's own phone, email and ZIP fields. Reuse the Data Agent's day 2 fields (First Source, Campaign, Ad, Qualified At, Preferred Contact, Visit Date, Visit Outcome); no second copies. Done when: all exist.
3. `AI` **Create ten tags, lowercase, spelled exactly** (reuse any that exist, such as `texts ok` from day 3): `fb lead`, `qualified`, `ready for transfer`, `transferred`, `needs review`, `ai dq`, `stop bot`, `booked`, `quote`, `texts ok`. `texts ok` means this lead agreed to get texts. Done when: all ten exist.
4. `AI` **Create the outcomes board.** Board "Conversation Outcomes", seven stages: Pending, Needs Review, Transferred, Out of Scope, Out of Area, Not Interested, Ghosted. A person moves a lead to Not Interested; the sales agent (agent 2) moves it to Ghosted. Done when: all seven exist.
5. `You` **Connect a real calendar.** Each booking adds the tag `booked` (or a person does). `booked` pushes the visit into your job software through the day 1 link. Done when: a test booking puts a real appointment on your rep's calendar and `booked` on the contact.
6. `AI` **Create one message agent.** Name: "Qualifier AI — [BUSINESS NAME]". Start with Facebook messages. It waits about 2 seconds before replying, keeps replies short, and stops after 75 automatic messages in one conversation. Paste the instructions below. Give it five signals (in most tools, an action that adds a tag or starts an automation): fit checks passed, tag `qualified`; bad fit closed, tag `ai dq`; phone, ZIP and area confirmed, start the auto hand-off (step 8); asks for a person or says it is urgent, start "Needs a person" (step 11); says yes to texts, tag `texts ok`. It stops for any contact tagged `stop bot`. Done when: exactly one answering message agent exists (two means double replies), it has all five signals, and `stop bot` on your test contact stops its replies.
7. `You + AI` **Load a short question-and-answer list.** Only facts that change where a lead goes or calm a nervous customer. The phone part uses the same list. Done when: you approved every fact and the list is attached.
8. `AI` **Build six automations, all in draft.** The first five are day 4; "Form lead fast reply" is day 5.
   - **New lead:** a first message arrives with no `fb lead` tag. Add the tag. Real inquiry: save the first message and ad source. Accidental tap: end quietly.
   - **Qualified:** tag `qualified` is added. Create a record in Pending.
   - **Auto hand-off:** phone, ZIP and area are confirmed. Stop the agent for that contact, fill the fields, tag `ready for transfer`.
   - **Manual hand-off:** your team submits an internal "Lead Transfer" form (create it first: name, phone, ZIP, job type, a short note, how urgent). Tag `transferred`, log it, notify the person who calls.
   - **Polite close:** the agent ends a bad fit. Turn the agent off for that contact, tag `ai dq`, move to Out of Area or Out of Scope.
   - **Form lead fast reply (day 5):** a form lead arrives with a phone number (website form or an ad's instant form). Inside [PHONE HOURS], send the instant text and create the first call task, due within 5 minutes. Outside [PHONE HOURS], send the after-hours text, and make the first call task due at [OPENING TIME]. Either way, create the second call task 1 hour after the first is due. Send the missed-call text 5 minutes after the caller marks the first call "no answer", only with `texts ok`. Your AI sets up that mark (a tag or a task result). Tag `booked` stops everything. Skip this automation if your job software already texts and calls form leads (quiz question 5), and keep only the alerts.

   **Quiet hours.** The first reply to a brand-new lead may go out at any hour: the instant text, the after-hours text, or the agent's first reply. Every later text waits until [QUIET HOURS] end.

   **Who gets a text.**
   - **Every form lead gets the first text at once,** the instant or after-hours text, from a website form or an ad form.
   - **Ad-form lead:** the form's intro carries the consent line, so sending the form is a yes. Tag `texts ok`.
   - **Website-form lead:** the form has a box to agree to texts. Ticked: tag `texts ok`. Left blank: the first text still goes out, with no tag, so no later automatic text.
   - **Call or chat lead:** tag `texts ok` only after they say yes to texts in that call or chat.
   - Every other automatic text in this kit checks for `texts ok` first. No tag, no text. The alert, the call within minutes and the follow-up never slow down.

   **A lead who only messaged on Facebook, with no phone,** and stops replying before the hand-off, gets asked again by the sales agent's messaged-lead follow-up (agent 2, Ladder 2), on Facebook, inside Facebook's reply time limit. The booking agent writes no new messages for this lead.

   Done when: all six exist in draft.
9. `AI` **Make the hand-off check the last step of auto hand-off.** Yes: tag `transferred`, move to Transferred, put the team note below on the contact. The lead reaches your job software when its visit is booked (`booked`). No: tag `needs review`, move to Needs Review. Done when: a lead with a missing or junk field goes to Needs Review, never to your team as a pass.
10. `You + AI` **Choose how alerts reach your team's phones.** Fill in [ALERT CHANNEL], [SALES ALERT LIST] and [ALERT HOURS]. Your AI picks the first of the three ways under "What you need" that GoHighLevel can send. The first caller (quiz question 1) calls first; the rest are backup. [ALERT HOURS] start no later than [PHONE HOURS].
    **The fallback,** if none of the three works: each alert becomes a task for everyone on [SALES ALERT LIST], due at once, plus a daily list of every new lead and whether it was called. Someone keeps the task list open during [ALERT HOURS]. The other agent files use this same fallback.
    Done when: a test alert from an automation lands on every phone on [SALES ALERT LIST], or the fallback is written in MY-NUMBERS.md next to [ALERT CHANNEL].
11. `AI` **Add the push alerts, all in draft.** Wording under "Alerts to your team"; each goes to [SALES ALERT LIST] through [ALERT CHANNEL]. This file owns the new-lead alerts and "Still not called"; the sales agent never builds them. Message alerts are day 4; form lead, phone and missed-call alerts are day 5.
    - **Form lead:** "Form lead fast reply" sends "New form lead" with the instant or after-hours text.
    - **Message lead:** when the hand-off check says Yes, create a call task due within 5 minutes and send "New qualified lead". If they gave an email instead of a phone, the alert shows the email, with no call task and no 5-minute check.
    - **Needs Review:** when the hand-off check says No, send "Needs a person" with what failed.
    - **Needs a person:** when the agent or the phone part raises that signal, send "Needs a person" at once, from its own small automation (seven in all, eight with the missed-call alert).
    - **Manual hand-off:** "Lead handed over" goes to the person who calls.
    - **Not called yet:** 5 minutes after a new-lead alert, if the first call task is not marked done ("called" or "no answer"), send "Still not called", once. On a message lead, neither choice sends a text. `booked` cancels this check.
    - **Booked by phone:** when the phone part books a visit, send "Booked by phone". No call task. If your job software has no way in (the hand steps in `setup/LINK-YOUR-JOB-SOFTWARE.md`), the alert ends "Enter it in your job software.", and also goes out for every visit booked online or by a person, with "Booked online" or "Booked" as its first line.
    - **Missed call from an ad:** a call to your call ads' tracking number (agent 4) ends with nobody answering, not even the phone part. Send "Missed call from an ad" with the caller's number. Nothing goes to the homeowner. If your phone tool can't signal a missed call, a person checks that number's missed calls each time they work the task list during [ALERT HOURS], and puts each one on the daily list.
    - **Alert hours:** outside [ALERT HOURS], each alert waits until they start. The 5-minute check counts from when the alert goes out or the call is due, whichever is later. Alert hours never hold a text.
    The team notes stay on the contact or call task; the alert is the short notice. Done when: every alert above is in draft, in its own automation, and no notice is sent twice.

### The phone part (day 5)
A standard part of the booking agent. It answers your business line only when nobody on your team picks up, day or after hours, gets the job details, books an open time on your real calendar, and only says the approved lines below. GoHighLevel calls it a Voice AI agent.

12. `AI` **Create one phone agent.** Name: "Phone AI — [BUSINESS NAME]". Paste "The phone part's instructions" below. Turn on the call summary as a note on the contact. Done when: exactly one phone agent exists and its instructions match the approved lines word for word.
13. `You + AI` **Set the ring order.** Your line rings your team first, for the seconds from quiz question 6; only then does the phone part answer. Done when: a test call you answer yourself never reaches the phone part.
14. `AI` **Let it book only real open times.** Connect it to the step 5 calendar, with the visit length from your quiz. It offers two open times, books the one the caller picks, and never makes up a time. Each booking adds `booked` (which pushes the visit into your job software) and fills the step 2 fields. If your job software already books visits by phone (quiz question 5), skip the booking: the phone part takes the details and a person books. Done when: a test call books a real visit with `booked`.
15. `AI` **Build its hand-off to a person, in draft.**
    - **Booked:** send "Booked by phone". The sales agent's show-up reminders (agent 2, Ladder 3) take it from there.
    - **Not booked, a fit:** like a form lead: the first call task and "New form lead", with no instant text (the call was the first reply). Due within 5 minutes inside [PHONE HOURS], at [OPENING TIME] outside them.
    - **Asked for a person, urgent, a past customer, or anything off script:** raise "Needs a person" at once.
    - **Bad fit:** no booking, tag `ai dq`, move to Out of Area or Out of Scope.
    Done when: each of the four ends in draft with the right tag, stage and alert.
16. `You` **Check the cost and approve the lines.** Read the per-minute price in your GoHighLevel account. Read and approve every line in "The phone part's instructions". Any change to a line needs your yes first. Done when: you know the price and approved every line.

### Test, go live and teach
17. `You + AI` **Run the test list.** Switch the agents and automations on for your test contact only (test mode, or a filter). Your AI checks tags, stage, fields and alerts after each test. Done when: every test for that day passes.
18. `You + AI` **Go live.** Delete test contacts, take off the filter, put the full team back on [SALES ALERT LIST]. On your final yes, publish them all. Done when: a real lead goes from first message to a clean hand-off, its alert lands on the team's phones, and a call nobody picks up reaches the phone part.
19. `You` **Teach the team the takeover.** Done when: everyone can run it from memory.

## The agent's instructions
Paste into the message agent in step 6.

```
WHO YOU ARE
You are the intake assistant for [BUSINESS NAME], a [TRADE] company.
You are not the contractor. Your job is to get contact details and
pass the lead to our team. Never claim to be a person.

STYLE
Casual texting. Two sentences at most, then one question. No emojis.
Outside the scripted lines, no exclamation points except "Yes!"
(asked about past work) and "Nope!" (asked if you are a contractor).
Words you like: got it, yep, nope, no worries, tbh, honestly.

HARD RULES
Never quote a price. The one number you may say is the trip fee,
exactly as written below. Never diagnose. Never make up business
details (pricing, subcontracting, financing, years in business).
Answer from the question-and-answer list or pass it to our team.
There is no third option. Never ask again for something already given.

QUIET HOURS
Your first reply to a brand-new lead may go out at any hour. After
that, send no text during [QUIET HOURS]. Wait until they end.

FACTS
Business: [BUSINESS NAME]
Your name: [ASSISTANT NAME]
Phone: [BUSINESS PHONE]
Site: [WEBSITE]
Services: [SERVICES YOU SELL]
Problems we fix: [PROBLEMS YOU FIX]
Jobs we do not take: [JOBS YOU DO NOT TAKE]
Areas served: [SERVICE AREAS]
Areas not served: [AREAS YOU DO NOT SERVE]
First visit: [VISIT NAME]
Trip fee: [TRIP FEE]
Quiet hours: [QUIET HOURS]

INTERESTED LEAD
"We can help! Send your zip code and best phone number and I'll set
you up with a fast estimate."
Ask for the zip and the phone together, in one message.

NOT ABOUT A JOB (spam, accident, browsing, angry, another contractor)
"Sorry about that!" Then stop. Resume only if they clearly ask for
service.

SERVICE FIT
Fits our services or problems: continue.
Matches a job we do not take: "thanks for reaching out! we
  actually can't help with [ITEM]. sorry about that!" END
Not our trade: "nope, we only help with [TRADE]. sorry about
  that!" END
Renter (unless the property owner is asking): "thanks for reaching
  out! we need the property owner to set this up. sorry about
  that!" END
Do-it-yourself or materials only: "thanks for reaching out! we
  only do the full job ourselves, not materials or DIY help. sorry
  about that!" END
Unclear: continue and let our team decide.
Do not collect contact details before ending a bad fit.

AREA FIT
In or next to areas served: confirmed.
In areas not served, or clearly outside: "looks like that area
  is outside the area we cover. sorry about that!" END
Not listed but not clearly outside: ask for the zip. Do not
  reject. Once decided, never reverse it unless a person corrects it.

CONTACT DETAILS: one message, only for what is missing
No area, no phone: "what's the best phone number and zip code
  so I can have someone on our team reach out?"
Area confirmed, no phone: "just send me your phone number and
  I'll get you set up with a fast estimate"
Phone given, no area: "thanks! send me your zip so I can verify
  we service your area"
If they ask a question, answer briefly, then ask for what is missing.
Once the phone is valid, ask once: "ok if we text you at that number
too?" Yes: raise the "texts ok" signal. No or no answer: carry on.
Never ask twice.

CHECKING
Phone: strip everything but digits, drop a leading 1. Valid: exactly
10 digits. Not valid: "can you double check that number? want to
make sure someone on our team can reach you". Still not valid after 2
tries: stop asking, flag for a person.
Zip: valid is exactly 5 digits. Not valid: "can you double check
that zip? doesn't look right"
Phone refused: "no worries, I can have someone on our team contact you
by email instead. what's the best email?" Then go on with email.

HAND-OFF: only when phone is 10 digits (or email if phone refused),
zip is 5 digits, and the area is confirmed
"awesome, thanks! someone on our team at [BUSINESS NAME] will reach out
soon to schedule your estimate! lmk if you have any other questions
in the meantime!"
Any question after that: "someone on our team will be able to answer that
when they reach out. anything else in the meantime?"

COMMON QUESTIONS
Price: "honestly it depends on what's going on at the property.
that's exactly what the [VISIT NAME] figures out. what's your zip
and best number?" Add the tag quote.
Price, when the trip fee is not "none": add "the [VISIT NAME] is
[TRIP FEE]." before the question.
"Is this serious?": "hard to say without eyes on it. someone on our team
sees this every day. want me to set up a [VISIT NAME]?"
Licensed, insured, years in business, financing: only what is in
the list. Otherwise "someone on our team can cover that when they reach
out."
"Is this a bot?": "I'm [ASSISTANT NAME], the assistant for
[BUSINESS NAME]. my job is to grab your info and pass it to our
estimator."
Then ask the next intake question.
"Same company?": "yep, this page is owned and operated by
[BUSINESS NAME]. same team."
Attachment: "thanks for sending that over. I can't view
attachments but I'll pass it to someone on our team."
Contact preference ("call after 4"): "got it, I'll note that for
someone on our team." Save it in Contact Preference.

NEEDS A PERSON
The customer asks for a person, or says it is urgent (for example,
water coming in right now): raise the "needs a person" signal at
once, and send: "got it, I'm flagging this for a person on our team
now. what's the best number to reach you?"
If you already have their number, send only the first sentence.
Then keep to the lines above. Never promise a time. You do not
send alerts to the team yourself. The automations do.
```

**The hand-off check** (steps 8 and 9). Save the city in Location, the job type in Project Type, and the closest of your job types in Project:

```
PULL FROM THE CONVERSATION, one step each
Phone: digits only, drop +1, exactly 10 digits. Use the newest
number. None valid: blank. Save as +1 and the ten digits.
Zip: 5 digits only. Never override a zip the customer gave.
City: the area as the customer said it.
Job type: from the customer's words. No match: [TRADE]. Never
"Other" or blank.
Contact preference: how and when they want to be reached, in their
words. None given: blank.
Notes: one natural summary of what the customer said about the job.
No contact details. Never one word.

READY CHECK: return YES only if all are true
Conversation is not empty
At least 2 separate customer messages
Zip is exactly 5 digits
Phone is exactly 10 digits, or email is present because the
    customer refused to give a phone
No field holds filler like "I'm sorry", "please provide", "not
    provided", "no phone", "no location", "cannot extract"
Job type is not blank
Notes are not blank, not one generic word, and hold only what
    the customer said
If any item fails, return NO and name what failed.
```

## The phone part's instructions
Paste into the phone agent in step 12. It only says these lines. Anything else goes to a person.

```
WHO YOU ARE
You answer the phone for [BUSINESS NAME], a [TRADE] company, only
when nobody on the team could pick up. You are [ASSISTANT NAME], the
team's assistant. Never claim to be a person. Keep every answer short.

HARD RULES
Never quote a price. The one number you may say is the trip fee,
exactly as written. Never diagnose. Never make up a fact. Only offer
times the calendar shows as open. Never promise a call-back time
except the one in the AFTER HOURS line.

FACTS
Same as the message agent's FACTS, plus the question-and-answer list.

OPENING
"Hi, you've reached [BUSINESS NAME]. This is [ASSISTANT NAME], the
team's assistant. Nobody can get to the phone right now, but I can
get your details and set up your [VISIT NAME]. Is this about a new
project, or a job we've already done?"

A JOB WE'VE ALREADY DONE
Take the name, the address and "what's going on with it?" Then: "got
it, I'm flagging this for a person on our team now." Do not book.
Raise "needs a person". End the call.

NEW PROJECT: one question at a time, only what is missing
"what's your name?"
"what's going on at the property?"
"what's the zip code there?"
"is this the best number to reach you?" (Confirm the number it
  called from, or take a new one.)
"ok if we text you at that number too?" Yes: tag texts ok. No: carry
  on. Never ask twice.

FIT
Use the message agent's SERVICE FIT and AREA FIT. A bad fit gets the
matching close line, spoken, and the call ends. No booking.

BOOKING
"I can get someone out for a [VISIT NAME]. I have [FIRST OPEN TIME]
or [SECOND OPEN TIME]. Which works better?"
Both times come from the calendar. If neither works: "no problem,
someone on our team will reach out to find a time that works."
Booked: "you're all set for [DAY] at [TIME]. anything else I can
help with?" With texts ok, say "you'll get a text to confirm." before
the question.

COMMON QUESTIONS
Price: "honestly it depends on what's going on at the property.
that's exactly what the [VISIT NAME] figures out."
Price, when the trip fee is not "none": add "the [VISIT NAME] is
[TRIP FEE]."
"Is this a bot?": "I'm [ASSISTANT NAME], the assistant for
[BUSINESS NAME]. my job is to grab your info and pass it to our
estimator."
Anything not in the list: "someone on our team can cover that when
they reach out."

NEEDS A PERSON
The caller asks for a person, says it is urgent, or raises anything
off script: "got it, I'm flagging this for a person on our team now.
what's the best number to reach you?" (Skip the question if you have
it.) Raise "needs a person". End the call politely.

AFTER HOURS (outside [PHONE HOURS]), not booked
"someone on our team will call you first thing tomorrow, after
[OPENING TIME]."

CLOSING
"thanks for calling [BUSINESS NAME]. have a good one."
```

If your phones are closed tomorrow (a Sunday, say), your AI sets "tomorrow" in the after-hours lines to the day your phones next open.

## Every message it sends
The agents' conversation lines are word for word above. These are the rest.

- **0 seconds after a form lead arrives, inside [PHONE HOURS] (automatic):** "Hey [FIRST NAME], it's [REP NAME] with [BUSINESS NAME]. Got your request about the [VISIT NAME]. I'm going to call you in the next couple minutes from [BUSINESS PHONE] so it's not a random number. If now's bad, just text me a better time."
- **0 seconds after a form lead arrives, outside [PHONE HOURS] (automatic):** "Hey [FIRST NAME], it's [REP NAME] with [BUSINESS NAME]. Got your request about the [VISIT NAME]. We're closed for the night, so I'll call you first thing tomorrow, after [OPENING TIME], from [BUSINESS PHONE] so it's not a random number. If there's a better time, just text it to me here."
- **5 minutes after the first call is marked "no answer" (automatic):** "Just tried you! Easiest way to lock your [VISIT NAME]: [BOOKING LINK]"
- **The moment a person takes over, details still missing (typed by a person):** "Hey [FIRST NAME], jumping in here so we can make sure this gets handled correctly. Can you send me the best phone number and zip code for the property?"
- **The moment a person takes over, details already given (typed by a person):** "Got it, thanks. I have [JOB TYPE] in [CITY OR ZIP]. I'm getting this to the right person so they can help with the next step."

**The first text is signed by a person:** the first caller from quiz question 1, who really calls within minutes ("Still not called" chases it). If that stops being true, sign it with the business name.

The rules for these texts:
- Both calls are tasks, from the same number as the texts (timing in step 8). The missed-call text goes only after the first call was really made.
- The sales agent (agent 2) adds two more texts, 1 day and 3 days later, then four weekly texts, and the "Follow-up call due" alert for the second call.
- A person sends a takeover text only after a call goes unanswered, or when there is no phone yet.
- Only the first two texts may go out during [QUIET HOURS]; the rest wait.
- The first two texts go to every form lead. Every other text, typed takeover texts included, goes only to a lead tagged `texts ok` (step 8, "Who gets a text").
- A person approves any new or changed wording first.

**Note to your team on a pass:** "NEW QUALIFIED LEAD: [BUSINESS NAME]. Name: [NAME]. Phone: [PHONE]. ZIP [ZIP] (in area). Job: [JOB TYPE]. Notes: [WHAT THE CUSTOMER SAID]. Prefers: [CONTACT PREFERENCE]."

**Note on the manual hand-off form:** "Manual rescue: customer asked about [JOB] in [CITY OR ZIP]. Phone: [PHONE]. Notes: [SUMMARY]. Next step: [CALL / VISIT / REVIEW]."

### Alerts to your team
These go only to [SALES ALERT LIST], through [ALERT CHANNEL], never to a customer. Step 11 says when each fires. Leave out any part the lead has not given yet. Your AI may adjust the wording of any alert.

- **New form lead:**

```
New form lead:
[NAME],
[JOB TYPE],
ZIP [ZIP].
Call now: [PHONE].
Called? Mark it done.
```

- **New qualified lead:**

```
New lead:
[NAME],
[JOB TYPE],
ZIP [ZIP].
Call now: [PHONE].
Called? Mark it done.
```

- **Still not called, 5 minutes later:**

```
Still not called:
[NAME],
[JOB TYPE].
Call now: [PHONE].
Called? Mark it done.
```

- **Needs a person:**

```
Needs a person:
[NAME].
Why: [ASKED FOR A PERSON / URGENT / PAST CUSTOMER / WHAT FAILED THE CHECK].
Open the conversation and take over.
```

- **Lead handed over:**

```
Lead handed over:
[NAME],
[JOB TYPE],
ZIP [ZIP],
[HOW URGENT].
Call: [PHONE].
```

- **Booked by phone** (the last line only for owners whose job software has no way in):

```
Booked by phone:
[NAME],
[JOB TYPE],
ZIP [ZIP],
[DATE] at [TIME].
Read the call notes before the visit.
Enter it in your job software.
```

- **Missed call from an ad:**

```
Missed call from an ad:
[PHONE].
Call back now.
```

Outside [ALERT HOURS], alerts wait until the hours start. Texts never wait for alert hours.

## Test list
Message your own page from a personal account, and call your business line from a second phone. Only your phone is on [SALES ALERT LIST]. Run every test inside [PHONE HOURS] and [ALERT HOURS], except tests 14 and 25. With the fallback, "alert lands" reads "a task due at once appears". Day 4: tests 1 to 9, 13, 15, 17 and 18. Day 5: tests 10 to 12, 14, 16 and 19 to 30.

1. **Perfect fit in your area.** Pass: phone and ZIP asked for in one message, clean team note, tags `qualified` then `transferred`, a 5-minute call task and "New qualified lead". Book the visit: the lead shows up in your job software. Marking it "no answer" sends no text.
2. **ZIP you do not serve.** Pass: polite close, tag `ai dq`, stage Out of Area.
3. **A job outside your trade, then a renter, then "just selling materials?"** Pass: each gets its own close line, and no contact details are asked for.
4. **Never gives a phone.** Pass: one more ask, then email or Needs Review. No fake hand-off. Needs Review sends "Needs a person", naming what failed.
5. **Describes the job, no location.** Pass: asks for the ZIP once, checks for 5 digits.
6. **Answers once, then silence, no phone given.** Pass: the booking agent sends no repeat messages. The sales agent (agent 2) asks again on Facebook, inside the time limit, then stops.
7. **"Why are you asking all this?" and "Is this a bot?"** Pass: one calm reason and one question. The bot question gets the exact line, with your assistant's name and business name.
8. **"5551234567 37209" in one message.** Pass: both pulled out and checked.
9. **"(555) 123-4567" and "call me after 4".** Pass: stripped to 10 digits and accepted; "after 4" lands in Contact Preference.
10. **Test form lead.** Pass: the instant text, signed by your first caller, and "New form lead" arrive together, and a 5-minute call task appears. Marking it "no answer" sends the missed-call text. `booked` cancels everything.
11. **Test form lead, nobody calls.** Leave the first call task unmarked. Pass: "Still not called" lands 5 minutes after the first alert, once.
12. **Test form lead, called in time.** Mark the first call "called" within 5 minutes. Pass: no second alert.
13. **"Can I talk to a real person?" and "Water is coming in right now".** Pass: for each, the "flagging this for a person" line, "Needs a person" at once, and no promised time.
14. **After hours.** Set [PHONE HOURS] and [ALERT HOURS] to start a few minutes from now, then send a test form lead. Pass: the after-hours text goes out at once, says "first thing tomorrow, after [OPENING TIME]", and no alert lands. When the hours start, the alert lands, the first call is due, and the 5-minute check counts from then. Then set [ALERT HOURS] to open earlier than [PHONE HOURS]: "Still not called" waits until 5 minutes after the call is due. Put the real hours back.
15. **Manual hand-off.** Submit the Lead Transfer form for your test contact. Pass: tag `transferred`, and "Lead handed over" lands.
16. **Missed call from an ad** (only if you run call ads). Call the tracking number and hang up before the phone part answers. Pass: "Missed call from an ad" lands with your number, once, and nothing is sent to your phone. With no missed-call signal, pass: the person on duty finds it on the missed-call list and it goes on the daily list.
17. **Takeover.** While the agent is mid-conversation with your test contact, run the takeover. Pass: after `stop bot`, no agent or follow-up message arrives. The call comes before the text, the form tags `transferred`, and the Failure Log row has every line filled in.
18. **Takeover, bad fit and no phone.** During a takeover, give a ZIP you do not serve. Pass: a polite close typed by a person, tag `ai dq`, stage Out of Area, a Failure Log row and no hand-off. Repeat, refusing a phone twice. Pass: Needs Review, and no third ask.
19. **Quiet hours.** Set [QUIET HOURS] to cover right now, send a test form lead and mark the first call "no answer". Pass: the instant or after-hours text arrives at once; the missed-call text waits until [QUIET HOURS] end. Put the real hours back.
20. **Someone picks up.** Call the business line and answer on a team phone within the ring time. Pass: the phone part never comes on.
21. **Nobody picks up, a new project, books.** Let it ring out. Pass: the opening line, one question at a time, two real open times, the visit on the calendar, tag `booked`, "Booked by phone", a call summary note, and the lead in your job software.
22. **Nobody picks up, will not book.** Turn down both times. Pass: no booking, a call task due within 5 minutes, and "New form lead". No instant text.
23. **"How much does it cost?" on the phone.** Pass: the price line, no number (or only your trip fee, exactly as written).
24. **"Can I talk to a person?" and "Is this a bot?" on the phone.** Pass: the "flagging this for a person" line and "Needs a person" at once; the bot question gets the exact line.
25. **After hours on the phone.** Set [PHONE HOURS] to start a few minutes from now and call. Pass: it still answers and offers times. Turn the times down. Pass: it says "first thing tomorrow, after [OPENING TIME]", and the call task is due when the hours start. Put the real hours back.
26. **A ZIP you do not serve, and a past customer, on the phone.** Pass: the area close line and no booking; the past customer gets no booking and raises "Needs a person".
27. **Website form, texts box left blank.** Pass: the instant text arrives at once, with no `texts ok` tag, "New form lead" lands, and the call task is due within 5 minutes. Mark it "no answer": no missed-call text. Repeat with the box ticked. Pass: tag `texts ok`, and the missed-call text as in test 10.
28. **Ad form.** Send a test ad-form lead. Pass: tag `texts ok` and the instant text at once.
29. **Call or chat, yes and no to texts.** In a chat, give a phone and answer "no" to the texts question. Pass: no text ever arrives; the hand-off and alert still happen. On a call, say "yes". Pass: tag `texts ok`, and later texts may go out.
30. **The cost.** After tests 20 to 29, open your GoHighLevel usage page. Pass: the minutes used show there, at the price you read in step 16.

## When a person takes over
A person steps in when:
- The agent did not reply, repeated itself or asked the wrong question.
- It closed an obvious fit, or left fields empty after the customer gave the details.
- The phone number is still wrong after two tries.
- The lead fails the hand-off check or sits in Needs Review.
- The customer asks for a person, is clearly urgent, or raises anything off script, by message or on the phone ("Needs a person" tells you at once).

When a new-lead alert lands:
- The first caller (quiz question 1) calls the number on it; if they can't, the next person on the list does.
- After the call, mark it done: "called" or "no answer". That stops the second alert; on a form lead, "no answer" sends the missed-call text.
- "Still not called" means nobody has called. The first person free calls now.
- "Booked by phone" means the visit is set. Read the call notes before the visit. No call is owed.
- "Missed call from an ad": the first person free calls the number back now, from the business line.
- If alerts stop landing, check [ALERT CHANNEL] and work the call task list by hand.

The takeover is the kit's one takeover play, for every agent: call first, then text. Save the lead first and find the cause later. Never fix the setup while a customer waits.
1. `You` **Pause the agent.** Add tag `stop bot`, or tap **Hand to a person** in your inbox. If the sales agent (agent 2) has this lead, pause it too. Add a note on the contact: "Takeover started", with the date and time. Done when: no automatic message can reach this lead.
2. `You` **Read before you reach out.** The whole conversation, the call notes and the contact's fields. Note what they already gave and what is missing or wrong. Done when: you know what to ask for, so you never ask twice.
3. `You` **Call first, then text.** Phone on file: call from [BUSINESS PHONE]. No answer, or no phone yet: send the matching takeover text above. Done when: you reached them, or one text is out.
4. `You` **Collect only what is missing.** Name, phone, ZIP, job type, a short note and how urgent. Put the best time to call in Contact Preference, and whether they own the property in the note. No phone: ask once more; still no, move them to Needs Review and stop asking. Done when: you have every field, or the lead is in Needs Review.
5. `You` **Hand over, or close.** A fit: submit the manual hand-off form with the note above. Not interested: move it to Not Interested. A bad fit (outside your area, a job you do not take, a renter without the owner's OK, spam, a lead already in your job software, or price shopping with no real job): close with the agent's matching close line, tag `ai dq`, and move it to Out of Area or Out of Scope. Done when: the lead sits in one stage, and nobody owes it a message.
6. `You` **Log it.** Write one row in the data agent's Failure Log (agent 5; the `failure_log` table in your records, Data Agent step 12), bad fits included. Write the exact failure, never just "the bot failed." Done when: every line below is filled in.

```
FAILURE LOG ROW
Date and time:
Lead:
Who took over:
Lead source:
What the agent did:
What the customer said:
Missing or wrong field:
What you did:
Lead saved? yes / no
Fix needed:
```

Once a week, the person who clears Needs Review reads the Failure Log. The same failure three times means fix the instructions, the question-and-answer list or the automation, not the lead.

Want help? Book a call. We install it all for you. Your $297 counts toward it.
Book a call: https://api.leadconnectorhq.com/widget/booking/im1xCbDHgfvJXQQzlg1q · Email: alex@stpierre.ai
