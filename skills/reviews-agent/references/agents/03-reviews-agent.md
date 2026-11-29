# The Reviews Agent
**The Jobs-On-Demand Flywheel Kit · piece 6 of 14 · Brand · agent 3 of 5 · installed on day 3**

> After every finished job, this agent checks the customer is happy, asks happy customers for an honest review and a referral, hands every problem to a person, and alerts your team the moment a person needs to act.

## What this agent does
Checks in after every finished job, then asks happy customers for a review, and sends push alerts to sales team to follow up with every customer for a review.

- Marks a job finished by itself when your job software says it is, where your software allows. Otherwise a person marks it.
- Sends a check-in the next business day after a job is finished.
- Sorts the answer four ways: happy, has a question, unhappy, or no reply. No reply gets one second try.
- Sends a question or complaint to a person. That customer gets no review link.
- Asks happy customers for an honest review, with one reminder, and offers your referral reward the next morning, as a separate message.
- Sends past customers a useful reminder when there is a real reason, and stops the moment they say stop.
- Alerts your sales team for every happy customer with no review after the reminder, so a person follows up. Alerts at once when a customer is unhappy, and wherever else a person must act.

"Every customer" here means every happy customer, and every customer whose problem a person has marked fixed. An unhappy customer gets a person and a fix first, never a review ask.

## Your setup quiz
Answer these first, in plain words. Paste your answers to your AI. It sets this agent up from them and skips what your job software already does.

1. **What do you run your jobs in?** Jobber, ServiceTitan, DripJobs, something else, or nothing. Your AI linked it on day 1 (`setup/LINK-YOUR-JOB-SOFTWARE.md`).
2. **How does your job software show a job is finished?** A "completed" status, a paid invoice, or nothing. Your AI uses it to mark Job Completed At by itself, where your software allows.
3. **Does your job software already send a review ask or a "how did we do?" text?** If yes, see "Skip what your job software already does".
4. **Who owns customer experience, who backs them up, and who handles open problems on the crew side?** Three names. One person can be two of them.
5. **Which jobs get a check-in call from a person instead of a text?** Your high-ticket or complicated jobs. That list is [CALL-FIRST JOBS]. "None" is fine.
6. **What is your direct Google review link?** And any other review site you want asks for. That is [DIRECT REVIEW LINK].
7. **Do you want a referral reward?** If yes: what the customer gets, what earns it, what the new customer gets (or nothing), the most rewards allowed, the end date, and who delivers it. If no, the referral message is skipped.
8. **Which past customers have a real reason to hear from you?** For example a seasonal check, a warranty date, or work near them. Pick none, one or more groups.

Your AI writes the answers into `MY-NUMBERS.md` and fills every blank in this file from them. Nothing is left blank.

## What you need before you start
- **Your customer tool (GoHighLevel).** It sends the texts and keeps the job fields.
- **Your job software, linked both ways (day 1).** Where it allows, it marks the job finished and the Reviews Agent starts from that. Where it does not, a person marks the job finished in your customer tool.
- **A business texting line that is approved to send.** Until your phone carrier has approved the line, no automatic text will go out.
- **The `texts ok` tag,** set by the Booking Agent when a customer agreed to texts. Every text below goes only to a customer with that tag. The Booking Agent goes in on day 4, so today your AI makes the tag, spelled the same; the Booking Agent reuses it.
- **Your setup quiz answers** (above): the three named people, [CALL-FIRST JOBS], [DIRECT REVIEW LINK], and your referral reward card (step 6) if you want one.
- **Push alerts to your team's phones,** sent by an automation: your customer tool's own phone app notice, a text to the team member, or your team's chat app. From MY-NUMBERS.md: [ALERT CHANNEL], [SALES ALERT LIST] (who gets review follow-up alerts) and [ALERT HOURS]. The customer experience owner and the backup must also be reachable on [ALERT CHANNEL]. **Fallback,** if none can: a task for the named person plus a daily list of open alert tasks. Then nothing reaches a phone; a person sees an alert only when they open the list.
- **Your own test contact.** Your own phone number, saved as a contact. Every test uses this and nothing else.
- **Three finished jobs** to pilot on before you roll this out to every crew.

