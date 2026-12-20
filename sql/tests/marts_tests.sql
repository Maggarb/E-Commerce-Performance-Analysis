-- Run after the marts. Every row returned is a PROBLEM. No rows = all good.
SELECT 'fact_orders count <> stg_orders' AS test, COUNT(*) AS bad_rows FROM (
  SELECT 1 WHERE (SELECT COUNT(*) FROM fact_orders) <> (SELECT COUNT(*) FROM stg_orders)) HAVING COUNT(*) > 0
UNION ALL
SELECT 'fact_order_items count <> stg_order_items', COUNT(*) FROM (
  SELECT 1 WHERE (SELECT COUNT(*) FROM fact_order_items) <> (SELECT COUNT(*) FROM stg_order_items)) HAVING COUNT(*) > 0
UNION ALL
SELECT 'dim_customer count <> distinct customer_unique_id', COUNT(*) FROM (
  SELECT 1 WHERE (SELECT COUNT(*) FROM dim_customer)
              <> (SELECT COUNT(DISTINCT customer_unique_id) FROM stg_customers)) HAVING COUNT(*) > 0
UNION ALL
SELECT 'dim_customer: duplicate customer_unique_id', COUNT(*) FROM (
  SELECT customer_unique_id FROM dim_customer GROUP BY customer_unique_id HAVING COUNT(*) > 1) HAVING COUNT(*) > 0
UNION ALL
SELECT 'fact_orders: duplicate order_id', COUNT(*) FROM (
  SELECT order_id FROM fact_orders GROUP BY order_id HAVING COUNT(*) > 1) HAVING COUNT(*) > 0
UNION ALL
SELECT 'revenue: raw price total <> fact total', COUNT(*) FROM (
  SELECT 1 WHERE (SELECT ROUND(SUM(price), 2) FROM olist_order_items_dataset)
              <> (SELECT SUM(price) FROM fact_order_items)) HAVING COUNT(*) > 0
UNION ALL
SELECT 'fact_order_items: product missing in dim_product', COUNT(*) FROM fact_order_items f
  LEFT JOIN dim_product p ON p.product_id = f.product_id
  WHERE p.product_id IS NULL HAVING COUNT(*) > 0
UNION ALL
SELECT 'fact_order_items: seller missing in dim_seller', COUNT(*) FROM fact_order_items f
  LEFT JOIN dim_seller s ON s.seller_id = f.seller_id
  WHERE s.seller_id IS NULL HAVING COUNT(*) > 0
UNION ALL
SELECT 'fact_order_items: purchase date missing in dim_date', COUNT(*) FROM fact_order_items f
  LEFT JOIN dim_date d ON d.date_day = f.purchase_date
  WHERE d.date_day IS NULL HAVING COUNT(*) > 0
UNION ALL
SELECT 'dim_product: category not translated (info)', COUNT(*) FROM dim_product p
  LEFT JOIN stg_category_translation t ON t.category_name_pt = p.category_name_pt
  WHERE p.category_name_pt IS NOT NULL AND t.category_name_pt IS NULL HAVING COUNT(*) > 0
UNION ALL
SELECT 'dim_product: no category at all (info)', COUNT(*) FROM dim_product
  WHERE category_name_pt IS NULL HAVING COUNT(*) > 0
UNION ALL
SELECT 'fact_orders: delivery_status disagrees with delivered_on_time', COUNT(*) FROM fact_orders
  WHERE (delivery_status = 'On time' AND delivered_on_time IS NOT TRUE)
     OR (delivery_status = 'Late' AND delivered_on_time IS NOT FALSE)
     OR (delivery_status = 'Not delivered' AND delivered_on_time IS NOT NULL) HAVING COUNT(*) > 0;