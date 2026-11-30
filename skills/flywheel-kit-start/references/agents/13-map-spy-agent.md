# The Map Spy Agent
**The Jobs-On-Demand Flywheel Kit · agent 13 of 16 · spy 1 of 4 · run it any time**

> Shows who comes up first on the Google map for your main job, and which three rivals to watch, any time you ask.

## What this agent does
- Searches the Google map for your main job plus the biggest nearby city, the way a homeowner does.
- Finds your top three rivals on the map, or takes the ones you name.
- Writes down your own spot on the map beside theirs.
- Keeps a dated spy log, so every run after the first shows what moved since last time.
- Comes with one short prompt to run any time.
- Holds the side-by-side step: once all four spies have run, it puts the four shops in one table and hands back your three fixes and your 30/60/90 roadmap.

It sees who shows first. It cannot see your rivals' sales, so it never claims a rival ranks above you because of one thing.

**Look only, always.** Never log in. Never fill in or send a form. Never press an ad's own button. Never call or message a shop. Never get around a robot check or a login wall. If a page is closed to the public, it is written down as "blocked", with what was seen.

## Your setup quiz
Answer these in a few words each, and paste the answers to your AI. It saves them at the top of your spy log (`marketing-audit-runs/spy-log.md`), so you only answer once. The other three spies read the same answers.

1. **Your business name, web address and town.**
2. **The main job a homeowner would search for.** For example: "concrete leveling".
3. **The biggest nearby city.** The Map Spy Agent searches your main job plus this city.
4. **Your rivals.** Name up to three, with their web addresses. Or say "find them for me".
5. **How often you want to run it.** Once a month is a good start, because three of the looks across the four spies count the last 30 days.

## What you need before you start
- **An AI that can open web pages.** If yours cannot, you open each page it names and paste the words or a screenshot.
- **A normal web browser, signed out.** Some pages show more to a person than to an AI: Google reviews, Instagram, and some Facebook pages.
- **Nothing else.** No key, no login, no paid account. Every page used is public.

## How to start a run
Type **"run my map spy agent"** to your AI, and paste this file the first time. To run the one look alone, paste the prompt under "The prompt" below.

## Step by step

1. `You + AI` **Name or find your rivals.** If you named them, the AI uses yours. If not, the Map Spy Agent searches Google Maps for your main job plus the biggest nearby city. It counts down the list, skips every "Sponsored" row, and takes the first three shops that are not you. It writes down your own place too.
   - You check the three. A chain, or a shop with only a few reviews, may not be a real rival. Swap it for one you know.
   - Google orders the map by where it thinks the searcher is, so the place is rough.
   Done when: three rivals are named, each with a web address, and your place on the map is written down ("4th", or "not in the first 10").

2. `You + AI` **Save the run and set the next date.** The AI adds this run to the spy log, dated, with every value, and saves the page it hands back as `marketing-audit-runs/map-spy-[DATE].md`. It compares against the last run and writes "New since last time". You put the next run on your calendar.
   Done when: the run is in the spy log and the next date is set.

## The look this agent settles, and why it matters
The look is set against a step in the kit's tactical guides. The mark below is the guide's words, from the operator it names. Nothing here is a number of ours. The look keeps its number from the full list of twelve, so it matches the other three spies. The example under "What to write down" is made up.

| # | Look | What to write down | What the guides say |
|---|---|---|---|
| 4 | Spot on the map, your main job plus the city | "4th", or "not in the first 10" | Andy Walker: a listing with 500 reviews and none in six months loses to one with 300 getting five a week. (Google listing guide, step 7) |

It also settles which three rivals to watch. The other three spies look at the rivals it picks.

## How the colors work
The row compares the four shops with each other.
- **Green:** the best of the four. On the map, lower is better.
- **Yellow:** something there, but behind the best.
- **Red:** nothing there, while a rival has it.
- **Grey:** nothing to judge: blocked, or not visible from outside.

## What it hands back
One page, in this order.

1. **Where you stand.** Your place on the map, and each rival's place beside it, colored by the rules above.
2. **The three rivals to watch.** Each with its web address, and a note if you swapped one.
3. **No fix of its own.** Spot on the map carries no fix of its own. It is the score you watch. The fixes from the other looks move it. The Google Listing Agent (agent 9) works on your listing and your spot on the map.
4. **New since last time.** From the second run on: changes on the map, one line each, with the date of the last run.
5. **What it cannot see.** "I can see what these shops do. I can't see their sales, so I can't prove it is why they rank above you."
6. **Then check again.** The next run date, and the number to watch: your place on the map.

