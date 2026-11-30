# The Reviews Agent
**The Jobs-On-Demand Flywheel Kit · piece 6 of 14 · Brand · agent 3 of 5 · installed on day 3**

> After every finished job, this agent checks the customer is happy, asks happy customers for an honest review and a referral, hands every problem to a person, and alerts your team the moment a person needs to act.

## What this agent does
Checks in after every finished job, then asks happy customers for a review, and sends push alerts to sales team to follow up with every customer for a review.

- Marks a job finished by itself when your job software says so, where it allows. Otherwise a person marks it.
- Sends a check-in the next business day. Sorts the answer: happy, has a question, unhappy, or no reply. No reply gets one second try, once a person approves it.
- Sends a question or complaint to a person. That customer gets no review link.
- Asks happy customers for an honest review, with one reminder, and offers your referral reward the next morning, as its own message.
- Sends past customers a useful reminder when there is a real reason, and stops the moment they say stop.
- Alerts your sales team for every happy customer with no review after the reminder. Alerts at once when a customer is unhappy, and wherever else a person must act.

"Every customer" means every happy customer, and every customer whose problem a person has marked fixed. An unhappy customer gets a person and a fix first, never a review ask.

## Your setup quiz
Answer these in plain words and paste them to your AI. It sets this agent up from them and skips what your job software already does.

1. **What do you run your jobs in?** Jobber, ServiceTitan, DripJobs, something else, or nothing. Linked on day 1 (`setup/LINK-YOUR-JOB-SOFTWARE.md`).
2. **How does it show a job is finished?** A "completed" status, a paid invoice, or nothing.
3. **Does it already send a review ask or a "how did we do?" text?** If yes, see "Skip what your job software already does".
4. **Who owns customer experience, who backs them up, and who handles open problems on the crew side?** Three names. One person can be two of them.
5. **Which jobs get a check-in call from a person instead of a text?** That list is [CALL-FIRST JOBS]. "None" is fine.
6. **What is your direct Google review link?** And any other review site you want. That is [DIRECT REVIEW LINK].
7. **Do you want a referral reward?** If yes: what the customer gets, what earns it, what the new customer gets (or nothing), the most rewards allowed, the end date, and who delivers it. If no, the referral message is skipped.
8. **Which past customers have a real reason to hear from you?** For example a seasonal check, a warranty date, or work near them. None, one or more groups.

Your AI writes the answers into `MY-NUMBERS.md` and fills every blank in this file. Nothing is left blank.

## What you need before you start
- **Your customer tool (GoHighLevel).** It sends the texts and keeps the job fields.
- **Your job software, linked both ways (day 1).** Where it allows, it marks the job finished. Where it does not, a person does.
- **A business texting line approved to send.** Until your carrier approves it, no automatic text goes out.
- **The `texts ok` tag.** Every text below goes only to a customer with it. The Booking Agent sets it, but goes in on day 4, so today your AI makes the tag, spelled the same.
- **Push alerts to your team's phones:** your customer tool's phone app notice, a text to the team member, or your team's chat app. From MY-NUMBERS.md: [ALERT CHANNEL], [SALES ALERT LIST] and [ALERT HOURS]. The customer experience owner and the backup must be reachable there too. **Fallback,** if none can: a task for the named person plus a daily list of open alert tasks. Then a person sees an alert only when they open the list.
- **Your own test contact.** Your own phone number, saved as a contact. Every test uses it and nothing else.
- **Three finished jobs** to pilot on before every crew.

Do not set a review or referral target yet. Get the asks going out reliably first, then measure.

## How to install it
Type **"install my reviews agent"**, or use the paste prompt at the end of `INSTALL-GUIDE.md`.

## Skip what your job software already does
A customer never gets two review asks.

| If your job software already sends | This agent |
|---|---|
| A review ask only after the customer says they are happy | Skips its own review ask and reminder. Still sends the check-in, routes problems, and sends alert A. |
| A review ask to every finished job, happy or not | Switch that ask off. An unhappy customer must never get a review link. This agent sends the ask instead. |
| Nothing | Builds everything below. |

## Step by step

**1. Answer the setup quiz. `You`**
Done when: your AI has every fact and no blank is left.

**2. Add the fields and stages. `You + AI`**
Job Completed At and Review Requested At were made by the Data Agent on day 2: reuse them, no second copies.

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

Stages, in order: Work Complete, Quality Check Due, then Happy, Unresolved or Unhappy, then Recovery Open (a problem) or Ready to Ask (happy), then Closed.
Done when: every field and stage exists, and the owner, backup and production contact are named. No finished job closes without a quality status and one owner.

**3. Mark finished jobs by themselves. `AI`**
Where your job software allows, one automation fills Job Completed At and moves the job to Work Complete when the job shows finished there. Where it does not, a person fills it the day the job is finished.
Done when: finishing a test job fills Job Completed At, or a named person owns filling it by hand.

**4. Build the check-in, the second try and the four routes. `You + AI`**
[CALL-FIRST JOBS] get a call from a person instead.

