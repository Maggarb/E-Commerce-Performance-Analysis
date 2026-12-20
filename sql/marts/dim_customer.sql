-- One row per real person (customer_unique_id), not per order.
-- Location attributes come from the person's most recent order.
CREATE OR REPLACE TABLE dim_customer AS
WITH ranked AS (
  SELECT
    c.customer_unique_id,
    c.zip_prefix,
    c.city,
    c.state,
    ROW_NUMBER() OVER (
      PARTITION BY c.customer_unique_id
      ORDER BY o.purchased_at DESC, o.order_id DESC
    ) AS rn
  FROM stg_customers c
  JOIN stg_orders o ON o.customer_id = c.customer_id
)
SELECT customer_unique_id, zip_prefix, city, state
FROM ranked
WHERE rn = 1;
