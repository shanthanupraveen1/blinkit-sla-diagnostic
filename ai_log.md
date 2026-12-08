# AI Log

## (i) Prompt, structured as Task, Context, Constraints, Format

First prompt, exactly as sent to ChatGPT:

Task: Write a one-page decision report for a regional operations director from the verified numbers below. Writing only. Do not recompute or change any number.
Context: Blinkit promises delivery within 10 minutes. The target is 80% of delivered orders on time in every cluster and hour band. The director decides which clusters and hours get more riders and where to hold back new-customer promotions. Data: 4 weeks, 2026-10-05 to 2026-11-01, simulated, delivered orders only, about 200 delivered orders per day.
Verified numbers: Overall on time 79.01. First 7 days 80.97. Last 7 days 76.14. Bands: Evening 69.17, Lunch 75.09, Afternoon 88.74, Morning 89.92. Cells below 80: 8 of 24. Worst cells: Whitefield - Lunch 42.63, Andheri - Evening 48.49, Koramangala - Evening 59.54. Category: Fruits & Vegetables 62.4, others 81.63 to 84.74.
Constraints: Maximum 350 words. Plain words, no hype. Name the benchmark for every comparison. Where the data cannot show a cause, write cause unknown. Do not invent causes. Mention that single-day figures are noisy. Give at least three recommendations, each starting with a verb and tied to one cell, cluster or category.
Format: Markdown with these headings: Headline, Audience and timeline, Data source and period, Decision required, What we found (max 5 bullets), Evidence, Recommendation, Next steps (owner role and due date), Limitations.

Added constraints, exactly as sent in the second prompt:

Constraints added after the first draft:
- Recommend actions only for cells and categories named in the verified numbers. Do not refer to groups of cells you cannot name.
- The 80% target applies to clusters and hour bands only. Do not state a target for categories.
- The Evidence section lists file paths only: 02_aggregation_joins.sql, 03_segments.sql, 04_trend.sql, cluster_band_cells.csv, daily_compliance.csv, category_compliance.csv, kpi_summary.csv, blinkit_sla_stats.xlsx. Do not put findings there.
- Use only these owner roles: regional operations director, rider-fleet lead, data team. Write due dates as to be agreed. Do not mention cancelled orders.


## (ii) Problems in the first draft and the prompt changes
1. Invented target. The draft said Fruits & Vegetables missed an 80% category target. My prompt only gave an 80% target for clusters and hour bands. Fix: added a constraint that the 80% target applies to clusters and hour bands only, with no category target.
2. Vague recommendation. The draft said to hold promotions in 'the eight below-target cells', but only three cells were named in my numbers, so nobody could act on it. Fix: added a constraint to recommend actions only for named cells and categories.
3. Wrong content in Evidence. The Evidence section held findings, not sources. Fix: told it to list file paths only and gave the file names.
4. Invented details. The draft made up owner roles and due dates and mentioned cancelled orders, which were not in my numbers. Fix: limited owners to three named roles, set due dates to 'to be agreed', and told it not to mention cancelled orders.
Result: the second draft, from a new chat, had none of these four problems.

## (iii) Validation note
- Title: Blinkit Delivery SLA Diagnostic, validation note.
- Sources: blinkit_sla.db built by generate_data.py (simulated, 2026-10-05 to 2026-11-01); the CSV exports in the repo root; blinkit_sla_stats.xlsx; the project brief checkpoints.
- AI usage: ChatGPT (free) drafted the report text from a table of verified numbers, writing only, no recomputation. An AI assistant also coached me step by step through the SQL, spreadsheet formulas, dashboard spec and report wording. I ran every query and formula myself and compared the results with the brief checkpoints.
- Manual checks performed: table counts 13 stores, 17 hour bands and 6000 orders, and 5616 Delivered and 384 Cancelled (verify.sql); overall 79.01 and 57.75 under the strict rule; city, cluster, band, cell and trend results against the brief; CSV line counts; Matches Part B? reads Yes for all three focus cells; report is 314 words by wc -w, under 350; report numbers compared with the CSV files.
- Changes made: after comparing the AI drafts I changed the prompt as listed in (ii). Changes to docs/one_page_report.md after the AI draft: none.
- Analysis limits: simulated data for four weeks, delivered orders only; about 200 orders a day, so single-day values are noisy; no rider counts or order sizes in the data, so every cause is unknown.