| Customer's answer | What happens |
|---|---|
| Happy, all done | Moves to Ready to Ask |
| Has a question, something open | A person owns it, with a dated next step |
| Unhappy, complaint | Every review, referral and promo ask stops. Recovery opens. |
| No reply | 2 business days after the check-in, the second try waits for a person to approve it (alert E). It sends only when they approve it. Or they call instead. Then leave the door open. |

- Sort only after the customer answers. A keyword or tag rule sorts only clear answers. Any complaint word goes to a person, never to happy. A person sorts every unclear or mixed reply.
- Never add a second answering assistant. The Booking Agent's answering assistant must not answer check-in replies (for example, it skips contacts at Work Complete or later).
- **No `texts ok` tag, no text.** The check-in and second try become alert D, a call. The review ask and reminder become alert A. The referral and past-customer messages are said on that call.
- A person, not the AI, decides when a complaint is fixed.

Done when: all four test answers land on the right route, the second try waits for a person's approval, the unhappy route sends no ask, and no answering assistant replies.

**5. Build the problem guard. `You + AI`**
When Quality Status turns to unresolved or unhappy:

1. Name one person as owner right away.
2. Acknowledge the exact concern. Do not argue. Do not diagnose by message.
3. Set the next contact or visit time.
4. Log what was promised and who promised it.
5. Check with the customer after the fix.
6. Only a person marks it resolved. A ticked-off office task does not release the review ask.

Done when: a test complaint pauses every promotional message until a person marks it resolved.

**6. Install the review ask, one reminder and the referral offer. `You + AI`**
You supply the direct review link. The AI builds the three messages in draft. They go only to happy customers, or after a person confirms a problem is fixed. A person sets Review Completed to yes when the review shows up, unless your tool can see your reviews.

Pick a reward the customer values, not another discount on work they just bought, easy to explain and safe for your budget. Fill this card from quiz question 7:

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

Each referring customer gets a referral code, carried on a link or card the AI makes. The AI tracks the referrer, the referred person, whether they qualified, booked and bought, and the reward owed and delivered. Never promise a reward nobody can deliver. No reward: skip the referral message.
Done when: your happy and unresolved test contacts get different behavior, the link opens the review page, and one test referral runs the full path with no duplicate contact or reward.

**7. Install the past-customer messages. `You + AI`**
Useful reminders, not a blast when the schedule is empty. Use the groups from quiz question 8:

- A seasonal check or maintenance visit is due.
- A past job with a real related need.
- A warranty or service anniversary.
- A past customer in an area where you are now working.
- A customer who asked you to come back after a date.

Never hint at a problem you cannot know about or make up urgency. Only message people you have a lawful reason to contact, and always give a way to opt out.
Done when: every group has a reason, an owner, an exact message, a source tag and a stop rule.

**8. Add the source tags. `AI`**
So the Data Agent can trace each new inquiry back to the finished job:

- `post-job-review`
- `customer-referral-[CODE]`
- `past-customer-reactivation-[CAMPAIGN]`

Done when: a test referral and a test past-customer reply each show the correct source.

**9. Build the team alerts. `You + AI`**
One automation per alert under "Alerts to your team", using [ALERT CHANNEL], [SALES ALERT LIST] and [ALERT HOURS] from day 1. When each fires is in ORDER OF WORK below. With the fallback, each alert is a task for the same person, on a daily list with a named checker.
Done when: an alert marked TEST reaches every person on [SALES ALERT LIST], the customer experience owner and the backup.

**10. Run the test list. `You + AI`**
Shorten the waits to a minute or two and point every alert at your own phone. Put the real waits and people back after.
Done when: every test passes and no test message reaches a real customer.

**11. Approve, pilot, then keep watch. `You`**
A person approves every message once, before a customer sees it, and approves each second try before it sends. Run the full loop on three finished jobs before every crew. Then:

- Daily: every finished job has a quality status and one owner. Unresolved and unhappy jobs are visible, with asks paused.
- Daily: every alert has a person who acted on it, logged on the record. No second try is left waiting for approval.
- Weekly: check five finished jobs from check-in through source tag, and that referral rewards owed match rewards delivered.

Done when: three pilot jobs ran cleanly, every alert reached the right person, and the daily and weekly checks have an owner.

## The agent's instructions
The written rules for the Reviews Agent. Your AI builds the automations from them, and the person who sorts replies follows them. Do not paste them into an answering assistant.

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
   - No reply after 2 business days: hold the second try for a
     person to approve, and send alert E (no reply to the check-in).
     Send the second try, once, only after a person approves it. A
     person who calls instead logs the call and sets Quality Status.
     If 3 business days pass after the second try is sent with no
     reply, set unreachable, send alert F (unreachable), and leave
     the door open.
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
- Send only messages a person has approved. Never send a second try
  before a person approves it. If you have no approved message for a
  case, send nothing and send alert H (no approved message).