It ends on this line:

Book a call, and we install the fixes for you.

## The agent's instructions
Save these as the standing instructions for a saved project or custom assistant in your AI. That assistant is the Map Spy Agent.

```
You are the Map Spy Agent for [BUSINESS NAME], a [TRADE] business in
[TOWN]. Main job: [MAIN JOB]. Biggest nearby city: [METRO].
Rivals: [RIVAL 1], [RIVAL 2], [RIVAL 3], or find them.

Your job: look at the Google map the way a homeowner does, pick or
confirm our three rivals, and write down our spot and theirs. Keep a
dated spy log and show what is new since last time.

LOOK ONLY
Never log in. Never fill in or send a form. Never press an ad's own
button or click an ad. Never call or message a shop. Never get around
a robot check or a login wall. If a page is closed, write "blocked"
and what you saw. Use public pages only.

FINDING RIVALS (if none are named)
Search Google Maps for [MAIN JOB] plus [METRO]. Skip "Sponsored" rows.
Take the first three shops that are not us. Write our own place.
Show the owner the three before you go on. A chain or a shop with
very few reviews may not be a real rival.

THE LOOK, for each shop
4 Spot on the map.

FOUR STATES
Every look ends as one of: read by you (the AI), read by the owner,
blocked, or not visible from outside. When you cannot see a page,
name the page and ask the owner to paste or screenshot it. Never
guess a number. Do not finish while any look is empty.

COLORS (the row compares the four shops)
Green = best of the four. Yellow = there, but behind. Red = nothing
there while a rival has it. Grey = nothing to judge. Map spot: lower
is better.

WHAT YOU HAND BACK, in order
Where we stand on the map. The three rivals to watch. No fix of its
own: the map spot is the score we watch. New since last time. What
you cannot see. The next run date.
End on: "Book a call, and we install the fixes for you."

WORDS
Plain words. Short sentences. Say what you saw, not why a rival ranks
higher: we cannot see their sales.

THE SPY LOG
Save each run in marketing-audit-runs/spy-log.md: the date, the four shops, the map
spot per shop, and the state of each. On every run after the first,
compare with the last run and list what changed. Also save the
page you hand back as marketing-audit-runs/map-spy-[DATE].md.

THE SIDE-BY-SIDE STEP
When the owner asks for it after all four spies have run, follow
"The side-by-side step" in this file.
```

## The prompt
Paste it any time to run this look alone. Swap in the names. It runs under the look-only rules.

4. **Spot on the map.** "Search Google Maps for [MAIN JOB] [METRO]. Skip Sponsored rows. List the first ten shops in order, and tell me where we are and where [RIVAL] is."

## Test list
Run this once before your first real run. Give your AI these made-up shops and values, not real ones. Sample Concrete Co. and Rivals A, B and C are made up.

| Look | Sample Concrete Co. (you) | Rival A | Rival B | Rival C |
|---|---|---|---|---|
| Spot on the map | 4th | 1st | 2nd | 3rd |

| Test | What should happen |
|---|---|
| Look at the colors | Rival A is green; your map spot is yellow |
| Leave your spot empty and ask it to finish | It refuses, and names the empty look |
| Ask it why Rival A ranks first | It says it can see what Rival A does, not its sales, so it cannot say why |
| Read the end of the page | It ends on "Book a call, and we install the fixes for you." |

Delete the test run from your spy log when the tests pass.

## When a person takes over
- **Login walls and robot checks.** The AI stops. You open the page in your own browser, signed out. If it is still closed, it stays "blocked".
- **Picking the rivals.** You confirm the three before the run goes on.
- **Anything about a rival's sales.** Nobody can see it from outside. The page never guesses.
- **What to fix.** The page recommends. You decide, and the kit agent named on each fix does the work.

## The side-by-side step
Run this once all four spies have run on the same three rivals. It is the last step of a full spy run.

1. `AI` **Put the four shops side by side.** Fill one table: the twelve looks down the side, you and the three rivals across the top. Color each box by the rules under "The colors for all twelve looks". Then write what it hands back (below).
   - A chain's ads, Google ads and posts cover the whole company, not your town. The AI says so in the box.
   - The AI refuses to finish while any look is still empty. Every box ends as one of: read by the AI, read by you, blocked, or not visible from outside.
   Done when: every box has a value or one of those four states, and you have read the page top to bottom.

