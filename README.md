# Marketplace Operations & Customer Experience Analytics

This project uses the Olist Brazilian e-commerce dataset (2016 to 2018) to measure how often deliveries arrive late, which states have the most late orders, and how lateness changes customer ratings.

Live dashboard: https://public.tableau.com/app/profile/kunduru.kalyan/viz/MarketplaceOperationsAnalytics/CustomerExperience

## Results

| Metric | Value |
|---|---|
| Eligible delivered orders | 96,470 |
| Late deliveries | 6,534 (6.77%) |
| On-time deliveries | 93.23% |
| Low rating (1-2 stars), late orders | 62.40% (6,381 reviewed) |
| Low rating (1-2 stars), on-time orders | 9.27% (89,443 reviewed) |
| Delivered item sales value | 13,221,498.11 |
| Average order value | 137.04 |
| Repeat-customer rate | 3.12% |

Late orders get a low rating nearly seven times as often as on-time orders. Findings are in `reports/findings.md`, metric definitions in `reports/metric_definitions.md`, and column meanings in `reports/data_dictionary.md`.

## Method

1. I load the raw CSVs into MySQL 8.4 with `notebooks/02_load_to_mysql.ipynb` and `sql/01_schema.sql`.
2. I check data quality in `sql/02_data_quality.sql`, then analyze delivery, customers and sales in `sql/03` to `sql/05`.
3. I export five summary CSVs to `dashboard/data/` and build a three-page Tableau Public dashboard: Executive Overview, Delivery Performance and Customer Experience.
4. `notebooks/03_validation.ipynb` recomputes each headline number from MySQL. All 15 checks pass.

## Caveats

- The analysis keeps the latest review for each order.
- The state chart shows the 12 states with at least 1,000 eligible orders (90,171 of 96,470 orders).
- The dataset has partial data for Sep and Oct 2016 and for Sep and Oct 2018.
- Average order value uses 96,478 delivered orders with items. It does not require delivery dates, so it covers more orders than the 96,470 eligible orders.
- The repeat-customer rate counts customers who ordered more than once between 2016 and 2018.

## Tools

MySQL 8.4, Python (pandas, PyMySQL), Jupyter, Tableau Public.
