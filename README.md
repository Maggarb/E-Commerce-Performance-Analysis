# Olist E-commerce Analytics

An end-to-end analytics project on the Olist Brazilian e-commerce dataset: raw CSVs → SQL warehouse layers on Databricks → tested star schema → 3-page Power BI report.

![Overview](images/page1-overview.png)

## Business questions

1. How does revenue develop over time, by product category and by customer state?
2. Which categories and sellers drive revenue, and at what price level?
3. How reliable is delivery, and how does a late delivery affect customer satisfaction?

## Architecture

```
raw CSVs (Kaggle)  →  staging views  →  marts (star schema)  →  Power BI
                        8 views          4 dimensions, 2 facts      3 pages
                          ↓                     ↓
                  staging tests +        mart tests (zero rows = pass)
                  reconciliation
```

- **Platform:** Databricks Free Edition (serverless SQL warehouse), Power BI Desktop in Import mode.
- **Staging (`sql/staging/`)** cleans types and names, one view per source table.
- **Marts (`sql/marts/`)** build the star schema: `dim_customer`, `dim_product`, `dim_seller`, `dim_date`, `fact_order_items`, `fact_orders`.
- **Tests (`sql/tests/`)** are written as queries that return zero rows when the data is fine. Staging row counts are reconciled against the raw tables (0 difference on all 8 tables).
- Run order: see [`RUN_ORDER.md`](RUN_ORDER.md).

## Data model

Facts: `fact_order_items` (one row per item, used for revenue) and `fact_orders` (one row per order, used for delivery and reviews). Dimensions: customer, product, seller, date. `dim_date` is marked as the date table.

## Metrics

| Metric | Definition |
|---|---|
| Revenue | Sum of item price (freight excluded) |
| Sold Orders | Distinct orders with at least one item |
| Average Order Value | Revenue / Sold Orders |
| Items Sold | Number of order items |
| Avg Item Price | Revenue / Items Sold |
| Avg Delivery Days | Purchase date to delivered date |
| On-Time % | Delivered on or before the estimated date, among delivered orders |
| Avg Review Score | Mean review score per order |

Full definitions: [`docs/metric_dictionary.md`](docs/metric_dictionary.md). Data issues found and how they were handled: [`docs/data_quality_log.md`](docs/data_quality_log.md).

## Report

| Overview | Products and sellers | Delivery and satisfaction |
|---|---|---|
| ![](images/page1-overview.png) | ![](images/page2-products-sellers.png) | ![](images/page3-delivery.png) |

## Findings

- Revenue is **13.59M BRL** from **98,666 orders** (average order value 137.75, 112,650 items).
- **health_beauty** is the top category by revenue (1.26M), followed by watches_gifts and bed_bath_table. watches_gifts sells at a much higher price per item (about 201) than bed_bath_table (about 93), so its revenue comes from price, not volume.
- **São Paulo (SP)** is far ahead of every other customer state.
- **93.2%** of delivered orders arrive on time, but the average review score drops from **4.3 (on time) to 2.3 (late)**.
- On-time delivery dips in Nov 2017 (about 88%) and Feb–Mar 2018 (about 81%). This project does not investigate the cause.
- Delivery is slowest in the northern states RR, AP, AM, AL and PA (about 24–29 days on average).

## Limitations

- The data is incomplete for 2016 and for the last month (Sept 2018), which is why the monthly revenue line drops at the end.
- Sellers are anonymised in the dataset, so they appear as city, state and a short ID.
- Currency is Brazilian real (BRL).
- 610 products have no category and 13 categories have no English translation; they are labelled `unknown` or keep the Portuguese name.

## Data and credit

Olist Brazilian E-Commerce Public Dataset, [Kaggle: olistbr/brazilian-ecommerce](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), licensed CC BY-NC-SA 4.0. The raw CSV files are not included in this repository; download them from Kaggle.

## Repository structure

```
sql/staging/       staging views
sql/marts/         dimensions and facts
sql/tests/         data tests and reconciliation
sql/exploration/   profiling queries
docs/              metric dictionary, data quality log
images/            report screenshots
olist-report.pbix  Power BI report (optional)
```
