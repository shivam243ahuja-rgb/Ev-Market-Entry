# Indian EV Market Entry & Expansion Strategy

## Business objective
Evaluate the Indian electric vehicle market for a hypothetical international manufacturer and identify priority markets for expansion.

## Analytical scope
- Market sizing and EV penetration across states and vehicle categories
- Competitive landscape and manufacturer growth
- Historical CAGR and conditional FY2030 sales projections
- Regulatory incentives, charging infrastructure and location feasibility
- Scenario analysis and geographic prioritisation

## Repository contents
| File | Purpose |
|---|---|
| [SQL analysis](analysis/ev_analysis.sql) | Data validation, market penetration, competitive share and growth |
| [DAX measures](analysis/dax_measures.md) | Power BI calculations and forecasting |
| [Market sizing](strategy/market_sizing.md) | Addressable market and revenue estimation methodology |
| [Scenario model](strategy/scenarios.csv) | Illustrative growth assumptions |
| [State prioritisation](strategy/state_prioritisation.csv) | Weighted market attractiveness model |
| [Strategic framework](strategy/recommendations.md) | Expansion decision criteria |
| [Data dictionary](data/README.md) | Input schema and provenance |
| [Dashboard specification](dashboard/README.md) | Dashboard design and measures |

## Tools
SQL, Power BI, DAX, Excel and Power Query.

## Methodological notes
SQL and DAX are analytical templates requiring validation against the imported dataset. Scenario assumptions are illustrative; forecasts are not observed outcomes. Dashboard files and final numerical findings are not included in this repository yet.

Data basis: publicly accessible EV market research challenge data from Codebasics; original dataset attribution and usage terms should accompany any dataset uploaded here.
