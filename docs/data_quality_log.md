# Data quality log

Problems found in the Olist data, and what was done about each. Add a row every time you find something new.

| # | Table | Problem | How it was found | What I did |
|---|-------|---------|------------------|------------|
| 1 | order_reviews | First load gave 104,162 rows instead of 99,224. 4,938 rows were broken fragments (4,937 with no score, 1 with score 0) because review comments contain line breaks. | Review score check showed 4,938 suspicious rows. | Re-uploaded the CSV with "Rows span multiple lines" ON and "Overwrite existing table". `sql/tests/reviews_checks.sql` now returns no rows. |
| 2 | customers, sellers | Zip code prefixes were loaded as numbers, so leading zeros are lost (e.g. 1046 instead of 01046). | Column types in information_schema (LONG). | `LPAD(..., 5, '0')` in the staging views. |
| 3 | order_items, payments | Money is stored as DOUBLE, which gives floating-point noise when summed. | Column types in information_schema. | Cast to DECIMAL(12,2) in staging. |
| 4 | products | Source columns are misspelled: `product_name_lenght`, `product_description_lenght`. | Column listing. | Renamed to `name_length` and `description_length` in `stg_products`. |
| 5 | customers | `customer_id` is created per ORDER, not per person. 99,441 distinct customer_id but 96,096 distinct customer_unique_id. | Distinct count check. | Use `customer_unique_id` for anything about people. `dim_customer` has one row per person. |
| 6 | order_reviews | Some orders have more than one review. | `profiling.sql`, query 6. | Use the latest review per order in `fact_orders`. |
| 7 | orders | Some orders have no items (e.g. cancelled). | `profiling.sql`, query 7. | Kept in `fact_orders`; they have no rows in `fact_order_items`. |
| 8 | geolocation | About 1,000,000 rows with many duplicates per zip prefix. | Row counts. | Not used in this project (deliberately skipped). |

## Profiling results (Olist as loaded in Databricks)
- Orders per status: delivered 96,478; shipped 1,107; canceled 625; unavailable 609; invoiced 314; processing 301; created 5; approved 2.
- order_id is unique: 99,441 rows, 99,441 distinct ids.
- 'delivered' orders without a delivered date: 8 (delivery days and on-time stay empty for them).
- Orders with more than one review: 547.
- Orders without any item: 775.

## Test results
- Staging reconciliation: raw and staging row counts match on all 8 tables (difference = 0).
- Marts tests: all checks pass. Only the two info rows appear: 13 products whose category has no English translation (Portuguese name is kept) and 610 products with no category at all (shown as 'unknown').
