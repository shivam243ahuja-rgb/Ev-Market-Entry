# Power BI measures
Use separate EV State and EV Maker fact tables linked to shared Date and Category dimensions. State filters apply only to state data; Maker filters only to maker data. Create Date[Fiscal Year] = YEAR(EDATE('Date'[Date],9)). Mark Date as date table.
```dax
EV Sales = SUM('EV State'[electric_vehicles_sold])
Total Vehicles = SUM('EV State'[total_vehicles_sold])
EV Penetration = DIVIDE([EV Sales], [Total Vehicles])
Maker Sales = SUM('EV Maker'[electric_vehicles_sold])
Maker Share = DIVIDE([Maker Sales], CALCULATE([Maker Sales], REMOVEFILTERS('Maker')))
Prior Year Sales = CALCULATE([EV Sales], DATEADD('Date'[Date], -1, YEAR))
YoY Growth = DIVIDE([EV Sales] - [Prior Year Sales], [Prior Year Sales])
FY22 Sales = CALCULATE([EV Sales], REMOVEFILTERS('Date'), 'Date'[Fiscal Year] = 2022)
FY24 Sales = CALCULATE([EV Sales], REMOVEFILTERS('Date'), 'Date'[Fiscal Year] = 2024)
FY22-24 CAGR = IF([FY22 Sales] > 0 && [FY24 Sales] > 0, POWER(DIVIDE([FY24 Sales], [FY22 Sales]), 0.5)-1, BLANK())
FY30 Projection = IF(NOT ISBLANK([FY22-24 CAGR]), [FY24 Sales] * POWER(1+[FY22-24 CAGR],6), BLANK())
```
Maker Share assumes a separate Maker dimension linked to EV Maker. Verify full fiscal-year coverage before using CAGR; zero or missing baselines must not generate a forecast. Format ratios as percentages. Forecast is a constant-growth extrapolation, not a predictive model.
