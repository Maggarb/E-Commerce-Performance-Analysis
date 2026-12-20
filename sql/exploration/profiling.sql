-- Exploration: run each query on its own and look at the result. Nothing here changes data.

-- 1. Row counts
SELECT 'orders' AS t, COUNT(*) AS n FROM olist_orders_dataset
UNION ALL SELECT 'order_items', COUNT(*) FROM olist_order_items_dataset
UNION ALL SELECT 'customers', COUNT(*) FROM olist_customers_dataset
UNION ALL SELECT 'products', COUNT(*) FROM olist_products_dataset
UNION ALL SELECT 'sellers', COUNT(*) FROM olist_sellers_dataset
UNION ALL SELECT 'payments', COUNT(*) FROM olist_order_payments_dataset
UNION ALL SELECT 'reviews', COUNT(*) FROM olist_order_reviews_dataset;

-- 2. Column names and types of every table
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_name LIKE 'olist%' OR table_name = 'product_category_name_translation'
ORDER BY table_name, ordinal_position;

-- 3. Orders per status
SELECT order_status, COUNT(*) AS orders FROM olist_orders_dataset GROUP BY order_status ORDER BY orders DESC;

-- 4. Are order ids unique?
SELECT COUNT(*) AS rows_, COUNT(DISTINCT order_id) AS unique_order_ids FROM olist_orders_dataset;

-- 5. 'delivered' orders without a delivered date
SELECT COUNT(*) AS delivered_without_date FROM olist_orders_dataset
WHERE order_status = 'delivered' AND order_delivered_customer_date IS NULL;

-- 6. Orders with more than one review
SELECT COUNT(*) AS orders_with_multiple_reviews FROM (
  SELECT order_id FROM olist_order_reviews_dataset GROUP BY order_id HAVING COUNT(*) > 1);

-- 7. Orders without any item
SELECT COUNT(*) AS orders_without_items FROM olist_orders_dataset o
LEFT JOIN olist_order_items_dataset i ON i.order_id = o.order_id
WHERE i.order_id IS NULL;

-- 8. customer_id vs customer_unique_id (customer_id is per order)
SELECT COUNT(*) AS rows_, COUNT(DISTINCT customer_id) AS distinct_customer_id,
       COUNT(DISTINCT customer_unique_id) AS distinct_people
FROM olist_customers_dataset;

-- 9. Repeat-customer rate, all orders
SELECT COUNT(*) AS people,
       SUM(CASE WHEN orders > 1 THEN 1 ELSE 0 END) AS repeat_people,
       ROUND(100.0 * SUM(CASE WHEN orders > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_pct
FROM (
  SELECT c.customer_unique_id, COUNT(*) AS orders
  FROM olist_orders_dataset o JOIN olist_customers_dataset c ON c.customer_id = o.customer_id
  GROUP BY c.customer_unique_id);

-- 10. Repeat-customer rate, delivered orders only
SELECT COUNT(*) AS people,
       SUM(CASE WHEN orders > 1 THEN 1 ELSE 0 END) AS repeat_people,
       ROUND(100.0 * SUM(CASE WHEN orders > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS repeat_pct
FROM (
  SELECT c.customer_unique_id, COUNT(*) AS orders
  FROM olist_orders_dataset o JOIN olist_customers_dataset c ON c.customer_id = o.customer_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_unique_id);
