# Your Inbox
**The Jobs-On-Demand Flywheel Kit · part of Your Records Setup Guide · day 4**

> One page where your team sees every conversation. Texts, Facebook and Instagram messages, notes from your job software, and email once you link it. Whoever has waited longest is on top. Your AI (ChatGPT or Claude) builds it with you. You set it up on day 4, with the Booking Agent's message part.

## Why you want it
Today your messages live in three or four places. A homeowner texts the business line, then messages your Facebook page, then your rep writes a note in your job software. Nobody sees the whole story, and somebody waits.

Your inbox fixes that:
- **One list.** Everyone who is waiting on you, the longest wait on top.
- **One conversation.** Every message both ways, in order, with where it came from.
- **One person card.** What they asked for, where they are (new, booked, quoted, won, finished), the next step, and the buttons your team needs.

## What it looks like
Open `inbox/index.html` (double-click it). It opens with made-up people, marked **EXAMPLE**. Click around: nothing is sent and nothing is saved. `inbox/example.png` is a picture of it.

The page has three parts. On a phone they become three tabs.

| Part | What it shows | What your team does there |
|---|---|---|
| **1. Conversations** | Everyone, "Waiting on us" first, longest wait on top. Each row: name, town, where they came from, their last message, how long they've waited, their stage. | Search. Tap a filter: Waiting on us, New, Booked, Quoted, Won, Finished, Handed to a person. |
| **2. The conversation** | Every message both ways, by day. Each one says what it came through (text, Facebook, your job software, email) and whether it was automatic. | Show only one kind. Hide the automatic ones. Write a reply and send it by text, Facebook or email. |
| **3. The person** | What they asked for, came from, town, phone, who has it, the visit or the quote, and the next step. | **Reply**, **Call**, **Mark it done**, **Hand to a person**. |

What the four buttons do:
- **Reply** jumps to the reply box. Your texting software sends it from your business number.
- **Call** opens your phone's dialer with their number.
- **Mark it done** takes them off "Waiting on us". If they write again, they come back on top.
- **Hand to a person** pauses the agents for that person (the same as the `stop bot` tag) and alerts the person you pick. It's the first step of the takeover in `agents/01-booking-agent.md`.

## What you need before you start
- Your records set up (`setup/SETUP-SUPABASE.md`) and the Data Agent's tables built (day 2).
- Your job software linked (`setup/LINK-YOUR-JOB-SOFTWARE.md`, day 1).
- Your GoHighLevel key, already saved by your AI on day 1.
- The work email of each person who should open the inbox.
- Nothing new to buy. The page lives on a free web address (step 9).

## Step by step

1. `You` **Open the example.** Double-click `inbox/index.html`. Tap a few people, try each button, and type a reply. Send only shows what would be sent.
   Done when: you've seen all three parts.

2. `You + AI` **Pick who opens it.** Tell your AI each person's name, work email and job (for example "Sam, sales rep"). Only these people can open your inbox.
   Done when: the list is written in `MY-NUMBERS.md` under "Who opens the inbox".

3. `AI` **Add the inbox to your records.** Your AI reads `inbox/records.sql`, checks your real table and column names, fixes only the part marked "MATCH THIS TO YOUR RECORDS", and runs it in your Supabase project. It adds four tables and one view, and changes nothing you already have. Then it adds your team to the `inbox_team` table.
   Done when: the four `inbox_` tables and the `inbox_people` view show in Supabase's Table Editor, and your team list is in `inbox_team`.

4. `AI` **Bring in your texting software's messages.** Two parts:
   - **Right away:** a GoHighLevel workflow, "Inbox: new message", starts when a customer replies on any channel. Its webhook step sends the message to a small function in your Supabase project, which saves it in `inbox_messages`.
   - **Catch-up, every 15 minutes:** the Data Agent's timed job also pulls every new GoHighLevel message, both ways. That includes the ones your agents sent. It skips any message already saved, so nothing shows twice.
   Done when: a text from your phone to the business line shows in `inbox_messages` within a minute, and the agent's reply shows within 15 minutes.