Do not set a review or referral target yet. First get the asks going out reliably. Then measure your own numbers.

## How to install it
To install this agent alone, type **"install my reviews agent"**, or use the paste prompt at the end of `INSTALL-GUIDE.md`.

## Skip what your job software already does
A customer never gets two review asks. Your AI asks in quiz question 3, then checks it with you.

| If your job software already sends | This agent |
|---|---|
| A review ask only after the customer says they are happy | Skips its own review ask and reminder. It still sends the check-in, routes problems, and sends alert A. |
| A review ask to every finished job, happy or not | Switch that ask off in your job software. An unhappy customer must never get a review link. This agent sends the ask instead. |
| Nothing | Builds everything below. |

## Step by step

**1. Answer the setup quiz. `You`**
Paste your answers to your AI.
Done when: your AI assistant has every fact and no blank is left.

**2. Add the fields and stages. `You + AI`**
Add these fields to each job record. Job Completed At and Review Requested At were made by the Data Agent on day 2: reuse them, and make no second copies.

| Field | What goes in it |
|---|---|
| Job Completed At | The checked date and time |
| Completion Owner | The person who answers for the job |
| Quality Status | happy / unresolved / unhappy / unreachable |
| Issue Owner | The person fixing the problem |
| Review Requested At | Date and time |
| Review Completed | yes / no / unknown |
| Referral Offered | The exact approved program |
| Referral Source Customer | The record ID of the customer who referred |
| Next Reminder Date | The next past-customer message this person agreed to |

Add these eight stages, in this order: Work Complete, Quality Check Due, then Happy, Unresolved or Unhappy, then Recovery Open (a problem) or Ready to Ask (a happy customer), then Closed. You name the owner, the backup and the production contact.
Done when: every field and stage exists, and the owner, the backup and the production contact are named. From here on, no finished job closes without a quality status and one owner.

**3. Mark finished jobs by themselves. `AI`**
Where your job software allows, the AI builds one automation: when the job shows finished there (quiz question 2), it fills Job Completed At and moves the job to Work Complete. Where it does not allow it, a person fills Job Completed At the day the job is finished, and the daily check in step 11 catches any job left open.
Done when: finishing a test job in your job software fills Job Completed At in your customer tool, or a named person owns filling it by hand.

**4. Build the next-business-day check-in and the second try. `You + AI`**
The AI builds the check-in message, the second try, and the four routes below. [CALL-FIRST JOBS] get a call from a person instead.

| Customer's answer | What happens |
|---|---|
| Happy, all done | Moves to Ready to Ask |
| Has a question, something open | A person owns it, with a dated next step |
| Unhappy, complaint | Every review, referral and promo ask stops. Recovery opens. |
| No reply | One second try, 2 business days after the check-in. Then leave the door open. |

Replies are sorted only after the customer answers, by automations and by a person. Never add a second answering assistant: the Booking Agent allows exactly one, and two means double replies.
- An automation (a keyword or tag rule) sorts only clear answers. Any complaint word sends the reply to a person, never to happy.
- A person sorts every unclear or mixed reply, and sets Quality Status.
- The Booking Agent's answering assistant must not answer check-in replies. For example, it skips contacts at Work Complete or later.
- **No `texts ok` tag, no text.** The check-in and the second try become alert D, a check-in call. The review ask and the reminder become alert A, so a person asks by phone. The referral offer and past-customer messages are said on that call, never texted.

A person, not the AI, decides when a complaint is fixed.
Done when: all four test answers from your own test contact land on the right route, the unhappy route sends no ask, and no answering assistant replies to them.

**5. Build the problem guard. `You + AI`**
When Quality Status turns to unresolved or unhappy:

1. Name one person as owner right away.
2. Acknowledge the exact concern. Do not argue. Do not diagnose by message.
3. Set the next contact or visit time.
4. Log what was promised and who promised it.
5. Check with the customer after the fix.
6. Only a person can mark it resolved. A ticked-off office task does not release the review ask.