- Log every send, reply, promise and status change on the record.
```

## Every message it sends
Each one is approved by a person once, before a real customer sees it. [NAME] is a real person on your team who reads the replies.

**1. Check-in.** Next business day after the job is marked complete.

> hi [FIRST NAME], it's [NAME] with [COMPANY]. thanks again for having us out. how did the crew do on your [PROJECT] yesterday?

If the job was not finished the day before (a Friday job checked on Monday), change "yesterday" to the day it was finished.

**2. Second try.** Once only, if there is no reply. 2 business days after the check-in it waits for a person to approve it, and sends only when they do.

> are you getting these? just want to make sure your [PROJECT] turned out the way you wanted.

**3. Review ask.** Only after a happy answer, or after a person confirms a problem is fixed.

> glad everything landed the way it should. would you mind sharing an honest review and adding a photo if you're comfortable? it helps nearby homeowners understand what the work actually looks like: [DIRECT REVIEW LINK]

**4. Review reminder.** Once, 4 days after the ask, and only if no review is logged.

> quick reminder in case the review link got buried: [DIRECT REVIEW LINK]. no pressure. an honest review helps us improve and helps neighbors know what to expect.

**5. Referral offer.** To happy customers only, the morning after the review ask, as its own message, or said in person. Skipped if you have no referral reward.

> if a neighbor asks who did the work, here's the referral link/card. if they [APPROVED TRIGGER], we'll send you [APPROVED REWARD]. it is separate from reviews. there's nothing you need to post.

**6. Past-customer reminder.** Only to an approved group, on that group's date. Example:

> hi [FIRST NAME], it's [COMPANY]. we completed your [PROJECT] around this time last year. we're checking nearby homes for [RELEVANT SEASONAL CONDITION]. want us to include yours, or would you rather not receive these reminders?

### Alerts to your team
These go through [ALERT CHANNEL], never to a customer. Your AI may adjust the wording. Blanks come from the record. [REPLY] is the customer's own words. "Mark it done" means: close the task once you have done what the alert says.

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

Ask for an honest review only. No reward, discount or gift for a review or a rating. If the customer raises a problem, it goes to the customer experience owner and the asks stop.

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

**E. No reply to the check-in.** To the customer experience owner, 2 business days after the check-in, with no reply. The second try waits for their approval.

```
No reply to check-in:
[FIRST NAME],
[PROJECT],
ZIP [ZIP].
Second try is ready.
Approve it to send,
or call: [PHONE].
Mark it done.
```

**F. Unreachable.** To the customer experience owner, 3 business days after the second try is sent, with no reply.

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
| 1 | Job finished in your job software | Job Completed At fills by itself and the check-in goes the next business day. If your software can't, a person fills it and the check-in still goes. |
| 2 | Happy customer | Moves to Ready to Ask. Gets the review ask with a working link. |
| 3 | Open question | A person is named owner with a dated next step. No review or referral ask goes out. |
| 4 | Complaint | Every review, referral and promo message stops. Recovery opens. Asks stay paused until a person marks it resolved. |
| 5 | No reply | After 2 business days, alert E arrives and the second try does not send until you approve it. Once approved, it sends once. After 3 more business days, the record shows unreachable and alert F arrives. Nothing else is sent to the test contact. |
| 6 | Review completed | No reminder goes out. |
| 7 | Happy, referral reward set | The referral offer goes the morning after the review ask, as its own message. |
| 8 | Referral meets the trigger | The reward is logged as owed, once. No duplicate contact is made. |
| 9 | Referral does not meet the trigger | No reward is logged. |
| 10 | Past customer opts out | All past-customer messages to that contact stop. |
| 11 | Happy, no review after the reminder | 4 days after the reminder, alert A arrives once, with name, job, ZIP and number. The test contact gets no new message. |
| 12 | Happy, Review Completed set to yes before the wait ends | No review follow-up alert goes out. |
| 13 | Happy, then opts out before the wait ends | No review follow-up alert goes out. |
| 14 | Complaint, alert check | Alert B arrives at once, with the customer's words. No alert A ever goes out while it is open. |
| 15 | Open question, a [CALL-FIRST JOBS] job, a case with no approved message | Each sends its own alert (C, D or H) once, to the right person. |
| 16 | Event outside [ALERT HOURS] | The alert waits and arrives first thing when the hours start. |
| 17 | Mixed reply ("looks good, but the gate won't close") | No rule sets it to happy. A person sorts it. No review ask goes out first. |
| 18 | Any reply to the check-in | The Booking Agent's answering assistant stays silent. Only this agent's approved messages reach the test contact. |
| 19 | Customer without the `texts ok` tag | No text reaches the test phone. Alert D comes for the check-in call. After a person sets Quality Status to happy, alert A comes for the review ask, once. |
| 20 | Job software already sends a review ask | Your test phone gets one review ask, never two, and an unhappy test customer gets none. |

## When a person takes over
The agent stops and a person steps in when:

- Any team alert, A to H, arrives. The person does what the alert says and logs it on the record. For alert E, that means approving the second try, or calling instead.
- Your job software could not mark a job finished. A person fills Job Completed At.
- A complaint needs to be marked fixed. Only a person does this, after checking with the customer.
- The customer opts out, or someone puts a hold on the record (tag: `stop bot`).

---

Want help? Book a call. We install it all for you. Your $297 counts toward it.
Book a call: https://api.leadconnectorhq.com/widget/booking/im1xCbDHgfvJXQQzlg1q · Email: alex@stpierre.ai
