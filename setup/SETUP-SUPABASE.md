# Your Records Setup Guide
**The Jobs-On-Demand Flywheel Kit · piece 11 of 14 · day 1**

> Your records are your own database: one place that holds every lead, visit, quote, signed job, payment and ad dollar, in tables like linked spreadsheets. Every agent reads them and the Data Agent keeps them. Your numbers screen, your weekly scoreboard and your alerts all come from them. They are a core part of the kit, set up on day 1.

Your records live in **Supabase**, a website that hosts a database for you. This guide sets up your Supabase project. It takes about 15 minutes. Two more parts of this guide come right after it:
- **`setup/LINK-YOUR-JOB-SOFTWARE.md`**: links your job software (Jobber, ServiceTitan, DripJobs or other) to your records, both ways. Required on day 1, about 1 hour.
- **`setup/YOUR-INBOX.md`**: your inbox page, where every message from every place lands in one list.

Your AI fills your records on day 2, with The Data Agent.

## What you need before you start
- An email address you check. A Google login works too.
- A password manager. Supabase gives you a database password and two keys, and they live there, nowhere else.
- Nothing to pay. The free plan is enough for one business to start.

## What the free plan gives you
- One database of up to 500 MB, plenty for years of leads and jobs for one business.
- **No automatic backups.** Your AI sets up a weekly export on day 2 (The Data Agent, step 13).
- **Free projects can pause after about a week with no activity.** If yours ever shows as paused, sign in and press **Restore**. Nothing is lost.
- Paid plans start at about $25 a month if you ever outgrow it. Prices change, so check supabase.com/pricing.

## Step by step

1. `You` **Sign up.** Go to supabase.com and click **Start your project**. Sign up with your email or your Google login.
   Done when: you can see your Supabase dashboard.

2. `You` **Create one project.** Click **New project**. Name it after your business, for example "Smith Roofing records". Pick the region closest to you.
   Done when: the project page opens.

3. `You` **Set the database password and save it.** Supabase asks for a database password. Click **Generate a password**, then save it straight into your password manager as "Supabase database password". Don't email it or paste it in a document.
   Done when: the password is in your password manager.

4. `You` **Wait for the project to finish setting up.** It takes a minute or two.
   Done when: the project shows as active, not "setting up".

5. `You` **Find your project address and your two keys.** In the project, open **Project Settings**, then **API Keys** (older projects show it under **API**). You'll see:
   - **Project URL:** your project's web address.
   - **Publishable key** (older projects call it the anon key): the read-only key. Your numbers screen uses it.
   - **Secret key** (older projects call it the service_role key): full control of your records. Treat it like the keys to your office.
   Save all three in your password manager.
   Done when: the project URL and both keys are in your password manager.

6. `You` **Hand the secret key to your AI only when it asks.** Give it straight to your AI (ChatGPT or Claude). It saves the key in its own settings, never in the kit's files, and never in your numbers screen.
   Done when: nothing yet. You'll hand it over when your AI asks, on day 1 or day 2.

7. `You` **Write your time zone on Your Business Numbers Sheet** (`MY-NUMBERS.md`, [TIME ZONE]). Your records count each week Monday to Sunday in your own time.
   Done when: [TIME ZONE] is filled in.

## Things that trip up beginners
- **Two projects by mistake.** If you clicked New project twice, delete the empty one so your AI connects to the right one.
- **The secret key ends up somewhere public.** If it was ever pasted in an email, a chat or a shared document, go back to **API Keys**, make a new secret key, and turn the old one off.
- **The project paused.** Sign in and press **Restore**. Then ask your AI to check that the Data Agent's 15-minute copy is running again.
- **Menus moved.** Supabase changes its menus. If a name here isn't where this guide says, use the search inside Supabase or ask your AI.

Done when: steps 1 to 7 are done. Next, link your job software: `setup/LINK-YOUR-JOB-SOFTWARE.md`. Then go back to `INSTALL-GUIDE.md` (in the main kit folder), day 1.

## If you get stuck
- Tell your AI: "I'm stuck on Your Records Setup Guide, step [number]. Here is what I see." Paste a screenshot.

Want help? Book a call. We install it all for you. Your $297 counts toward it.
Book a call: https://api.leadconnectorhq.com/widget/booking/im1xCbDHgfvJXQQzlg1q · Email: alex@stpierre.ai
