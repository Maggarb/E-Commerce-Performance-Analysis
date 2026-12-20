-- Run after the staging views. Every row returned is a PROBLEM. No rows = all good.
SELECT 'stg_orders: duplicate order_id' AS test, COUNT(*) AS bad_rows FROM (
  SELECT order_id FROM stg_orders GROUP BY order_id HAVING COUNT(*) > 1) HAVING COUNT(*) > 0
UNION ALL
SELECT 'stg_customers: duplicate customer_id', COUNT(*) FROM (
  SELECT customer_id FROM stg_customers GROUP BY customer_id HAVING COUNT(*) > 1) HAVING COUNT(*) > 0
UNION ALL
SELECT 'stg_products: duplicate product_id', COUNT(*) FROM (
  SELECT product_id FROM stg_products GROUP BY product_id HAVING COUNT(*) > 1) HAVING COUNT(*) > 0
UNION ALL
SELECT 'stg_sellers: duplicate seller_id', COUNT(*) FROM (
  SELECT seller_id FROM stg_sellers GROUP BY seller_id HAVING COUNT(*) > 1) HAVING COUNT(*) > 0
UNION ALL
SELECT 'stg_order_items: duplicate (order_id, order_item_id)', COUNT(*) FROM (
  SELECT order_id, order_item_id FROM stg_order_items
  GROUP BY order_id, order_item_id HAVING COUNT(*) > 1) HAVING COUNT(*) > 0
UNION ALL
SELECT 'stg_order_items: negative price or freight', COUNT(*) FROM stg_order_items
  WHERE price < 0 OR freight_value < 0 HAVING COUNT(*) > 0
UNION ALL
SELECT 'stg_order_payments: negative payment', COUNT(*) FROM stg_order_payments
  WHERE payment_value < 0 HAVING COUNT(*) > 0
UNION ALL
SELECT 'stg_order_reviews: score outside 1-5', COUNT(*) FROM stg_order_reviews
  WHERE review_score IS NULL OR review_score NOT BETWEEN 1 AND 5 HAVING COUNT(*) > 0
UNION ALL
SELECT 'stg_orders: delivered before purchase', COUNT(*) FROM stg_orders
  WHERE delivered_at < purchased_at HAVING COUNT(*) > 0
UNION ALL
SELECT 'orphan: order without customer', COUNT(*) FROM stg_orders o
  LEFT JOIN stg_customers c ON c.customer_id = o.customer_id
  WHERE c.customer_id IS NULL HAVING COUNT(*) > 0
UNION ALL
SELECT 'orphan: item without order', COUNT(*) FROM stg_order_items i
  LEFT JOIN stg_orders o ON o.order_id = i.order_id
  WHERE o.order_id IS NULL HAVING COUNT(*) > 0
UNION ALL
SELECT 'orphan: item without product', COUNT(*) FROM stg_order_items i
  LEFT JOIN stg_products p ON p.product_id = i.product_id
  WHERE p.product_id IS NULL HAVING COUNT(*) > 0
UNION ALL
SELECT 'orphan: item without seller', COUNT(*) FROM stg_order_items i
  LEFT JOIN stg_sellers s ON s.seller_id = i.seller_id
  WHERE s.seller_id IS NULL HAVING COUNT(*) > 0;
