# Metric dictionary

One definition per metric, so the report and the SQL always agree.

| Metric | Definition | Source |
|--------|------------|--------|
| Revenue | Sum of item `price` (freight NOT included). | `fact_order_items.price` |
| Freight | Sum of `freight_value`. | `fact_order_items.freight_value` |
| Orders | Number of distinct orders. | `fact_orders.order_id` |
| Average order value | Revenue divided by number of orders that have items. | measure in Power BI |
| Customers | Distinct `customer_unique_id` (people, not `customer_id`, which is per order). | `dim_customer` |
| Repeat-customer rate | People with more than one order divided by all people. All orders: 3.12% (2,997 of 96,096). Delivered orders only: 3.00% (2,801 of 93,358). | `fact_orders` |
| Delivery days | Days from purchase date to delivered date. Empty when not delivered. | `fact_orders.delivery_days` |
| On-time delivery | Delivered date <= estimated date, compared as dates (not timestamps). Empty when not delivered. | `fact_orders.delivered_on_time` |
| Review score | The latest review for the order, 1 to 5. | `fact_orders.review_score` |
