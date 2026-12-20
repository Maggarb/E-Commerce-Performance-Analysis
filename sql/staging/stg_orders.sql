-- Staging: orders. One row per order. Only renames and cleans; no business logic.
CREATE OR REPLACE VIEW stg_orders AS
SELECT
  order_id,
  customer_id,
  lower(trim(order_status))              AS order_status,
  order_purchase_timestamp               AS purchased_at,
  order_approved_at                      AS approved_at,
  order_delivered_carrier_date           AS handed_to_carrier_at,
  order_delivered_customer_date          AS delivered_at,
  order_estimated_delivery_date          AS estimated_delivery_at
FROM olist_orders_dataset;