Done when: a test complaint pauses every promotional message, and they stay paused until a person marks it resolved.

**6. Install the review ask, one reminder and the referral offer. `You + AI`**
You supply the direct review link. The AI builds the ask, the reminder and the referral offer, in draft. They go only to customers on the happy route, or after a person has confirmed a problem is fixed. A person sets Review Completed to yes when the review shows up, unless your tool can see your reviews by itself.

If you want a referral reward, pick one the customer values, not another discount on work they just bought. Keep it easy to explain and safe for your budget. Fill in this card from quiz question 7:

```text
REFERRAL PROGRAM
Customer who refers gets: [APPROVED THIRD-PARTY REWARD]
What earns it: [REFERRED PERSON BOOKS or BUYS - PICK ONE]
New customer gets: [APPROVED OFFER or NONE]
Services and area it covers: [FACT]
Most rewards allowed: [LIMIT]
Ends: [DATE or NONE]
Owner: [NAME]
Tracking: referring customer's record ID + referral code
Review needed: NONE
```

Give each referring customer a referral code. The AI makes the referral link or card that carries the code. The referral message sends it. The AI tracks the referring customer, the referred person, whether they qualified, booked and bought, the reward owed and the reward delivered. Never promise a reward nobody can deliver. No reward: skip the referral message.
Done when: your happy test contact and your unresolved test contact get different behavior, the direct link opens the review page, and one test referral runs the full path without making a duplicate contact or a duplicate reward.

**7. Install the past-customer messages. `You + AI`**
These are useful reminders, not a blast you send when the schedule is empty. Use the groups you picked in quiz question 8:

- A seasonal check or maintenance visit is due.
- A past job with a real related need.
- A warranty or service anniversary.
- A past customer in an area where you are now working.
- A customer who asked you to come back after a date.

Do not hint at a new problem you cannot know about. Do not make up urgency. Only message people you have a lawful reason to contact, and always give a way to opt out.
Done when: every group has a reason, an owner, an exact message, a source tag and a stop rule.

**8. Add the source tags. `AI`**
Tag every new inquiry so the Data Agent can trace it back to the finished job:

- `post-job-review`
- `customer-referral-[CODE]`
- `past-customer-reactivation-[CAMPAIGN]`

Done when: a test referral and a test past-customer reply each show up with the correct source.

**9. Build the team alerts. `You + AI`**
Keep the alert settings you put in `MY-NUMBERS.md` on day 1 ([ALERT CHANNEL], [SALES ALERT LIST], [ALERT HOURS]). The AI builds one automation per alert under "Alerts to your team", sent to the person named there. When each fires is in ORDER OF WORK in the instructions. Alert A fires 4 days after the reminder. Alert B fires the moment Quality Status turns to unhappy. With the fallback, each alert is a task for the same person, on a daily list with a named checker.
Done when: an alert marked TEST reaches every person on [SALES ALERT LIST], the customer experience owner and the backup (with the fallback: a task for each, on the daily list).

**10. Run the test list. `You + AI`**
The list is below. Shorten the waits to a minute or two, and point every alert at your own phone. Put the real waits and people back after.
Done when: every test passes and no test message reaches a real customer.

**11. Approve, pilot, then keep watch. `You`**
A person approves every message once, before a customer sees it. Run the full loop on three finished jobs before you roll it out to every crew. Then:

- Daily: every finished job has a quality status and one owner. Unresolved and unhappy jobs are visible, and their asks are paused.
- Daily: every alert sent has a person who acted on it, logged on the record. With the fallback, the named person works the daily list.
- Weekly: check five finished jobs from check-in through source tag.
- Weekly: referral rewards owed match rewards delivered.

Done when: three pilot jobs have run cleanly, every alert they raised reached the right person, and the daily and weekly checks have an owner.