5. `AI` **Bring in your job software's messages.** This rides on the link you built on day 1 (`setup/LINK-YOUR-JOB-SOFTWARE.md`). Your AI adds one more Zap to it, if your job software allows it:
   - **If Zapier can see notes or customer messages** in your job software: the Zap copies each one into `inbox_messages`, marked as your job software.
   - **If it can't:** the inbox still shows each job event from the link as a line from your job software: quote sent, won, finished, paid.
   Your AI tells you which one you have.
   Done when: a note on your test contact's job in your job software shows in that person's conversation.

6. `AI` **Set up how replies go out.** The page never holds your GoHighLevel key. When someone presses Send, the reply is saved as "waiting". A small function in your Supabase project picks it up within seconds. It sends it through GoHighLevel from your business number, and marks it sent. If it fails, it's marked failed and your AI tells you why.
   Done when: a reply from the page reaches your own phone, and the outbox shows it as sent.

7. `AI` **Wire the two buttons.** "Hand to a person" adds `stop bot` to that contact in GoHighLevel and pauses the Follow-Up Agent for them. It sends the "Needs a person" alert to whoever was picked. "Mark it done" only changes the inbox.
   Done when: handing your test contact to yourself stops the agent and lands the alert on your phone.

8. `AI` **Point the page at your records.** In `inbox/index.html`, your AI changes only the block marked "YOUR RECORDS". It sets `mode` to `'live'`. It adds your records' web address and your **publishable** key (never the secret key). It adds your business name, your job software's name and your time zone.
   Done when: that block is filled and nothing else in the page changed.

9. `You + AI` **Put the page on a free web address.** Your AI walks you through Cloudflare Pages (free plan): you sign up, then drag the `inbox` folder onto the upload box. Leave out `example-data.json` and `example.png`. In Supabase, under Authentication, your AI adds that web address as an allowed sign-in address. The page holds no secret. Messages only show after a team member signs in.
   Done when: the web address opens a "Sign in to your inbox" box.

10. `You` **Sign in once on each phone and computer.** Each person types their work email and taps the link they get. Then they save the page to their phone's home screen.
    Done when: everyone on the list can see the inbox on their own phone.

## Email: later, and only if you want it
You can skip email at launch. Texts, Facebook messages and your job software cover most homeowners.

When you want it, the easy way is to connect your business mailbox inside GoHighLevel (Settings, then Email Services). Emails then arrive through the same catch-up in step 4. Your AI sets `emailLinked: true` in the page, and Email shows as a way to reply.

## How your team uses it each morning
1. Open the inbox. Tap **Waiting on us**.
2. Start at the top. That person has waited longest.
3. Read the conversation, then the next step on the right.
4. Reply, call, or hand it to the right person.
5. When nothing more is owed, tap **Mark it done**.
6. Stop when "Waiting on us" shows "Nobody is waiting on you."

Then check it again after lunch and before you close. Add it to the morning line on your Team Action Card.

## Test (five lines)
1. Text the business line from your phone. Pass: you're on top of "Waiting on us" within a minute.
2. Message your Facebook page. Pass: it shows in the same conversation, marked Facebook.
3. Add a note to your test job in your job software. Pass: it shows in that conversation (or, without a notes Zap, the job's next event does).
4. Reply from the page by text. Pass: it reaches your phone from the business number, and shows in the conversation.
5. Tap **Hand to a person**, then **Mark it done**. Pass: the agent stops, the alert lands, and you leave "Waiting on us" until you text again.

## If you get stuck
- Tell your AI: "I'm stuck on Your Inbox, step [number]. Here is what I see." Paste a screenshot.
- **The sign-in link never arrives:** check spam, and check the email is in `inbox_team`. Supabase's built-in email sender has a low hourly limit; your AI can switch it to your own mail sender.
- **A message is missing:** wait one 15-minute catch-up. Still missing? Your AI checks the "Inbox: new message" workflow and the catch-up job.
- Menus move. If a name isn't where this guide says, search for it inside that app.

Then go back to `INSTALL-GUIDE.md` (in the main kit folder), day 4.

---

Want help? Book a call. We install it all for you. Your $297 counts toward it.
Book a call: https://api.leadconnectorhq.com/widget/booking/im1xCbDHgfvJXQQzlg1q · Email: alex@stpierre.ai
