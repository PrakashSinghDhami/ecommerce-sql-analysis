# E-commerce Sales & Customer Retention Analysis (SQL)

**Goal:** Understand how an online marketplace grows, how well it keeps customers, and where delivery problems hurt customer satisfaction.

**Dataset:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle, ~100K orders, 2016-2018). Amounts are in Brazilian reais (R$).

**Tools:** SQL (SQLite: joins, CTEs, window functions, CASE), Python (Pandas, only to load data and run the queries)

## Key findings
- About **R$ 16.0M** revenue from ~96K unique customers; 97% of orders were delivered
- Repeat purchase rate is only **3.12%**, so almost every customer buys once
- Only **~0.5%** of customers order again in the month after their first order
- **Late deliveries** (~8% of delivered orders) have avg review **2.57 vs 4.29** for on-time orders
- Revenue peaked in **Nov 2017** (R$ 1.15M, +53.6% MoM, likely Black Friday)
- **health_beauty** is the top category (9.3% of revenue); the top 5 categories make up ~40%
- About 49% of customers are "one-time, lapsed" in the RFM segmentation

![Monthly revenue](images/01_monthly_revenue.png)
![Delivery vs review](images/02_delivery_vs_review.png)
![Top categories](images/03_top_categories.png)
![Retention](images/04_cohort_retention.png)

## Recommendations
1. Fix delivery reliability first: late orders are the clearest driver of bad reviews
2. Start a post-purchase and win-back campaign, because repeat rate and month-1 retention are very low
3. Plan stock and marketing around November peaks and focus on the top categories

## Queries (folder `sql/`)
| File | Business question |
|---|---|
| 01_overview | How big is the business? |
| 02_order_status_funnel | How many orders reach "delivered"? |
| 03_monthly_revenue_mom | How fast is revenue growing month over month? |
| 04_repeat_customer_rate | What % of customers buy again? |
| 05_cohort_retention | How many customers come back after N months? |
| 06_delivery_vs_review | Does late delivery hurt reviews? |
| 07_top_categories | Which categories drive revenue? |
| 08_rfm_segments | What types of customers exist? |

Query results are saved as CSV in `outputs/`.

## How to run
1. Download the dataset from Kaggle and put the CSV files in a folder named `data/`
2. `pip install pandas`
3. `python load_to_sqlite.py` creates `olist.db`
4. `python run_all.py` runs every query and saves results to `outputs/`

## Notes
- Revenue months before Jan 2017 are tiny, so query 03 starts from Jan 2017
- Early cohorts in query 05 are very small, so read retention for cohorts from Jan 2017 onwards
- Late delivery means delivered after the estimated delivery date
