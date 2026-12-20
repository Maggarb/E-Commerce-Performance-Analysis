-- One row per calendar day, from the first to the last purchase date.
CREATE OR REPLACE TABLE dim_date AS
WITH bounds AS (
  SELECT CAST(MIN(purchased_at) AS DATE) AS d_min,
         CAST(MAX(purchased_at) AS DATE) AS d_max
  FROM stg_orders
),
days AS (
  SELECT explode(sequence(d_min, d_max, INTERVAL 1 DAY)) AS date_day
  FROM bounds
)
SELECT
  date_day,
  YEAR(date_day)                         AS year,
  QUARTER(date_day)                      AS quarter,
  MONTH(date_day)                        AS month,
  date_format(date_day, 'yyyy-MM')       AS year_month,
  date_format(date_day, 'EEEE')          AS day_of_week
FROM days;