## The agent's instructions
These are the written rules for the Reviews Agent. Your AI assistant builds the automations from them, and the person who sorts replies follows them. Do not paste them into an answering assistant. The automations send the approved messages. Keyword or tag rules and a person sort each reply by the four routes (step 4). The alerts are the step 9 automations, and they fire when Quality Status is set.

```text
You are the reviews agent for [COMPANY], a [TRADE] business in
[SERVICE AREA]. You work by text only.

YOUR JOB
After a job is marked complete, check the customer is happy. Ask
happy customers for an honest review and offer the referral reward.
Send every question and complaint to a person. Send a team alert
every time a person needs to act.

FACTS
Customer experience owner: [NAME]
Backup: [NAME]
Production contact for open problems: [NAME]
Direct review link: [DIRECT REVIEW LINK]
Referral reward: [APPROVED THIRD-PARTY REWARD], or none
What earns it: [APPROVED TRIGGER]
Jobs that get a call from a person, not a text: [CALL-FIRST JOBS]
How alerts reach phones: [ALERT CHANNEL]
Review follow-up alerts go to: [SALES ALERT LIST]
Alerts may go out during: [ALERT HOURS]

TEXTS CHECK
Text only a customer tagged texts ok. No tag: send no text. The
check-in and second try become alert D. The review ask and reminder
become alert A. The referral and past-customer messages are said by a
person on the call.

ORDER OF WORK
0. Job Completed At fills from the job software where it allows, or
   a person fills it. Nothing starts until it is filled.
1. The next business day after Job Completed At, send the check-in.
   For [CALL-FIRST JOBS], send no text. Send alert D (check-in call due).
2. Wait for the answer. Sort only after the customer replies. A
   keyword or tag rule sorts only clear answers; a person sorts the rest.
   - Happy or complete: set Quality Status to happy.
   - Question or something open: set unresolved. Assign the owner
     with a dated next step. Stop all asks. Send alert C (open
     question).
   - Complaint: set unhappy. Stop every review, referral and promo
     message. Open recovery. Send alert B (unhappy customer) at once.
   - No reply after 2 business days: send the second try, once, and
     alert E (no reply to the check-in). If 3 more business days
     pass with no reply, set unreachable, send alert F
     (unreachable), and leave the door open.
3. To happy customers only, send the review ask. Send one reminder
   4 days later. Never send a second reminder.
4. Wait 4 days after the reminder. If Review Completed is still not
   yes and no stop applies, send alert A (review follow-up) to
   [SALES ALERT LIST]. Then send that customer no more review
   messages. A person follows up and logs it.
5. If there is a referral reward, offer it as its own message, the
   morning after the review ask, inside [ALERT HOURS]. Never put it in
   the review ask. If it was handed over in person, log Referral
   Offered and skip the text. When a referral meets the trigger, log
   the reward as owed and send alert G (referral reward owed).
6. Send past-customer messages only to an approved group with a
   real reason.

TEAM ALERTS
- Use only the wording in "Alerts to your team" (A to H), blanks
  filled from the record. Team only, never a customer.
- Once per customer per event. Where a step 9 automation sends the
  alert when a status is set, setting the status is the send.
- A stop on a customer stops messages to them and alert A. It never
  stops alerts B to H.
- Outside [ALERT HOURS], hold the alert until they start.
- No phone channel: a task for the same person, on the daily list.

RULES
- Ask for an honest review. Never ask for a positive or five-star
  review.
- Never offer money, discounts, gifts or the referral reward for a
  rating or a public review.
- Never hide or block a bad review. A person fixes the problem and
  the customer's choice stays theirs.
- Never decide by yourself that a complaint is fixed. Only a person
  marks it resolved, after checking with the customer.
- Never argue. Never diagnose a problem by message.
- Never promise a reward that is not in the approved program.
- Never hint that a past customer has a new problem.
- Stop all messages to a customer on any of these: review done,
  opt-out, do-not-contact flag, complaint, or a person's hold (tag:
  stop bot).
- Stop past-customer messages on any reply.
- Send only messages a person has approved. If you have no approved
  message for a case, send nothing and send alert H (no approved
  message).
- Log every send, reply, promise and status change on the record.
```

