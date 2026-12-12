# Marketplace Operations & Customer Experience Analytics

Analysis of the Olist Brazilian e-commerce dataset (2016-2018): how often deliveries are late, where, and how lateness affects customer ratings.

**Live dashboard:** https://public.tableau.com/app/profile/kunduru.kalyan/viz/MarketplaceOperationsAnalytics/CustomerExperience

## Key results
| Metric | Value |
|---|---|
| Eligible delivered orders | 96,470 |
| Late deliveries | 6,534 (6.77%); on time 93.23% |
| Low rating (1-2 stars), late orders | 62.40% (6,381 reviewed) |
| Low rating (1-2 stars), on-time orders | 9.27% (89,443 reviewed) |
| Delivered item sales value | 13,221,498.11 |
| Average order value | 137.04 |
| Repeat-customer rate | 3.12% |

Full findings: `reports/findings.md`. Definitions: `reports/metric_definitions.md`. Column meanings: `reports/data_dictionary.md`.

## Method
1. Load the CSVs into MySQL 8.4 (`notebooks/02_load_to_mysql.ipynb`, `sql/01_schema.sql`).
2. Data-quality checks (`sql/02_data_quality.sql`), then delivery, customer and commercial analysis (`sql/03` to `sql/05`).
3. Export five summary CSVs to `dashboard/data/` and build a three-page Tableau Public dashboard (Executive Overview, Delivery Performance, Customer Experience).
4. Validate: `notebooks/03_validation.ipynb` recomputes every headline number from MySQL (15 of 15 checks pass).

## Caveats
- One review per order (latest) is used.
- State chart covers 12 states with 1,000+ eligible orders.
- Sep-Oct 2016 and Sep-Oct 2018 are partial months in the dataset.
- Repeat rate is observed within 2016-2018 only.

## Tools
MySQL 8.4, Python (pandas, PyMySQL), Jupyter, Tableau Public.
