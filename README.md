# Consumer Complaints Executive Analytics

End-to-end analytics project built with **Excel, SQL Server (SSMS), Power BI, and DAX** to analyze complaint volume, routing delays (`Days_To_Forward`), and SLA compliance (`Timely Rate %`).

## Key Highlights
- **Data Cleaning (Excel):** Standardized blank `Sub-issue` fields and engineered the `Days_To_Forward` metric to quantify routing delays.
- **Business Analysis (SQL Server):** Queried `Portfolio_Complaints` in SSMS to isolate volume hotspots, channel bottlenecks, and aging queues.
- **Executive Dashboard (Power BI & DAX):** Built interactive SLA views tracking `Timely Rate %` to guide escalation priorities and staffing.

## Files Included
- `Consumer_Complaints.xlsx` – Dataset / Excel analysis workbook
- `portfolio_complaints_queries.sql` – SQL Server business queries
- `Consumer_Complaints_Executive_Dashboard.pbix` – Power BI report
- `Consumer_Complaints_Viva_Presentation.pptx` – Executive walkthrough deck