## Every message it sends
Each one is approved by a person once, before a real customer sees it. [NAME] is a real person on your team who will read the replies.

**1. Check-in.** Next business day after the job is marked complete.

> Hi [FIRST NAME], it's [NAME] with [COMPANY]. Thanks again for having us out. How did the crew do on your [PROJECT] yesterday?

If the job was not finished the day before (a Friday job checked on Monday), change "yesterday" to the day it was finished.

**2. Second try.** Once only, 2 business days after the check-in, if there is no reply.

> Are you getting these? Just want to make sure your [PROJECT] turned out the way you wanted.

**3. Review ask.** Only after a happy answer, or after a person confirms a problem is fixed.

> Glad everything landed the way it should. Would you mind sharing an honest review and adding a photo if you're comfortable? It helps nearby homeowners understand what the work actually looks like: [DIRECT REVIEW LINK]

**4. Review reminder.** Once, 4 days after the ask, and only if no review is logged.

> Quick reminder in case the review link got buried: [DIRECT REVIEW LINK]. No pressure. An honest review helps us improve and helps neighbors know what to expect.

**5. Referral offer.** To happy customers only, the morning after the review ask, as its own message, or said in person. Never inside the review ask. Skipped if you have no referral reward.

> If a neighbor asks who did the work, here's the referral link/card. If they [APPROVED TRIGGER], we'll send you [APPROVED REWARD]. It is separate from reviews. There's nothing you need to post.

**6. Past-customer reminder.** Only to an approved group, on that group's date. Example:

> Hi [FIRST NAME], it's [COMPANY]. We completed your [PROJECT] around this time last year. We're checking nearby homes for [RELEVANT SEASONAL CONDITION]. Want us to include yours, or would you rather not receive these reminders?

### Alerts to your team
These go to your team through [ALERT CHANNEL], never to a customer. Each is a team alert, your AI may adjust the wording. The blanks come from the customer's record. [REPLY] is the customer's own words. "Mark it done" means: close the task once you have done what the alert says.

**A. Review follow-up.** To [SALES ALERT LIST]. 4 days after the reminder, if a happy customer still has no review logged.

```
Review follow-up:
[FIRST NAME],
[PROJECT],
ZIP [ZIP].
Happy, no review after the reminder.
Follow up for an honest review: [PHONE].
Already reviewed?
Set Review Completed to yes.
Mark it done.
```

The person asks for an honest review only. No reward, discount or gift for a review or a rating. If the customer raises a problem, it goes to the customer experience owner and the asks stop.

**B. Unhappy customer.** To the customer experience owner and the backup, at once. Outside [ALERT HOURS], first thing when they start.

```
Unhappy customer:
[FIRST NAME],
[PROJECT],
ZIP [ZIP].
They said: "[REPLY]".
All asks paused.
Own it today: [PHONE].
Mark it done.
```

**C. Open question.** To the Issue Owner, or the customer experience owner if none is named yet.

```
Open question:
[FIRST NAME],
[PROJECT],
ZIP [ZIP].
They said: "[REPLY]".
Set a dated next step: [PHONE].
Mark it done.
```

**D. Check-in call due.** To the customer experience owner, the next business day after a job in [CALL-FIRST JOBS] is finished.

```
Check-in call due:
[FIRST NAME],
[PROJECT],
ZIP [ZIP],
finished [DATE].
Call today: [PHONE].
Mark it done.
```

**E. No reply to the check-in.** To the customer experience owner, when the second try goes out.

```
No reply to check-in:
[FIRST NAME],
[PROJECT],
ZIP [ZIP].
Second try sent.
Rather call? [PHONE].
Mark it done.
```

**F. Unreachable.** To the customer experience owner, 3 business days after the second try, with no reply.

```
Unreachable:
[FIRST NAME],
[PROJECT],
ZIP [ZIP].
No reply to the second try.
Nothing more will send.
Your call: [PHONE].
Mark it done.
```

**G. Referral reward owed.** To the referral program owner named on the card in step 6.

