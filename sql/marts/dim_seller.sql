-- One row per seller.
CREATE OR REPLACE TABLE dim_seller AS
SELECT seller_id, zip_prefix, city, state
FROM stg_sellers;
