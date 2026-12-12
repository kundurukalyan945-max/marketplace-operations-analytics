# Marketplace Operations & Customer Experience Analytics

An analysis of the Olist Brazilian e-commerce dataset (2016 to 2018). It measures how often deliveries arrive late, where lateness concentrates, and how lateness changes customer ratings. The work runs from raw CSVs to MySQL, SQL analysis, a validation notebook and a three-page Tableau Public dashboard.

**Live dashboard:** https://public.tableau.com/app/profile/kunduru.kalyan/viz/MarketplaceOperationsAnalytics/CustomerExperience

## Contents

1. Business questions
2. Headline results
3. Findings
4. Data
5. Method
6. Dashboard
7. Repository layout
8. Reproduce it
9. Limitations
10. Tools

## Business questions

1. How often do delivered orders arrive after the estimated delivery date, and does that rate change over time?
2. Which states have the highest late-delivery rates?
3. Do late deliveries get worse reviews than on-time deliveries?
4. Which product categories bring in the most sales, and does order volume match sales value?
5. How much do customers come back to order again?

## Headline results

| Metric | Value |
|---|---|
| Eligible delivered orders | 96,470 |
| Late deliveries | 6,534 (6.77%) |
| On-time deliveries | 93.23% |
| Low rating (1-2 stars), late orders | 62.40% (6,381 reviewed) |
| Low rating (1-2 stars), on-time orders | 9.27% (89,443 reviewed) |
| Delivered item sales value | 13,221,498.11 |
| Average order value | 137.04 |
| Repeat-customer rate | 3.12% (2,997 of 96,096 customers) |

Late orders get a low rating nearly seven times as often as on-time orders.

## Findings

**Late delivery is uncommon overall.** 6.77% of 96,470 eligible orders arrived after the estimated date. The rate is uneven over time, and the trend chart shows only months with at least 100 eligible orders.

**Late rates differ a lot by state.** Among the 12 states with at least 1,000 eligible orders, Ceará (CE) has the highest rate at 13.76%, followed by Bahia (BA) at 12.16%, Rio de Janeiro (RJ) at 12.11% and Espírito Santo (ES) at 10.73%. Paraná (PR) has the lowest at 4.04%.

**Late orders go with low ratings.** 62.40% of reviewed late orders score 1 or 2 stars, against 9.27% of reviewed on-time orders. The data shows an association. It does not prove that lateness alone caused the low scores.

**Sales spread across many categories.** The top 10 of 74 categories hold about 62% of item sales value. Health and beauty leads at 1,233,131.72, then watches and gifts at 1,166,176.98, bed, bath and table at 1,023,434.76, and sports and leisure at 954,852.55.

**Few customers order twice.** Only 3.12% of customers placed more than one order in the 2016 to 2018 window.

The full write-up, with recommendations, is in `reports/findings.md`.

## What I would do next

- Review carrier and seller performance in the four highest-rate states (CE, BA, RJ, ES), since they sit well above the 6.77% overall rate.
- Track the late rate as a leading indicator for low ratings, because the two move together.
- Add seller and freight data to test whether distance or seller explains the state gaps.

## Data

The project uses the Brazilian E-Commerce Public Dataset by Olist, published on Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce. It holds about 100,000 orders placed between September 2016 and October 2018. Raw files are not stored in this repository. Check the dataset page for its license and terms before reuse.

I load six tables into MySQL: orders, customers, order items, reviews, products and the category translation table. Column meanings are in `reports/data_dictionary.md`. Metric definitions are in `reports/metric_definitions.md`.

## Method

1. Load the CSVs into MySQL 8.4 with `notebooks/02_load_to_mysql.ipynb` and `sql/01_schema.sql`.
2. Check data quality in `sql/02_data_quality.sql`.
3. Analyze delivery (`sql/03_delivery_analysis.sql`), customers and reviews (`sql/04_customer_analysis.sql`) and sales (`sql/05_commercial_analysis.sql`).
4. Export five summary CSVs to `dashboard/data/` and build the Tableau Public dashboard from them.
5. Recompute every headline number from MySQL in `notebooks/03_validation.ipynb`. All 15 checks pass.

Key definitions:

- **Eligible delivered order:** status is delivered and both the delivered date and the estimated date exist. 96,470 of the 96,478 delivered orders qualify.
- **Late:** the delivered date falls after the estimated delivery date, compared by calendar day.
- **Low rating:** a review score of 1 or 2. Each order keeps only its latest review, chosen with `ROW_NUMBER()` over creation date, answer time and review id.
- **Repeat customer:** a person with more than one order, identified by `customer_unique_id` because `customer_id` changes with every order.

## Dashboard

The Tableau Public workbook has three pages:

- **Executive Overview:** late rate, on-time rate and item sales, orders per month, and the top 10 categories.
- **Delivery Performance:** the monthly late-rate trend and the late rate for the 12 largest states.
- **Customer Experience:** low-rating share for late and on-time orders.

## Repository layout

```
dashboard/data/   five summary CSVs used by Tableau
notebooks/        01 data inspection, 02 load to MySQL, 03 validation
reports/          findings, metric definitions, data dictionary, dashboard link
sql/              01 schema, 02 data quality, 03 delivery, 04 customers, 05 commercial
requirements.txt  Python packages
```

## Reproduce it

1. Clone the repo and create a virtual environment:
   ```
   git clone https://github.com/kundurukalyan945-max/marketplace-operations-analytics.git
   cd marketplace-operations-analytics
   python3 -m venv .venv
   source .venv/bin/activate
   pip install -r requirements.txt
   ```
2. Download the Olist dataset from Kaggle into `data/raw/`.
3. Start MySQL 8 and create the database and tables:
   ```
   mysql -u root -h 127.0.0.1 -P 3307 -e "CREATE DATABASE IF NOT EXISTS olist_analytics;"
   mysql -u root -h 127.0.0.1 -P 3307 olist_analytics < sql/01_schema.sql
   ```
4. Open `notebooks/02_load_to_mysql.ipynb` and run all cells to load the tables.
5. Run `sql/02_data_quality.sql` to `sql/05_commercial_analysis.sql` in order.
6. Open `notebooks/03_validation.ipynb` and choose Restart and Run All. The last line should read `ALL CHECKS PASSED`.

The notebooks connect to host 127.0.0.1, port 3307, user root with no password, which matches my local setup. Change these values for your own MySQL install.

## Limitations

- The state chart covers 12 of 27 states, the ones with at least 1,000 eligible orders. They hold 90,171 of the 96,470 eligible orders.
- September and October 2018 hold only 16 and 4 orders, so the last months of the dataset are partial. Early 2016 is thin too.
- Only reviewed orders appear in the rating analysis, and each order keeps its latest review.
- The repeat-customer rate covers 2016 to 2018 only and does not predict future behavior.
- Average order value uses 96,478 delivered orders with items. Eligible orders use 96,470, so the two bases differ slightly.
- Prices are shown as recorded in the dataset, which comes from a Brazilian marketplace.

## Tools

MySQL 8.4, Python (pandas, PyMySQL), Jupyter, Tableau Public, Git and GitHub.
