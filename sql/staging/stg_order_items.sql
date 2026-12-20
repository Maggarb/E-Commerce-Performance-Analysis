-- Staging: order items. One row per item in an order (order_id + order_item_id).
-- Money is cast from DOUBLE to DECIMAL(12,2) so sums have no floating-point noise.
CREATE OR REPLACE VIEW stg_order_items AS
SELECT
  order_id,
  order_item_id,
  product_id,
  seller_id,
  shipping_limit_date                    AS shipping_limit_at,
  CAST(price AS DECIMAL(12,2))           AS price,
  CAST(freight_value AS DECIMAL(12,2))   AS freight_value
FROM olist_order_items_dataset;
