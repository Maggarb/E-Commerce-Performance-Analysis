-- Staging: sellers.
CREATE OR REPLACE VIEW stg_sellers AS
SELECT
  seller_id,
  lpad(CAST(seller_zip_code_prefix AS STRING), 5, '0') AS zip_prefix,
  lower(trim(seller_city))               AS city,
  upper(trim(seller_state))              AS state
FROM olist_sellers_dataset;
