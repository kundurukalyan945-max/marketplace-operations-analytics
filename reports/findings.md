# Findings and recommendations

Project: Marketplace Operations & Customer Experience Analytics
Data: Olist Brazilian E-Commerce Public Dataset, historical Brazilian marketplace orders (purchases 2016-09 to 2018-10). Not current Indian e-commerce data.
Definitions and verification status: see metric_definitions.md. Queries: see the sql folder.

## Finding 1: Late delivery is uncommon overall but spiked in three months
- Question: how often did delivered orders arrive after the estimated delivery day?
- Result: 6,534 of 96,470 eligible delivered orders were late, 6.77%. The typical order arrived about 12 days before its estimate (mean -11.88, median -12.0 days).
- By purchase month, most months with at least 1,000 eligible orders sat between 2.8% and 7.5%. Three months were much higher: 2017-11 at 12.40%, 2018-02 at 14.13% and 2018-03 at 18.96%. 2018-06 was the lowest large month at 1.16%.
- Supporting query: sql/03_delivery_analysis.sql, query 2.
- Why it matters: an operations manager can look at what happened in those three months instead of reviewing all delivery performance.
- Alternative explanations: a carrier problem, a seller problem, a region mix change or an unusually optimistic estimate in those months. The data does not say which.
- Next action: for 2018-02 and 2018-03, break the late orders down by state and seller, and compare them with the 2018-06 low.

## Finding 2: Late-delivery rates differ a lot by state
- Question: where is delivery performance weakest?
- Result: among the 12 states with at least 1,000 eligible orders, the highest late rates were CE 13.76%, BA 12.16% and RJ 12.11%. SP was among the lowest at 4.49%.
- SP has the most late orders in absolute terms (1,820). RJ has 1,495 late orders at a 12.11% rate.
- Supporting query: sql/03_delivery_analysis.sql, query 3.
- Why it matters: RJ combines high volume with a high late rate, so it holds a large share of all late orders.
- Alternative explanations: distance from the sellers, carrier coverage or order mix.
- Limitation: states with fewer than 1,000 eligible orders were left out. Together they hold 6,299 eligible orders and 700 late ones, about 11.11%, derived by subtraction and not by a separate query.
- Next action: compare delivery times for RJ, BA and CE against SP, and check whether the late orders cluster around particular sellers.

## Finding 3: Late orders are strongly associated with low ratings
- Question: do late orders get lower reviews?
- Result: among reviewed eligible orders, 62.40% of late orders (6,381) scored 1 or 2, against 9.27% of on-time orders (89,443). Average score 2.27 for late orders and 4.29 for on-time orders.
- Supporting query: sql/04_customer_analysis.sql, query 2. Reproduced in Pandas.
- Why it matters: a late order is far more likely to end with a very unhappy customer, so lateness is where customer experience is most exposed.
- Alternative explanations: this shows association, not cause. Late orders may also differ in product, seller, region or order size. 646 eligible orders have no review and may differ from reviewed ones.
- Next action: compare ratings of late and on-time orders within the same product category or state, to see whether the gap holds.

## Finding 4: Sales are spread across many categories, and order count and value ranks differ
- Question: which categories contribute the most item sales value?
- Result: on delivered orders, health_beauty leads with 9.33% of item sales value, then watches_gifts at 8.82% and bed_bath_table at 7.74%. The top 10 categories together hold 62.43%.
- bed_bath_table has the most orders (9,272) but ranks third by value, while watches_gifts ranks second with 5,495 orders.
- Supporting query: sql/05_commercial_analysis.sql, query 3.
- Why it matters: no single category dominates, and a category's order count is not a good guide to its value.
- Limitation: item sales value is the sum of item prices. It is not profit. 1,559 delivered item rows have no English category name and are shown by the Portuguese name or as unknown.
- Next action: add average item price per category, and check whether any high-value category is also a high-late or low-rating category.

## Finding 5: The busiest month also had a high late rate, but volume alone does not explain lateness
- Question: how did order volume move, and did the busiest period coincide with delivery problems?
- Result: monthly orders grew through 2017 and stayed between about 6,100 and 7,300 a month from January to August 2018. The peak was 2017-11 with 7,544 orders, and that month also had a 12.40% late rate.
- 2018-03 had a higher late rate (18.96%) with 7,211 orders, which is not a peak. So volume alone does not explain the late rates.
- Supporting queries: sql/05_commercial_analysis.sql query 1 and sql/03_delivery_analysis.sql query 2.
- Why it matters: planning for busy periods may help, but the March 2018 result suggests other causes too.
- Alternative explanations: a one-off event, a carrier or seller issue, or a change in how estimates were set.
- Limitation: the first and last months of the data have very few orders and are not used for trends.
- Next action: compare estimated delivery windows across months, since a tighter estimate would raise the late rate with no change in real delivery speed.

## Overall limitations
- Historical Brazilian data, not current. Results should not be read as predictions for any current marketplace.
- Associations are reported. None of the findings proves a cause.
- Item sales value is not profit. No cost data exists.
- Only delivered orders are used for sales value (97.28% of all item value).
- Repeat purchasing was 3.12% of customers in a window of about two years. It says nothing about future behaviour.
