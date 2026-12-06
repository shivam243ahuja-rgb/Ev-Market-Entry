# Indian EV Market Entry & Expansion Strategy

## Business objective
Evaluate the Indian electric vehicle market for a hypothetical international manufacturer and identify priority markets for expansion.

## Market overview
Historical sales data covers FY2022–FY2024 (April 2021–March 2024), for two-wheelers and four-wheelers.

| Metric | FY2022 | FY2023 | FY2024 |
|---|---:|---:|---:|
| EV sales | 271,150 | 775,368 | 1,019,593 |
| Total vehicle sales | 16,421,824 | 19,621,179 | 21,177,249 |
| EV penetration | 1.65% | 3.95% | 4.81% |

Total EV sales across the three fiscal years: 2,066,111 units. FY2024 four-wheeler EV sales: 86,901 units.

## Strategic direction
Screen Maharashtra, Karnataka, Kerala, Delhi and Gujarat for four-wheeler launch opportunities based on FY2024 EV volumes. Validate dealer economics, charging coverage, current policies and manufacturing costs before investment decisions.

## Repository contents
- [State sales dataset](data/electric_vehicle_sales_by_state.csv)
- [Manufacturer sales dataset](data/electric_vehicle_sales_by_makers.csv)
- [Date dimension](data/dim_date.csv)
- [Data dictionary and provenance](data/README.md)
- [Annual market sizing results](analysis/market_size_by_year.csv)
- [Forecast and scenarios](analysis/forecast_scenarios.csv)
- [SQL queries](analysis/ev_analysis.sql)
- [DAX measures](analysis/dax_measures.md)
- [Market sizing methodology](strategy/market_sizing.md)
- [Market findings and recommendations](strategy/market_findings.md)
- [Scenario assumptions](strategy/scenarios.csv)
- [State prioritisation model](strategy/state_prioritisation.csv)
- [Expansion decision framework](strategy/recommendations.md)
- [Dashboard specification](dashboard/README.md)

## Tools and methodology
SQL, DAX, Power BI, Excel and Power Query. Annual market totals and scenario tables were calculated directly from the state CSV. SQL and DAX templates require validation in their respective environments. Scenario rates are illustrative, not market predictions; constant historical CAGR extrapolation is an unconstrained sensitivity test. Data covers only the supplied categories and historical reporting scope. Dashboard and screenshots are separate deliverables.

Dataset: Codebasics Resume Project Challenge 12, Vahan-derived historical sales records.
