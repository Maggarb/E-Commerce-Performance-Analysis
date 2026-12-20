-- Raw vs staging row counts. The 'difference' column must be 0 on every row.
SELECT 'orders' AS table_name,
  (SELECT COUNT(*) FROM olist_orders_dataset) AS raw_rows,
  (SELECT COUNT(*) FROM stg_orders) AS staging_rows,
  (SELECT COUNT(*) FROM olist_orders_dataset) - (SELECT COUNT(*) FROM stg_orders) AS difference
UNION ALL SELECT 'order_items',
  (SELECT COUNT(*) FROM olist_order_items_dataset), (SELECT COUNT(*) FROM stg_order_items),
  (SELECT COUNT(*) FROM olist_order_items_dataset) - (SELECT COUNT(*) FROM stg_order_items)
UNION ALL SELECT 'customers',
  (SELECT COUNT(*) FROM olist_customers_dataset), (SELECT COUNT(*) FROM stg_customers),
  (SELECT COUNT(*) FROM olist_customers_dataset) - (SELECT COUNT(*) FROM stg_customers)
UNION ALL SELECT 'products',
  (SELECT COUNT(*) FROM olist_products_dataset), (SELECT COUNT(*) FROM stg_products),
  (SELECT COUNT(*) FROM olist_products_dataset) - (SELECT COUNT(*) FROM stg_products)
UNION ALL SELECT 'sellers',
  (SELECT COUNT(*) FROM olist_sellers_dataset), (SELECT COUNT(*) FROM stg_sellers),
  (SELECT COUNT(*) FROM olist_sellers_dataset) - (SELECT COUNT(*) FROM stg_sellers)
UNION ALL SELECT 'order_payments',
  (SELECT COUNT(*) FROM olist_order_payments_dataset), (SELECT COUNT(*) FROM stg_order_payments),
  (SELECT COUNT(*) FROM olist_order_payments_dataset) - (SELECT COUNT(*) FROM stg_order_payments)
UNION ALL SELECT 'order_reviews',
  (SELECT COUNT(*) FROM olist_order_reviews_dataset), (SELECT COUNT(*) FROM stg_order_reviews),
  (SELECT COUNT(*) FROM olist_order_reviews_dataset) - (SELECT COUNT(*) FROM stg_order_reviews)
UNION ALL SELECT 'category_translation',
  (SELECT COUNT(*) FROM product_category_name_translation), (SELECT COUNT(*) FROM stg_category_translation),
  (SELECT COUNT(*) FROM product_category_name_translation) - (SELECT COUNT(*) FROM stg_category_translation);
