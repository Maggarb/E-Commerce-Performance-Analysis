-- Staging: payments. One order can have several payments (payment_sequential).
CREATE OR REPLACE VIEW stg_order_payments AS
SELECT
  order_id,
  payment_sequential,
  lower(trim(payment_type))              AS payment_type,
  payment_installments,
  CAST(payment_value AS DECIMAL(12,2))   AS payment_value
FROM olist_order_payments_dataset;
