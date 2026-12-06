# Data dictionary and provenance

Three historical CSV files from Codebasics Resume Project Challenge 12, based on Vahan registration data. The public input-data mirror used for these files is https://github.com/Yogananda-GopiKrishna/EV-Market-Research-Analysis/tree/main/Input%20Data. Original challenge: https://codebasics.io/challenges/resume-project-challenge. Retain source attribution; specific redistribution licensing was not established. No proprietary dashboard or author-created analysis was copied.

| File | Data rows |
|---|---:|
| electric_vehicle_sales_by_state.csv | 2,445 |
| electric_vehicle_sales_by_makers.csv | 816 |
| dim_date.csv | 36 |

Period: April 2021–March 2024. CSV date format: DD-MMM-YY. Fiscal year ends March.

For PostgreSQL, map CSV date to month_date (date).
- ev_state: month_date, state, vehicle_category, electric_vehicles_sold, total_vehicles_sold.
- ev_maker: month_date, maker, vehicle_category, electric_vehicles_sold.
- dim_date: date, fiscal_year, quarter.

Validate unique keys, nulls, nonnegative counts, full-year coverage and EV sales not exceeding total sales before loading. Do not directly join state and maker fact tables. Missing periods are not zero sales. Annual summaries aggregate available records, without imputing missing data. The data contains no actual selling prices or revenues.
