-- One row per order.
--  delivery_days     : purchase -> delivered, in days (NULL if not delivered)
--  delivered_on_time : delivered date <= estimated date, compared as DATES
--  delivery_status   : 'On time', 'Late' or 'Not delivered' (readable label for reports)
--  review_score      : the LATEST review for the order (some orders have several)
--  payment_total     : sum of all payments for the order
CREATE OR REPLACE TABLE fact_orders AS
WITH latest_review AS (
  SELECT order_id, review_score
  FROM (
    SELECT
      order_id,
      review_score,
      ROW_NUMBER() OVER (
        PARTITION BY order_id
        ORDER BY created_at DESC, review_id DESC
      ) AS rn
    FROM stg_order_reviews
  )
  WHERE rn = 1
),
pay AS (
  SELECT order_id, SUM(payment_value) AS payment_total
  FROM stg_order_payments
  GROUP BY order_id
)
SELECT
  o.order_id,
  c.customer_unique_id,
  o.order_status,
  CAST(o.purchased_at AS DATE)           AS purchase_date,
  CAST(o.delivered_at AS DATE)           AS delivered_date,
  CAST(o.estimated_delivery_at AS DATE)  AS estimated_date,
  DATEDIFF(CAST(o.delivered_at AS DATE), CAST(o.purchased_at AS DATE)) AS delivery_days,
  CASE
    WHEN o.delivered_at IS NULL THEN NULL
    WHEN CAST(o.delivered_at AS DATE) <= CAST(o.estimated_delivery_at AS DATE) THEN TRUE
    ELSE FALSE
  END                                    AS delivered_on_time,
  CASE
    WHEN o.delivered_at IS NULL THEN 'Not delivered'
    WHEN CAST(o.delivered_at AS DATE) <= CAST(o.estimated_delivery_at AS DATE) THEN 'On time'
    ELSE 'Late'
  END                                    AS delivery_status,
  r.review_score,
  p.payment_total
FROM stg_orders o
JOIN stg_customers c ON c.customer_id = o.customer_id
LEFT JOIN latest_review r ON r.order_id = o.order_id
LEFT JOIN pay p           ON p.order_id = o.order_id;