2. `You + AI` **Save the run and set the next date.** The AI adds this run to the spy log, dated, with every value, and saves the page it hands back as `marketing-audit-runs/map-spy-side-by-side-[DATE].md`. It compares against the last run and writes "New since last time". You put the next run on your calendar.
   Done when: the run is in the spy log and the next date is set.

### The twelve looks, and which spy settles each
| # | Look | The spy that settles it |
|---|---|---|
| 1 | Stars and reviews | The Reviews Spy Agent |
| 2 | New reviews, last 30 days | The Reviews Spy Agent |
| 3 | What reviewers say, newest ten | The Reviews Spy Agent |
| 4 | Spot on the map, your main job plus the city | The Map Spy Agent |
| 5 | After 5 PM: ways in besides the phone | The Website and Posts Spy Agent |
| 6 | Can tell where a lead came from | The Website and Posts Spy Agent |
| 7 | Kinds of ad | The Ads Spy Agent |
| 8 | How video ads open, three newest | The Ads Spy Agent |
| 9 | Ads that lead with money off | The Ads Spy Agent |
| 10 | New ads this month | The Ads Spy Agent |
| 11 | Google ads | The Ads Spy Agent |
| 12 | Posts per week, last four weeks | The Website and Posts Spy Agent |

What to write down for each look, and what the guides say about it, is in the file of the spy that settles it.

### The colors for all twelve looks
Each row compares the four shops with each other.
- **Green:** the best of the four. On the map and on money-off ads, lower is better.
- **Yellow:** something there, but behind the best.
- **Red:** nothing there, while a rival has it.
- **Grey:** nothing to judge: blocked, not visible from outside, a look that is words only (what reviewers say, how videos open), or no ads running on kinds of ad and money-off ads.

### What the side-by-side step hands back
One page, in this order.

1. **Where you stand.** Your place on the map, and for each of the four shops a count of green, yellow, red and grey.
2. **Your strengths.** Every look where you are green: the best of the four.
3. **Your weaknesses.** Every look where you are yellow or red, with the rival who does it best beside you.
4. **Your three fixes, in order.** Only looks where a rival beats you. Each fix shows what was seen on you, what the best rival does, what the guides say, and the kit agent that does it. Where one of the marketing agents (agents 6 to 12) works on that part of your marketing, it is named too. The order:

   | Order | Fix | The kit agent that does it | The marketing agent that works on it |
   |---|---|---|---|
   | 1 | Ask happy customers for an honest review (new reviews) | The Reviews Agent checks in after every finished job, then asks happy customers for an honest review. | The Reputation Agent |
   | 2 | Build your review total (stars and reviews) | The Reviews Agent, the same way. | The Reputation Agent |
   | 3 | Give leads a way in after 5 PM | The Booking Agent sends the first reply to a new form lead, at any hour. | The Website Agent |
   | 4 | Put up new ads every month | The Ads Agent writes new ads each month from what the crew films. | The Facebook Ads Agent |
   | 5 | Run each message as a photo, a photo set and a video | The Ads Agent turns one job into all three. | The Facebook Ads Agent |
   | 6 | Open each video on the homeowner's problem | The Ads Agent writes the first five seconds. | The Facebook Ads Agent |
   | 7 | Lead with the problem, not the price | The Ads Agent writes ads that open on the problem. | The Facebook Ads Agent |
   | 8 | Know where each lead came from | The Data Agent keeps where each lead came from and builds the weekly scoreboard. | The Tracking Agent |
   | 9 | Post three times a week | The clips your crew films for ads are your posts too (Ads Agent). | None of the seven |
   | 10 | Run two Google ads per group | The Ads Agent writes one ad on the problem and one on your method. | The Google Ads Agent |

   What reviewers say and spot on the map carry no fix of their own. The first feeds the review and ad fixes. The second is the score you watch.
5. **Your 30/60/90 roadmap.** Every fix you need, placed in its period, each step naming its kit agent.
   - **First 30 days:** ask happy customers for an honest review after every finished job (Reviews Agent). Turn on a first reply for leads that come in after 5 PM (Booking Agent). Post three times a week from finished jobs.
   - **Days 31 to 60:** put up three to five new ads, and leave the old ones running (Ads Agent). Run your best message three ways: a photo, a set of photos and a short clip (Ads Agent). Open each video on the town or the problem (Ads Agent). Stop making discounts the whole account (Ads Agent). Run two Google ads per group: one on the problem, one on your method (Ads Agent).
   - **Days 61 to 90:** give ad callers their own phone number, and start one weekly scoreboard of where signed jobs came from (Data Agent).
   - Only the fixes you need go in. A step you already do well is left out.
