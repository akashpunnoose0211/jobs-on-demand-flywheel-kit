# Link Your Job Software
**The Jobs-On-Demand Flywheel Kit · part of Your Records Setup Guide · day 1, required**

> Your job software keeps handling your jobs, quotes and invoices. This guide links it to your records, both ways. Booked visits go into your job software. Quote sent, won, finished and paid come back. Your AI (ChatGPT or Claude) does the building. You sign in and click where it tells you. Plan on about 1 hour, after GoHighLevel and Supabase are set up.

## Why this link matters
Without it, your agents are guessing.
- The Booking Agent books a visit, but your team never sees it in the job software.
- The Sales Agent keeps chasing a quote the homeowner already signed.
- The Reviews Agent never hears a job is finished, so no review gets asked for.
- The Data Agent can't count the cash you collected.

With it, every agent knows what happened and what to do next. This is required on day 1. Do it before any agent goes live.

## What goes each way

| Direction | What moves | What the agents do with it |
|---|---|---|
| **In** to your job software | A booked visit, as a new lead or request, with name, phone, email, address and notes | Your team works it where they already work |
| **Back** to your records | Quote sent, with the amount | The Sales Agent starts chasing the quote |
| **Back** to your records | Won (or lost), with the signed amount | Quote chasing stops. The win counts toward its ad. |
| **Back** to your records | Finished | The Reviews Agent checks in the next business day |
| **Back** to your records | Paid, with the amount | The Data Agent counts cash collected |

**The fields your AI fills are the agents' own:** Quote Sent At, Quote Amount, Decision Status (won or lost), Signed Date, Signed Amount, Job Completed At, Paid At and Paid Amount. Your AI makes them today, so each agent finds them ready on its day. The Data Agent copies them into your records every 15 minutes, from day 2.

## How the link works (for your AI)
The link runs through **Zapier**, a website that passes news from one app to another. Each "Zap" does one job.
- **The way in:** your AI makes a small GoHighLevel board called "Job Software Link", with one stage: "Send to job software". A GoHighLevel workflow moves a contact there when it gets the `booked` tag. One Zap watches that stage and creates the lead or request in your job software.
- **The way back:** one Zap per event. It finds the contact in GoHighLevel by email, then by phone. It adds a tag, such as `job: won`, and fills the fields where Zapier can. A GoHighLevel workflow on each tag fills the rest and stamps the date.
- **No doubles:** the Zap always looks for the person first. It creates a new contact only when nobody matches.

**What Zapier costs.** Zapier's free plan allows 100 tasks a month and only two-step Zaps. A busy shop will most likely need Zapier's paid plan. Check zapier.com/pricing before you start.

---

## Quick quiz: what do you run your jobs in?
Your AI asks you these, then opens only your part.

1. **Which software holds your jobs, quotes and invoices?** Jobber, ServiceTitan, DripJobs, Housecall Pro, something else, or none.
2. **Which plan are you on?** Look in its billing or account settings. Not sure? Your AI tells you where to look.
3. **Are you the admin?** You need admin rights to make the link.
4. **Do you have a Zapier account?** If not, you'll make one in step 1.
5. **What does your board call "quote sent"?** Some software marks it with a stage name. Write down your exact words.

| Your answer | Go to |
|---|---|
| Jobber | Part 1 |
| ServiceTitan | Part 2 |
| DripJobs | Part 3 |
| Housecall Pro | Part 4 |
| Something else | Part 5 |
| None, or a spreadsheet | Part 5, the last section |

Whatever your answer, read Part 6 if your software can only link one way.

---

## Steps every part starts with
1. `You` **Make a Zapier account** at zapier.com, or sign in to yours. Use the business email.
   Done when: you can see your Zapier dashboard.
