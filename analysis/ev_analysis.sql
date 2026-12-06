-- PostgreSQL; import CSVs into the documented tables before running.
CREATE TABLE IF NOT EXISTS ev_state (
 month_date date NOT NULL, state text NOT NULL, vehicle_category text NOT NULL,
 electric_vehicles_sold bigint NOT NULL CHECK(electric_vehicles_sold>=0),
 total_vehicles_sold bigint NOT NULL CHECK(total_vehicles_sold>=electric_vehicles_sold),
 PRIMARY KEY(month_date,state,vehicle_category)
);
CREATE TABLE IF NOT EXISTS ev_maker (
 month_date date NOT NULL, maker text NOT NULL, vehicle_category text NOT NULL,
 electric_vehicles_sold bigint NOT NULL CHECK(electric_vehicles_sold>=0),
 PRIMARY KEY(month_date,maker,vehicle_category)
);
-- Market size and penetration by fiscal year and category
CREATE OR REPLACE VIEW state_annual AS
SELECT EXTRACT(YEAR FROM month_date + INTERVAL '9 months')::int AS fy,
 state, vehicle_category, SUM(electric_vehicles_sold) AS ev_sales,
 SUM(total_vehicles_sold) AS vehicle_sales,
 COUNT(DISTINCT date_trunc('month',month_date)) AS months
FROM ev_state GROUP BY 1,2,3;
SELECT fy,vehicle_category,SUM(ev_sales) AS market_volume,
 ROUND(100.0*SUM(ev_sales)/NULLIF(SUM(vehicle_sales),0),2) AS penetration_pct
FROM state_annual WHERE months=12 GROUP BY 1,2 ORDER BY 1,2;
-- Geographic market prioritisation
SELECT state,vehicle_category,ev_sales,
 ROUND(100.0*ev_sales/NULLIF(vehicle_sales,0),2) AS penetration_pct,
 DENSE_RANK() OVER(PARTITION BY vehicle_category ORDER BY ev_sales DESC) AS volume_rank
FROM state_annual WHERE fy=2024 AND months=12;
-- Manufacturer market share within category
WITH m AS (
 SELECT maker,vehicle_category,SUM(electric_vehicles_sold) AS sales
 FROM ev_maker WHERE month_date>='2023-04-01' AND month_date<'2024-04-01'
 GROUP BY 1,2)
SELECT *,ROUND(100.0*sales/NULLIF(SUM(sales) OVER(PARTITION BY vehicle_category),0),2) AS share_pct
FROM m ORDER BY vehicle_category,sales DESC;
-- FY22–FY24 CAGR and conditional FY30 forecast
WITH b AS (
 SELECT a.state,a.vehicle_category,a.ev_sales AS base_sales,z.ev_sales AS latest_sales,
 POWER(z.ev_sales::numeric/NULLIF(a.ev_sales,0),0.5)-1 AS cagr
 FROM state_annual a JOIN state_annual z USING(state,vehicle_category)
 WHERE a.fy=2022 AND z.fy=2024 AND a.months=12 AND z.months=12 AND a.ev_sales>0)
SELECT *,ROUND(latest_sales*POWER(1+cagr,6)) AS projected_fy2030_sales
FROM b ORDER BY projected_fy2030_sales DESC;
-- Year-on-year growth (requires consecutive years)
SELECT a.state,a.vehicle_category,a.fy,
 ROUND(100.0*(a.ev_sales-b.ev_sales)/NULLIF(b.ev_sales,0),2) AS yoy_pct
FROM state_annual a JOIN state_annual b ON a.state=b.state AND a.vehicle_category=b.vehicle_category AND a.fy=b.fy+1
WHERE a.months=12 AND b.months=12;