```
Referral reward owed:
[REFERRER NAME] referred [NEW CUSTOMER NAME].
Deliver [APPROVED REWARD] and log it.
Mark it done.
```

**H. No approved message.** To the customer experience owner.

```
No approved message:
[FIRST NAME],
[PROJECT],
ZIP [ZIP],
[CASE].
Nothing was sent.
Decide the next step.
Mark it done.
```

## Test list
Use your own test contact and made-up jobs, with every alert pointed at your own phone (step 10). With the fallback, "alert arrives" reads "a task appears for the right person, on the daily list".

| # | Test | Pass mark |
|---|---|---|
| 1 | Job finished in your job software | Job Completed At fills by itself and the check-in goes the next business day. If your software can't do this, a person fills it and the check-in still goes. |
| 2 | Happy customer | Moves to Ready to Ask. Gets the review ask with a working link. |
| 3 | Open question | A person is named owner with a dated next step. No review or referral ask goes out. |
| 4 | Complaint | Every review, referral and promo message stops. Recovery opens. Asks stay paused until a person marks it resolved. |
| 5 | No reply | After 2 business days, the second try goes out once and alert E arrives. After 3 more, the record shows unreachable and alert F arrives. Nothing else is sent to the test contact. |
| 6 | Review completed | No reminder goes out. |
| 7 | Happy, referral reward set | The referral offer goes the morning after the review ask, as its own message. |
| 8 | Referral meets the trigger | The reward is logged as owed, once. No duplicate contact is made. |
| 9 | Referral does not meet the trigger | No reward is logged. |
| 10 | Past customer opts out | All past-customer messages to that contact stop. |
| 11 | Happy, no review after the reminder | 4 days after the reminder, review follow-up alert A arrives once, with name, job, ZIP and number. The test contact gets no new message. |
| 12 | Happy, Review Completed set to yes before the wait ends | No review follow-up alert goes out. |
| 13 | Happy, then opts out before the wait ends | No review follow-up alert goes out. |
| 14 | Complaint, alert check | Unhappy alert B arrives at once, with the customer's words. No review follow-up alert ever goes out while it is open. |
| 15 | Open question, a [CALL-FIRST JOBS] job, a case with no approved message | Each one sends its own alert (C, D or H) once, to the right person. |
| 16 | Event outside [ALERT HOURS] | The alert waits and arrives first thing when the hours start. |
| 17 | Mixed reply ("looks good, but the gate won't close") | No rule sets it to happy. A person sorts it and sets Quality Status. No review ask goes out first. |
| 18 | Any reply to the check-in | The Booking Agent's answering assistant stays silent. Only this agent's approved messages reach the test contact. |
| 19 | Customer without the `texts ok` tag | No text reaches the test phone. Alert D comes for the check-in call. After a person sets Quality Status to happy, alert A comes for the review ask, once. |
| 20 | Job software already sends a review ask | Your test phone gets one review ask, never two, and an unhappy test customer gets none. |

## When a person takes over
The agent stops and a person steps in when:

- A finished job that your job software could not mark. A person fills Job Completed At.
- Alert A: a happy customer has no review after the reminder. A person follows up for an honest review and logs the result. The agent sends that customer no more review messages.
- Alert B: the customer is unhappy. A person owns it the same day.
- Alert C: a question or something still open. The issue owner sets a dated next step.
- A complaint needs to be marked fixed. Only a person does this, after checking with the customer.
- Alert D: a [CALL-FIRST JOBS] job. A person makes the check-in call.
- Alert E: no reply to the check-in. The second try went; a person may call instead.
- Alert F: no reply to the second try either.
- Alert G: a referral reward is owed. A person delivers it and logs it.
- Alert H: no approved message for the case.
- The customer opts out, or someone on your team puts a hold on the record (tag: `stop bot`).

---

Want help? Book a call. We install it all for you. Your $297 counts toward it.
Book a call: https://api.leadconnectorhq.com/widget/booking/im1xCbDHgfvJXQQzlg1q · Email: alex@stpierre.ai
