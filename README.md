# SpiceJet Operations Analysis (2022-2026)

An analysis of SpiceJet's operational performance from January 2022 to October 2026 using monthly DGCA traffic data. The goal was to check whether the airline's declining passenger numbers were caused by weak customer demand or fleet/capacity cuts.

![SpiceJet Dashboard](spicejet_dashboard.png)

## Tools Used
- **MySQL:** Data aggregation, service-type breakdown, seasonality, and YoY passenger growth using CTEs and window functions (`LAG`).
- **Microsoft Excel:** Data cleaning, Pivot Tables, PivotCharts, and an interactive Year Slicer dashboard.

## Files in This Repository
- `SpiceJet_Operations_2022_2026.xlsx` — Cleaned dataset, 4 Pivot Tables, and the interactive Dashboard.
- `spicejet_analysis.sql` — 5 SQL queries covering yearly trends, service segments, seasonality, YoY drop, and cargo volume.
- `spicejet_dashboard.png` — Snapshot of the final Excel dashboard.

## Key Findings

1. **Capacity fell sharply, not demand:** Scheduled domestic departures dropped 58.6% between 2022 (89,350) and 2025 (37,009), and domestic passengers fell 56.2% (10.67M to 4.67M). Despite this, the average domestic load factor stayed between 83.7% and 92.0% across the entire period (87.5% overall), showing flights were still flying mostly full whenever aircraft were available.
2. **Heavy reliance on domestic routes:** Scheduled Domestic accounted for 81.7% of total passengers (33.09M out of 40.48M), followed by Scheduled International at 6.83M. Non-scheduled segments contributed less than 1.5% of total passenger traffic.
3. **Clear monsoon dip:** Average monthly domestic traffic peaked in March (714K) and December (710K) and dropped consistently during the monsoon months, hitting a low in September (375K).
4. **Cargo shrank faster than passenger flights:** Total cargo across all services dropped 75.6% from 112,197 tonnes in 2022 to 27,421 tonnes in 2025 (and 21,780 tonnes in 2026 YTD).

## Data Source
Monthly airline traffic statistics published by the Directorate General of Civil Aviation (DGCA), India (Jan 2022 - Oct 2026).
