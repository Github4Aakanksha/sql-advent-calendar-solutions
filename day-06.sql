-- SQL Advent Calendar - Day 6
-- Title: Ski Resort Snowfall Rankings
-- Difficulty: hard
--
-- Question:
-- Buddy is planning a winter getaway and wants to rank ski resorts by annual snowfall. Can you help him bucket these ski resorts into quartiles?
--
-- Buddy is planning a winter getaway and wants to rank ski resorts by annual snowfall. Can you help him bucket these ski resorts into quartiles?
--

-- Table Schema:
-- Table: resort_monthly_snowfall
--   resort_id: INT
--   resort_name: VARCHAR
--   snow_month: INT
--   snowfall_inches: DECIMAL
--

-- My Solution:

with annual as (
  select resort_id, resort_name, sum(snowfall_inches) as annual_snowfall
from resort_monthly_snowfall
group by resort_id, resort_name
  ),
quartiles as (
  select resort_id, resort_name, annual_snowfall, 
  ntile(4) over (order by annual_snowfall DESC) as quartile_bucket
from annual
  )

select quartile_bucket, resort_name, annual_snowfall, case quartile_bucket 
  when 1 then 'Highest 25% - Max Snow'
  when 2 then 'Upper middle 25%'
  when 3 then 'Lower middle 25%'
  when 4 then 'Lowest 25% - Min Snow'
end as quartile_snowfall
from quartiles
order by quartile_bucket, annual_snowfall;
