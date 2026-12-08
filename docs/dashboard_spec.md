# Dashboard Specification

Data sources are the CSV exports in the repo root. Values below are read from those files.

## W1 Daily Trend

- Purpose: Show the director whether the on-time share is slipping day by day, and how the last week compares with the rest.
- Data source: daily_compliance.csv
- Columns shelf: order_date (continuous, exact date)
- Rows shelf: compliance_pct (SUM, one row per day so SUM equals the value)
- Mark type: Line. Colour: one dark blue for the line. Labels: shown only on the first day, the last day and the lowest day.
- Filter: none (all 28 days, 2026-10-05 to 2026-11-01). Sort: order_date ascending.
- Annotation 1 (point, on 2026-10-31): Lowest day: 72.86% on time, 2026-10-31.
- Annotation 2 (area, covering 2026-10-26 to 2026-11-01): Last 7 days: 76.14% on time, below the 80% target.
- Values displayed: first day 2026-10-05 = 76.5, last day 2026-11-01 = 73.91, lowest day 2026-10-31 = 72.86.
- Note: each day has about 200 delivered orders, so single-day values are noisy. Read the trend across the week.

## W2 Cluster-Band Cells

- Purpose: Show which cluster and hour band cells miss the 30-minute promise the most, so the director can see where to add riders.
- Data source: cluster_band_cells.csv
- Columns shelf: SUM(compliance_pct)
- Rows shelf: cell_label (24 bars, horizontal)
- Sort: cell_label ascending by SUM(compliance_pct), so the worst cell is at the top.
- Marks: Bar. Colour is a calculated field Bottleneck = rank_overall <= 3. True is orange-red, False is grey. Labels: show mark labels (the value on every bar).
- Filter: city quick filter (applies to this worksheet only, see Dashboard Assembly).
- Annotation: none.
- Values highlighted (the three bottleneck cells): Whitefield - Lunch 42.63, Andheri - Evening 48.49, Koramangala - Evening 59.54.

## W3 Worst N

- Purpose: Let the director choose how many of the weakest cells to look at, so the list stays short enough to act on.
- Data source: cluster_band_cells.csv (same source as W2)
- Parameter: Worst N, data type integer, current value 3, allowed range 3 to 7 (step 1).
- Columns shelf: SUM(compliance_pct)
- Rows shelf: cell_label
- Filter: Top and Bottom filter on cell_label, Bottom, N taken from the parameter Worst N, by SUM(compliance_pct). This worksheet is NOT on the city filter, because a lowest-N view filtered by city would show fewer than N bars.
- Sort: ascending by SUM(compliance_pct).
- Marks: Bar. Colour: same orange-red as the W2 bottleneck bars. Labels: show mark labels.
- Annotation: none.
- Bars shown at N = 3: Whitefield - Lunch 42.63, Andheri - Evening 48.49, Koramangala - Evening 59.54.
- Bars shown at N = 5: Whitefield - Lunch 42.63, Andheri - Evening 48.49, Koramangala - Evening 59.54, Powai - Evening 74.26, Powai - Lunch 77.87.

## W4 Category

- Purpose: Show the director which product category has the lowest on-time share, so it stands out from the other four.
- Data source: category_compliance.csv
- Columns shelf: SUM(compliance_pct)
- Rows shelf: category (5 bars, horizontal)
- Sort: ascending by SUM(compliance_pct).
- Marks: Bar. Colour is a calculated field Highlight = category = 'Fruits & Vegetables'. True is orange-red, False is grey. Labels: show mark labels.
- Filter: none. This worksheet is not on the city filter (the file has no city field).
- Annotation: none.
- Values displayed: Fruits & Vegetables 62.4, Household 81.63, Snacks & Beverages 83.56, Personal Care 84.57, Dairy & Bread 84.74.

## W5 Big Numbers

- Purpose: Give the director the headline on-time numbers at a glance: overall, the first week and the last week.
- Data source: kpi_summary.csv (one row)
- Three separate worksheets or one text view per number, each Marks type Text, font enlarged (for example 36 pt), no axes, no headers.
- Number 1: overall_compliance_pct, SUM, shown as 79.01 percent.
- Number 2: first_7_days_pct, SUM, shown as 80.97 percent (2026-10-05 to 2026-10-11).
- Number 3: last_7_days_pct, SUM, shown as 76.14 percent (2026-10-26 to 2026-11-01).
- Filter: none. Not on the city filter.
- Annotation: none.
- Values displayed: overall 79.01, first 7 days 80.97, last 7 days 76.14.

## Dashboard Assembly

- Purpose: Bring the five views together on one page so the director can see the headline, where the problem is and how it is changing.
- Size: Fixed size, 1200 x 768 pixels.
- Title text box: Blinkit 10-Minute Delivery Compliance, 5 Oct to 1 Nov 2026.
- Layout order, top to bottom and left to right: title, W5 Big Numbers across the top, W1 Daily Trend, then W2 Cluster-Band Cells beside W3 Worst N, then W4 Category at the bottom.
- City filter: a quick filter on city, shown on the dashboard, applied to W2 only (Apply to Worksheets, Selected Worksheets, W2 only).
- Worksheets the city filter cannot reach: W1, W3, W4, W5. W1, W4 and W5 read files with no city field. W3 is left out on purpose, because a lowest-N view filtered by city would show fewer than N bars instead of that city's own lowest N.
- Click-to-filter setting: Dashboard menu, Actions, Add Action, Filter. Source sheet W2, target sheet W3, run on Select, clearing the selection shows all values.
- After a click on the Whitefield - Lunch bar in W2: W3 shows that one cell only, Whitefield - Lunch at 42.63.

## Story (5 points)

1. Caption: Overall, 79.01% of deliveries beat 10 minutes, just under the 80% target. Shows: W5 Big Numbers. Annotation: none.
2. Caption: The last 7 days fell to 76.14% from 80.97% in the first 7 days. Shows: W1 Daily Trend. Annotation: the area annotation over the last 7 days.
3. Caption: 8 of the 24 cluster and hour cells are below 80%, and 3 are below 60%. Shows: W2 Cluster-Band Cells. Annotation: none.
4. Caption: The three worst cells are Whitefield - Lunch 42.63%, Andheri - Evening 48.49% and Koramangala - Evening 59.54%. Shows: W3 Worst N at N = 3. Annotation: none.
5. Caption: Fruits & Vegetables is at 62.4%, while the other four categories are at 81.63% or higher. Shows: W4 Category. Annotation: none.

