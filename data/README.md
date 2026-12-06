# Data dictionary
Import the public challenge files from Codebasics (https://codebasics.io/challenge/codebasics-resume-project-challenge). Preserve original dataset attribution and check distribution terms before uploading.
Map source columns to the following PostgreSQL schema:
- ev_state: month_date (date), state (text), vehicle_category (text), electric_vehicles_sold (integer), total_vehicles_sold (integer).
- ev_maker: month_date (date), maker (text), vehicle_category (text), electric_vehicles_sold (integer).
Fiscal year ends March; FY2024 runs April 2023–March 2024.
Validate unique keys, nulls, nonnegative counts, coverage of all 12 months and EV sales not exceeding total sales. Do not join maker and state fact tables directly. Missing months are not zero sales.
