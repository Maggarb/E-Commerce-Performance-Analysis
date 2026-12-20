-- One row per item sold. Revenue = price (freight is kept separate).
CREATE OR REPLACE TABLE fact_order_items AS
SELECT
  i.order_id,
  i.order_item_id,
  i.product_id,
  i.seller_id,
  c.customer_unique_id,
  CAST(o.purchased_at AS DATE)           AS purchase_date,
  o.order_status,
  i.price,
  i.freight_value,
  i.price + i.freight_value              AS item_total
FROM stg_order_items i
JOIN stg_orders o    ON o.order_id = i.order_id
JOIN stg_customers c ON c.customer_id = o.customer_id;
