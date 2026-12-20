-- Staging: reviews. One order can have more than one review.
-- Needs the table to be loaded with "Rows span multiple lines" ON (see data quality log).
CREATE OR REPLACE VIEW stg_order_reviews AS
SELECT
  review_id,
  order_id,
  review_score,
  review_comment_title                   AS comment_title,
  review_comment_message                 AS comment_message,
  review_creation_date                   AS created_at,
  review_answer_timestamp                AS answered_at
FROM olist_order_reviews_dataset;
