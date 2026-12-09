# Metric definitions

Project: Marketplace Operations & Customer Experience Analytics
Data: Olist Brazilian E-Commerce Public Dataset (Kaggle), historical Brazilian marketplace orders.
Purchases run from 2016-09-04 to 2018-10-17. This is not current Indian e-commerce data.
Licence: CC BY-NC-SA 4.0, as listed on the Kaggle dataset page. The raw data is not redistributed in this repo.

Verification labels: "SQL + Pandas" = calculated in both and the results matched. "Pandas only" or "SQL only" = calculated in one tool. "Not yet calculated" = defined, but no result exists.

## 1. Eligible delivered order
- Definition: order_status = 'delivered' AND the actual delivery date AND the estimated delivery date are both present.
- Result: 96,470 orders. SQL + Pandas.
- Excluded: 8 orders marked delivered but with no delivery date, and every order with another status.
- Why dates and not status alone: 8 delivered orders have no delivery date, and 6 non-delivered orders have one.

## 2. Late delivery and on-time delivery
- Late: the calendar day of the actual delivery is after the estimated delivery day.
- Calendar days are used because every estimated date is at midnight, while actual dates carry a clock time.
- Late orders: 6,534 of 96,470. SQL + Pandas.
- Late-delivery rate: 6.77%. On-time rate: 93.23% (100 minus the late rate). SQL + Pandas.
- A strict timestamp comparison would give 7,826 late orders (about 8.1%). That overstates lateness, so it is not used.

## 3. Delivery delay (days)
- Definition: calendar day of actual delivery minus estimated delivery day. Negative means early.
- Mean -11.88 days, median -12.0 days. Pandas only.

## 4. Final review per order
- Rule: for each order keep the review with the latest review_creation_date. Ties are broken by review_answer_timestamp, then review_id.
- 99,224 review rows cover 98,673 orders. 551 extra rows are removed by the rule. SQL + Pandas.
- 768 orders have no review.
- Limitation: if a customer changed their mind, only the last review is used.

## 5. Low-rating share
- Definition: orders whose final review score is 1 or 2, divided by reviewed orders in the stated population.
- Final score counts (98,673 orders): 1 = 11,366, 2 = 3,129, 3 = 8,133, 4 = 19,044, 5 = 57,001. SQL + Pandas.
- All reviewed orders (98,673): 14.69%. Pandas only.
- Eligible delivered orders with a review (95,824): 12.81%. Pandas only.
- On-time orders with a review (89,443): 9.27%. SQL + Pandas.
- Late orders with a review (6,381): 62.40%. SQL + Pandas.
- Average score: on time 4.29, late 2.27. SQL + Pandas.
- 646 eligible orders have no review. They are left out of these shares.
- Late delivery is associated with low ratings in this data. It is not shown to cause them.

## 6. Item sales value
- Definition: sum of item price over order items. Freight is reported separately. It is not profit, because the data has no cost information.
- The currency has not been verified, so no currency symbol is used.
- Sales population: orders with status 'delivered'. Item sales value 13,221,498.11 over 110,197 item rows and 96,478 orders. Freight 2,198,275.64. SQL only.
- All statuses: item sales value 13,591,643.70, freight 2,251,909.54, 112,650 item rows. SQL + Pandas.
- Delivered orders hold 97.28% of all item sales value.
- Orders at item grain: count orders with COUNT(DISTINCT order_id). A plain row count over joined items inflates order counts.

## 7. Order volume
- Definition: orders placed per purchase month, all statuses. 99,441 orders over 25 months. SQL only.
- The first and last months have very few orders (4, 1, 16 and 4 in 2016-09, 2016-12, 2018-09 and 2018-10), so they are not used for trends.

## 8. Average order value
- Definition: item sales value divided by distinct orders in the same population.
- Delivered orders: 96,478. Average order value 137.04. Average freight per order 22.79. SQL only.
- This is a mean. A few expensive orders pull it up. The median has not been calculated.

## 9. Repeat-customer rate
- Definition: distinct customer_unique_id with more than one order, divided by all distinct customer_unique_id.
- customer_id is new for every order, so it cannot identify a person. customer_unique_id can.
- 96,096 customers, 2,997 with more than one order: 3.12%. SQL only.
- Counted over all observed orders, whatever their status.
- It describes only the observed window and does not predict future behaviour.

## Known data issues
- 8 delivered orders have no delivery date. 6 non-delivered orders have one.
- 166 orders have a carrier date before the purchase date, and 23 have delivery before the carrier date. No delivery metric uses the carrier date.
- 383 item rows have freight of 0. The reason is unknown.
- 610 products have no category. 2 categories (pc_gamer and portateis_cozinha_e_preparadores_de_alimentos) have no English translation. 1,559 delivered item rows have no English category name.
- Review comment text is not loaded into the database.

## State-level late rate

State-level late rate uses only states with at least 1,000 eligible orders (12 of 27 states, 90,171 of 96,470 orders, 93.5%). Do not sum this table to get overall totals. The overall late rate of 6.77% comes from the full delivery analysis, not from the state table.