2. `You` **Connect GoHighLevel in Zapier.** In Zapier, open Apps, then Add connection, then search "LeadConnector" (GoHighLevel's name in Zapier). Sign in and pick your sub-account.
   Done when: LeadConnector shows as connected.
3. `AI` **Make the fields, tags and board in GoHighLevel.** The eight fields above, one tag per event (`job: quote sent`, `job: won`, `job: lost`, `job: finished`, `job: paid`), and the "Job Software Link" board.
   Done when: your AI reads all eight fields, five tags and the board back to you.
4. `You + AI` **Build the small GoHighLevel workflows.** One moves a contact to "Send to job software" when it gets `booked`. One per tag fills its field and stamps the date. Your AI gives you one click at a time. Every workflow starts in draft, with the test filter on.
   Done when: adding `booked` to your test contact moves it to "Send to job software".

---

## Part 1: Jobber
**Verdict: you can link Jobber both ways yourself.** Jobber allows Zapier on its Connect, Grow and Plus plans. On a lower plan, the link can't be switched on. Upgrade, or use Part 6.

**Cost note:** your Jobber plan must include Zapier. Check Jobber's pricing page. Zapier's paid plan is likely needed too.

1. `You` **Connect Jobber in Zapier.** In Zapier, Apps, Add connection, search "Jobber". Sign in to Jobber as an admin and allow access.
   Done when: Jobber shows as connected.
   - Connect with a login that will stay. If that person leaves Jobber, the link drops and must be reconnected.
2. `You + AI` **The way in: booked visit becomes a Jobber request.** Zap: LeadConnector "Pipeline Stage Changed" (stage "Send to job software"), then Jobber "Find or Create Client", then Jobber "Create Request". Map name, phone, email, address and the booking notes.
   Done when: the Zap is on, in test mode.
3. `You + AI` **The way back, four Zaps.** Each one ends with LeadConnector "Add/Update Contact", matched by email, then phone.
   - **Quote sent:** Jobber "Quote Sent". Adds `job: quote sent`, fills Quote Sent At and Quote Amount.
   - **Won:** Jobber "Quote Approved". Adds `job: won`, fills Decision Status won, Signed Date and Signed Amount.
   - **Finished:** Jobber "Job Closed". Adds `job: finished`, fills Job Completed At.
   - **Paid:** Jobber "Invoice Updated", then a Zapier filter: only when the invoice shows paid. Adds `job: paid`, fills Paid At and Paid Amount. Your AI reads the exact "paid" word from a test invoice.
   Done when: all four Zaps are on.
4. `AI` **Note the one Jobber catch.** Jobber puts a request on the client's first property. A homeowner with two addresses needs a person to check the request.

**Test (on your test contact):**
- Add `booked`. Pass: a new request for your test contact shows in Jobber within a few minutes.
- In Jobber, send a quote to yourself. Pass: Quote Sent At and Quote Amount fill in GoHighLevel.
- Approve it. Pass: Decision Status reads won, with the signed amount.
- Close the job. Pass: Job Completed At fills.
- Mark a test invoice paid. Pass: Paid At and Paid Amount fill.
- Run it all twice. Pass: still one contact, never two.

---

## Part 2: ServiceTitan
**Verdict: ServiceTitan must open the door first. Then you can link it both ways yourself.** ServiceTitan allows Zapier only on The Works package, or an older legacy package. A ServiceTitan admin must ask for access with a form. ServiceTitan says adding you takes up to 2 business days. ServiceTitan provides this link "as is". It helps only with its own errors; Zapier helps with the Zaps.

**Start the form on day 1 morning,** so the wait doesn't hold up your week. Until access comes through, use Part 6 and keep going.

**Cost note:** ServiceTitan does not show The Works' price on its help pages. Ask your ServiceTitan account manager. Zapier's paid plan is likely needed too.

1. `You` **Check your package.** Ask your ServiceTitan account manager, or look in your agreement. Not on The Works or a legacy package? Go to Part 6.
   Done when: you know your package.
2. `You` **Ask for access.** Search ServiceTitan's help center for "ServiceTitan Zapier integration" and fill in the registration form it links. Include your Tenant ID. A ServiceTitan admin must fill it in. Questions go to integrations@servicetitan.com.
   Done when: ServiceTitan tells you your account is added.
3. `You` **Make the keys.** In ServiceTitan (Go), open Settings, then Integrations, then API Application Access. Connect the Zapier app. Set Booking Provider to "No restriction". Allow access, then generate the Client Secret. Save the Tenant ID, Client ID and Client Secret in your password manager.
   Done when: all three are in your password manager.
4. `You` **Connect ServiceTitan in Zapier.** Apps, Add connection, search "ServiceTitan". Enter the Tenant ID, Client ID and Client Secret. Pick the production setting.
   Done when: ServiceTitan shows as connected.
5. `You + AI` **The way in: booked visit becomes a ServiceTitan booking.** Zap: LeadConnector "Pipeline Stage Changed", then ServiceTitan "Create Booking". Use the GoHighLevel contact ID as the booking's own ID; ServiceTitan needs a unique one. The booking lands in the Bookings list on the Call Booking screen. Your office accepts it into a job there.
   Done when: the Zap is on, in test mode.
6. `You + AI` **The way back, four Zaps,** each ending with LeadConnector "Add/Update Contact".
   - **Quote sent:** ServiceTitan "New Estimate". ServiceTitan lists no "estimate sent" event, so a new estimate counts as sent. Fills Quote Sent At and Quote Amount.
   - **Won:** ServiceTitan "Updated Estimate", only when the estimate shows sold. Fills Decision Status won, Signed Date and Signed Amount.
   - **Finished:** ServiceTitan "Updated Job", only when the job shows completed. Fills Job Completed At.
   - **Paid:** ServiceTitan "New Payment". Fills Paid At and Paid Amount.
   Your AI reads the exact "sold" and "completed" words from a test estimate and a test job.
   Done when: all four Zaps are on.

**Test (on your test contact):**
- Add `booked`. Pass: a booking for your test contact shows in ServiceTitan's Bookings list.
- Make an estimate for it. Pass: Quote Sent At and Quote Amount fill in GoHighLevel.
- Mark it sold. Pass: Decision Status reads won, with the signed amount.
- Complete the job. Pass: Job Completed At fills.
- Take a test payment. Pass: Paid At and Paid Amount fill.
- Run it all twice. Pass: still one contact, never two.

---

## Part 3: DripJobs
**Verdict: you can link DripJobs both ways yourself.** DripJobs includes Zapier on its Advanced plan and above. On a lower plan, upgrade, or use Part 6.

**Cost note:** check DripJobs' pricing page for the Advanced plan. DripJobs' own help says you need Zapier's paid plan to send leads in.

1. `You` **Copy your DripJobs key.** In DripJobs, open Company Settings, then Integrations. Copy the Zapier key. Paste it into Zapier when it asks; never into a document.
   Done when: DripJobs shows as connected in Zapier.
2. `You + AI` **The way in: booked visit becomes a DripJobs appointment request.** Zap: LeadConnector "Pipeline Stage Changed", then DripJobs "Create Appointment Request & Deal". It lands on your board in Estimate Requested. Use "Create On-Site Estimate & Deal" instead if the visit time is already fixed.
   - DripJobs needs a real email and a full address. No email? The Zap stops, and your office gets a task to call.
   - Your AI turns curly quotes and odd symbols into plain letters first. One curly apostrophe in an address can stop the Zap.
   Done when: the Zap is on, in test mode.
3. `You + AI` **The way back, four Zaps,** each ending with LeadConnector "Add/Update Contact".
   - **Quote sent:** DripJobs has no "proposal sent" event. Use "Deal Stage Changed" to your own proposal-sent stage (your quiz answer 5). Backup: "Proposal Viewed". Fills Quote Sent At and Quote Amount.
   - **Won:** "Proposal Accepted". Fills Decision Status won, Signed Date and Signed Amount. Add a fifth Zap on "Proposal Rejected" for lost.
   - **Finished:** "Project Completed". Fills Job Completed At.
   - **Paid:** "New Payment Received". Fills Paid At and Paid Amount.
   Done when: all the Zaps are on.
4. `AI` **Check runs, not just the green light.** Zapier can show a DripJobs run as waiting to retry, not failed. Your AI checks the Zap history once a day in the first week.

**Test (on your test contact, with a real email and address):**
- Add `booked`. Pass: an appointment request for your test contact shows in Estimate Requested.
- Move the deal to your proposal-sent stage. Pass: Quote Sent At and Quote Amount fill in GoHighLevel.
- Accept the proposal. Pass: Decision Status reads won, with the signed amount.
- Complete the project. Pass: Job Completed At fills.
- Record a test payment. Pass: Paid At and Paid Amount fill.
- Put a curly apostrophe in the address and book again. Pass: the request still arrives.

---

## Part 4: Housecall Pro
**Verdict: on the MAX plan, you can link Housecall Pro both ways yourself. On a lower plan, only part of it links.** Housecall Pro's own Zapier app is small. It can only make a customer and tell you when a job is scheduled or completed. Quote sent, won, lost and paid come from Housecall Pro's Webhooks app (automatic notices). Housecall Pro's help says Webhooks and its API (developer interface) are only on the MAX plan. Neither needs Housecall Pro to approve you. Only an admin can make the API key.

**Which plan has the Zapier app is not settled.** Housecall Pro's help says Essentials, Essentials + and MAX. Its pricing page names Zapier only under MAX. Your AI checks the Zapier app card in your Housecall Pro account before you start.

**Cost note:** check Housecall Pro's pricing page for MAX. To catch Housecall Pro's notices, Zapier needs its "Webhooks by Zapier" app. Zapier's help says that is not on the free plan. Check zapier.com/pricing before you start.

1. `You` **Check your plan.** In Housecall Pro, open your account or billing settings. Not on MAX? Do steps 2, 3 and 4 only, then use Part 6 for quote sent, won, lost and paid.
   Done when: you know your plan.
2. `You` **Switch on the Zapier app.** In Housecall Pro, open My Apps, then All Apps. Find Zapier, click View Details, and click the switch in the top right. Refresh the page: Housecall Pro shows a key for Zapier. Then in Zapier, Apps, Add connection, search "Housecall Pro", and paste that key when Zapier asks. Never paste it into a document.
   Done when: Housecall Pro shows as connected in Zapier.
3. `You + AI` **The way in: booked visit becomes a Housecall Pro customer, or a lead on MAX.**
   - **Any plan with the Zapier app:** Zap: LeadConnector "Pipeline Stage Changed" (stage "Send to job software"), then Housecall Pro "Create Customer". Map name, phone, email, address and the booking notes. This makes a customer, not a job. Your office books the job from that customer.
   - **On MAX, better:** send it to Housecall Pro's Job Inbox as a lead. In Housecall Pro, open My Apps, then Job Inbox, and switch on API Leads. Then My Apps, All Apps, API Key Management, Generate API Key. Pick Full access. Paste the key into Zapier when it asks; never into a document. The Zap: LeadConnector "Pipeline Stage Changed", then Webhooks by Zapier "POST" to Housecall Pro's "Create Lead". Your AI reads the exact address and fields at docs.housecallpro.com first.
   - Housecall Pro's Zapier app has no "find" step. So a homeowner who books twice can show up twice in Housecall Pro. Your office checks for a double before booking the job.
   Done when: the Zap is on, in test mode.
4. `You + AI` **Finished, on any plan with the Zapier app.** Zap: Housecall Pro "New Completed Job", then LeadConnector "Add/Update Contact", matched by email, then phone. Adds `job: finished`, fills Job Completed At.
   Done when: the Zap is on.
5. `You + AI` **The way back on MAX: one Zap catches Housecall Pro's notices.** In Zapier, start a Zap with Webhooks by Zapier "Catch Hook" and copy the address it gives. In Housecall Pro, open My Apps, then All Apps, then the Webhooks app. Click the switch in the top right, paste the address, and click Save. Housecall Pro then shows a signing secret; save it in your password manager. Turn on only these notices: `estimate.sent`, `estimate.option.approval_status_changed` and `invoice.paid`.
   Done when: the Webhooks app shows "Active" and a test notice reaches the Zap.
6. `You + AI` **Split the notices, one branch per event,** each ending with LeadConnector "Add/Update Contact", matched by email, then phone.
   - **Quote sent:** `estimate.sent`. Adds `job: quote sent`, fills Quote Sent At and Quote Amount.
   - **Won or lost:** `estimate.option.approval_status_changed`. Approved adds `job: won`, fills Decision Status won, Signed Date and Signed Amount. Declined adds `job: lost` and fills Decision Status lost.
   - **Paid:** `invoice.paid`. Adds `job: paid`, fills Paid At and Paid Amount.
   Housecall Pro sends every notice to the one address you saved. So your AI splits them by the event name inside one Zap. It checks your Zapier plan allows that, or makes one Zap per event with a filter instead.
   Housecall Pro's help does not show what each notice holds. Your AI reads a test notice for the amounts and the exact "approved" and "declined" words. No amount in it? The Zap uses Webhooks by Zapier "GET" with your API key to read the estimate or invoice. Your AI reads that address at docs.housecallpro.com.
   Done when: all three branches are on.
7. `AI` **Note the one Housecall Pro catch.** Housecall Pro says it can't build or fix links made with an API key. If the key is deleted, the link stops. Your AI writes the key's name in `PROGRESS.md`, never the key itself.

**Test (on your test contact):**
- Add `booked`. Pass: a new customer (or, on MAX, a lead in Job Inbox) for your test contact shows in Housecall Pro within a few minutes.
- Send an estimate to yourself. Pass: Quote Sent At and Quote Amount fill in GoHighLevel.
- Approve one option. Pass: Decision Status reads won, with the signed amount.
- Complete the job. Pass: Job Completed At fills.
- Mark a test invoice paid. Pass: Paid At and Paid Amount fill.
- Run it all twice. Pass: still one contact, never two.

---

## Part 5: Anything else
Your AI checks your software the same way we checked the four above. It reads that software's own help pages and pricing page. It looks for, in this order:

1. **A Zapier app**, or a Make app (Make is another linking website). Which events start a Zap, and which actions it allows.
2. **Its own connector** to GoHighLevel, in either app's marketplace. Use it only if it runs both ways. Check its price.
3. **A public developer interface** (an "API") an owner can switch on alone, with a key from his settings.
4. **Automatic notices** ("webhooks") it sends when something changes.
5. **Exports:** a file of quotes, jobs and payments you can download or have emailed.

For each of the five events (booked visit in; quote sent, won, finished, paid back), your AI tells you:
- Can it be done, and how?
- What plan does it need?
- Does the software company have to approve it?

Then it builds the best way it found, using the same fields, tags and tests as Parts 1 to 4. It writes what it found in `PROGRESS.md`, with the help page for each fact.

**If nothing links both ways, the floor is a weekly export.** Every Monday morning, before the Monday numbers and the Data Agent's Monday review, someone downloads one file. It lists quotes sent, jobs won, jobs finished and payments for the week that just ended. Your AI reads it and fills the same fields. The way in uses Part 6.

**No job software at all?** Your GoHighLevel account is your job software. Your team marks quote sent, won, finished and paid right there, with the same fields. Nothing else to link.

**Test:** add `booked` to your test contact, then send each of the five events through whichever way you built. Pass: each field fills, on one contact.

---

## Part 6: If it can only go one way
Some software or plans can't do both ways. Here is what still works, plainly.

**If the way in works, but not the way back:**
- Still works: booking, the lead follow-up, visit reminders, ads and the numbers screen.
- Gets weaker: quote chasing, review asks and cash counts. They wait on a person.
- What you do: whoever sends a quote marks Quote Sent At in the GoHighLevel phone app that day. Whoever closes the sale marks it won that day. Otherwise the Sales Agent keeps chasing a homeowner who already signed.
- The crew lead marks the job finished the day it's done. The Monday export (Part 5) fills paid.

**If the way back works, but not the way in:**
- Still works: quote chasing, review asks, cash counts and every number.
- What you do: the Booking Agent's alert tells your office about each booked visit. A person types it into your job software within the hour.
- Your AI adds "Enter it in your job software" to that alert, with a "Mark it done" button.

**If neither way works yet** (for example, while ServiceTitan's access is pending):
- Use both fixes above. Re-check every Monday, and switch to the full link the day it's possible.

**Test:** run your test contact through one booked visit and one won quote, using the hand steps. Pass: every field fills by the end of the day, and no quote text goes out after the win.

---

## Done when
- Your job software, its verdict and its plan are written in `MY-NUMBERS.md` and `PROGRESS.md`.
- Every test in your part passes on your test contact.
- Each Zap and workflow is still in test mode, ready to switch on with its agent.

On day 4, your inbox adds one more Zap to this link, to copy job notes into the inbox (`setup/YOUR-INBOX.md`, step 5).

Then go back to `INSTALL-GUIDE.md` (in the main kit folder), day 1.

## If you get stuck
- Tell your AI: "I'm stuck on Link Your Job Software, part [number], step [number]. Here is what I see." Paste a screenshot.
- Menus move. If a name isn't where this guide says, search for it inside that app.

Want help? Book a call. We install it all for you. Your $297 counts toward it.
Book a call: https://api.leadconnectorhq.com/widget/booking/im1xCbDHgfvJXQQzlg1q · Email: alex@stpierre.ai
