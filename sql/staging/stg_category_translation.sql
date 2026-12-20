-- Staging: Portuguese -> English category names.
CREATE OR REPLACE VIEW stg_category_translation AS
SELECT
  product_category_name                  AS category_name_pt,
  product_category_name_english          AS category_name_en
FROM product_category_name_translation;
