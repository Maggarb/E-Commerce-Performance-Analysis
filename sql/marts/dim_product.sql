-- One row per product. Category: English name, else Portuguese, else 'unknown'.
CREATE OR REPLACE TABLE dim_product AS
SELECT
  p.product_id,
  COALESCE(t.category_name_en, p.category_name_pt, 'unknown') AS category_name,
  p.category_name_pt,
  p.photos_qty,
  p.weight_g,
  p.length_cm,
  p.height_cm,
  p.width_cm
FROM stg_products p
LEFT JOIN stg_category_translation t
  ON t.category_name_pt = p.category_name_pt;
