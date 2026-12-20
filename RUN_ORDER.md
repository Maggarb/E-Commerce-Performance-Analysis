# Run order in Databricks SQL editor
1. sql/tests/reviews_checks.sql        (expect 0 rows)
2. sql/staging/*.sql                   (8 files, any order)
3. sql/tests/staging_tests.sql         (expect 0 rows)
4. sql/tests/staging_reconciliation.sql (difference = 0 on every row)
5. sql/marts/*.sql                     (dim_* first, then fact_*)
6. sql/tests/marts_tests.sql           (only the two "(info)" rows may appear)
