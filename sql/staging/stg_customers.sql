-- Staging: customers. NOTE: customer_id is created per ORDER.
-- The real person is customer_unique_id (see docs/data_quality_log.md).
-- Zip prefixes were loaded as numbers, so leading zeros are restored with LPAD.
CREATE OR REPLACE VIEW stg_customers AS
SELECT
  customer_id,
  customer_unique_id,
  lpad(CAST(customer_zip_code_prefix AS STRING), 5, '0') AS zip_prefix,
  lower(trim(customer_city))             AS city,
  upper(trim(customer_state))            AS state
FROM olist_customers_dataset;
