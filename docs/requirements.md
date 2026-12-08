## Stakeholder grid
| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional operations director | Cares a lot | Can approve | Manage Closely | Send her a short update every day and ask her before big decisions 
| Delivery riders | Cares a lot | Cannot approve | Keep Informed | Share the results and ask for their feedback |
| Store managers | Cares a lot | Can change store work | Manage Closely | Meet them weekly and agree on fixes |
| Customers | Cares a lot | Cannot approve | Keep Informed | Send a weekly delivery summary |
| Analytics team | Cares a lot | Can change how numbers are counted | Manage Closely | Agree the official number with them, they own it |
| Finance team | Cares less | Can approve rider budget | Keep Satisfied | Share cost of any extra riders before asking |
## Better questions

1. Original: Do you want a bar chart or a line chart?
Better: What do you need to see to decide where to add riders?
Why the original was poor: it asks about a chart type before we know what she needs.

2. Original: Should it be real-time?
Better: How often can you act on this, and what happens if it is a few days old?
Why the original was poor: it is a yes/no question and it assumes real-time is the answer.

3. Original: Do you need every late order listed?
Better: Which decisions need the late orders, and how many can you review at once?
Why the original was poor: it is a yes/no question and it assumes a full list is the answer.


## Playback

The director asked for a real-time dashboard that lists every late order across all stores. What she actually needs is to know which dark-store cluster, at which hours, is missing the 10-minute promise, so she can decide where to add riders or hold back promotions. I will build a weekly view of compliance by cluster and hour band, because weekly is enough for her review and a city-wide average hides where the problem is.


## KPI

On-time % = delivered orders that took 10 minutes or less, divided by all delivered orders, times 100. Goal: at least 80% in every cluster and hour band.

## Ask > Need > Build

| Ask (what she said) | Need (what she must decide) | Build (what I will deliver) |
|---|---|---|
| A real-time dashboard | Decide each week which cluster needs more riders and when | A weekly view of compliance by cluster and hour band |
| Every late order listed | See where late orders pile up, not each single order | Cluster and hour-band cells ranked worst first |
| One average for the whole city | Decide by cluster, not by city average | Cluster and category compliance tables |

## Need statement

The regional operations director needs to decide where to add riders every week so that every cluster and hour band reaches at least 80% on time.

## Official number owners

Official number owners: the Analytics team owns the official delivery-time number, and the regional operations director owns the weekly compliance figure. My KPI must match both.

## Decision log

| Date | Decision | Roles agreed | Why it matters |
|---|---|---|---|
| 2026-12-08 | On time means delivery_minutes <= 10, so exactly 10 minutes counts as on time | Regional operations director, Analytics team | A < 10 rule gives a very different number (57.75 vs 79.01), so the rule must be fixed first |
| 2026-12-08 | Compliance is measured over delivered orders only, cancelled orders excluded | Regional operations director, Analytics team | Cancelled orders have no delivery time, so counting them would be wrong |

## Out of scope

- Real-time refresh: the director can only act weekly, so a live feed adds cost with no decision value.
- Listing every late order: she needs to know which cluster and hours to fix, not individual orders.

## Starting point

Starting point: 79.01% of delivered orders arrived within 10 minutes. Target is 80%.

## Boundary note

Under the rule delivery_minutes <= 10 the overall compliance is 79.01%. Under < 10 it would be 57.75%, a gap of 21.26 points. One minute changes the answer by that much, so the rule must be written down and agreed.
