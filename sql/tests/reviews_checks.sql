-- Run on the RAW reviews table. Both queries must return 0 rows.
-- 1) Row count must be 99,224 (104,162 means the CSV was loaded without "Rows span multiple lines").
SELECT 'wrong review count' AS problem, COUNT(*) AS review_rows
FROM olist_order_reviews_dataset
HAVING COUNT(*) <> 99224;

-- 2) Every review score must be 1-5.
SELECT 'bad review score' AS problem, COUNT(*) AS review_rows
FROM olist_order_reviews_dataset
WHERE review_score IS NULL OR review_score NOT BETWEEN 1 AND 5
HAVING COUNT(*) > 0;
