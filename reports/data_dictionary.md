# Data dictionary

Summary files in `dashboard/data/`, exported from MySQL (`olist_analytics`) and used as Tableau sources.

## delivery_by_month.csv
| Column | Meaning |
|---|---|
| purchase_month | Month of purchase (YYYY-MM) |
| eligible_orders | Delivered orders with both delivery dates |
| late_orders | Eligible orders delivered after the estimated date |
| late_pct | late_orders / eligible_orders x 100 |

## delivery_by_state.csv
Same measures by `customer_state`. Only states with at least 1,000 eligible orders (12 of 27 states, 90,171 of 96,470 orders). Do not sum to get overall totals.

## orders_by_month.csv
| Column | Meaning |
|---|---|
| purchase_month | Month of purchase |
| orders_count | All orders in the month, any status (99,441 total) |

## rating_by_delivery.csv
| Column | Meaning |
|---|---|
| delivery_status | Late or On time |
| review_score | Score 1-5, latest review per order |
| orders_count | Reviewed eligible orders with that score (6,381 late, 89,443 on time) |

## sales_by_category.csv
| Column | Meaning |
|---|---|
| category | Product category (English name) |
| orders | Orders containing the category (an order can count in several categories, do not sum) |
| item_sales_value | Sum of item price, delivered orders (total 13,221,498.11) |