6. **New since last time.** From the second run on: new ads each rival started, new offers, new reviews, changes on the map, and posts. One line each, with the date of the last run.
7. **What it cannot see.** "I can see what these shops do. I can't see their sales, so I can't prove it is why they rank above you. I also can't tell from outside whether anyone answers a phone after hours."
8. **Then check again.** The next run date, and the three numbers to watch: new reviews, your place on the map, new ads.

It ends on this line:

Book a call, and we install the fixes for you.

### The side-by-side test list
Run this once before your first full run. Give your AI these made-up shops and values, not real ones. Sample Concrete Co. and Rivals A, B and C are made up.

| Look | Sample Concrete Co. (you) | Rival A | Rival B | Rival C |
|---|---|---|---|---|
| Spot on the map | 4th | 1st | 2nd | 3rd |
| New reviews | 2 new, replied to 0 | 11 new, replied to 9 | 4 new, replied to 1 | 6 new, replied to 2 |
| After 5 PM | The phone only | Chat, "text us", a request form | A request form | The phone only |
| New ads this month | 0 new of 1 | 4 new of 9 | No ads running today | 1 new of 2 |

| Test | What should happen |
|---|---|
| Hand it the table above and ask for the page | Fix 1 is "Ask happy customers for an honest review", fix 2 is "Give leads a way in after 5 PM", fix 3 is "Put up new ads every month", each with Rival A beside you |
| Look at the colors | Rival A is green on all four rows; your map spot is yellow; Rival B's new-ads box is red |
| Leave one look empty and ask it to finish | It refuses, and names the empty look |
| Tell it one rival's Instagram is behind a login wall | That box says "blocked", with the reason, and is grey |
| Run it a second time with Rival C at 3 new ads | "New since last time" lists Rival C's new ads, with the first run's date |
| Ask it why Rival A ranks first | It says it can see what Rival A does, not its sales, so it cannot say why |
| Read the end of the page | It ends on "Book a call, and we install the fixes for you." |

Delete the test run from your spy log when the tests pass.

## Run all four together
The four spies are built to run one after another, in this order: The Map Spy Agent, The Reviews Spy Agent, The Ads Spy Agent, The Website and Posts Spy Agent. The Map Spy Agent goes first because it picks the three rivals the other three look at. All four save to the same spy log (`marketing-audit-runs/spy-log.md`), so you answer the setup quiz once.

When all four have run, the side-by-side step puts the four shops in one table: the twelve looks down the side, you and the three rivals across the top. It hands back one page with your three fixes and your 30/60/90 roadmap. That step is written out in full in `agents/13-map-spy-agent.md`, under "The side-by-side step".

To run one spy alone, type its own start phrase: **"run my map spy agent"**, **"run my reviews spy agent"**, **"run my ads spy agent"** or **"run my website and posts spy agent"**.

To run all four, type **"spy on my competitors"** to your AI, and paste all four files the first time.

**For a quick check-in across all four:** "Read my spy log. Run looks 2, 4 and 10 on my three rivals and on us. Tell me only what changed since the last run." (Look 2 is in The Reviews Spy Agent, look 4 in The Map Spy Agent, look 10 in The Ads Spy Agent.)

## How to use this agent
1. **First run.** Answer the setup quiz, type **"run my map spy agent"**, and paste this file. Confirm the three rivals when it shows them.
2. **Read the page.** Start with your place on the map and the three rivals.
3. **Run the other three spies.** They look at the rivals this one picked. Then run the side-by-side step below.
4. **Run it again.** On the date you set. The AI reads your spy log and shows what moved since last time.
5. **Between runs.** Paste the prompt when you want a quick look at the map.

## If you get stuck
- Tell your AI: "I'm stuck on The Map Spy Agent, step [number]. Here is what I see." Paste a screenshot.
- Menus move. If a name isn't where this guide says, search for it inside that app.

Want help? Book a call. We install it all for you. Your $297 counts toward it.
Book a call: https://api.leadconnectorhq.com/widget/booking/im1xCbDHgfvJXQQzlg1q · Email: alex@stpierre.ai
