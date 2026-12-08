# Blinkit 10-minute delivery: where to add riders

## Headline
City on-time delivery is 79.01%, just under the 80% target, but Whitefield at lunch is only 42.63%.

## Audience and timeline
Regional operations director. Weekly review. Target date: end of next quarter.

## Data source and period
orders table in blinkit_sla.db, delivered orders only, 2026-10-05 to 2026-11-01 (simulated data).

## Decision required
The regional operations director decides which clusters and hours get more riders, and where to hold back new-customer promotions.

## What we found
- Overall is 79.01% against the 80% target.
- The last 7 days are 76.14%, against 80.97% in the first 7 days.
- Evening (69.17%) and Lunch (75.09%) are the weakest bands, against 80%.
- 8 of 24 cluster-hour cells are below 80%. The worst three are Whitefield - Lunch 42.63%, Andheri - Evening 48.49% and Koramangala - Evening 59.54%.
- Fruits & Vegetables is 62.4%, while the other four categories are 81.63% or higher.

## Evidence
- Overall and trend: 02_aggregation_joins.sql, 04_trend.sql, kpi_summary.csv
- Cells: 03_segments.sql, cluster_band_cells.csv
- Category: category_compliance.csv
- Statistics: blinkit_sla_stats.xlsx

## Recommendation
- Add riders in Whitefield at lunch first, then check the change.
- Add riders in Andheri and Koramangala in the evening.
- Hold back new-customer promotions in Whitefield - Lunch and Andheri - Evening until they reach 80%.
- Review Fruits & Vegetables orders, since the cause is unknown.

## Next steps
- Rider-fleet lead: confirm rider counts in the three worst cells, by 2026-12-16.
- Data team: rerun this report on the next 4 weeks, by 2026-12-23.
- Regional operations director: decide on riders and promotions, by 2026-12-18.

## Limitations
- Cause unknown for every slow cell and for Fruits & Vegetables. The data has no rider counts or order sizes.
- Each day has about 200 delivered orders, so single-day figures are noisy.
- Four weeks of simulated data only.
