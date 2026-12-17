/*2. What is the percentage of unique product increase in 2021 vs. 2020? The final output contains these fields:
unique_products_2020
unique_products_2021
percentage_chg*/

select distinct_prod20.count20 as unique_products_2020,
distinct_prod21.count21 as unique_products_2021,
round((count21- count20)*100/count20,2) as percentage_chg
from
(select count(distinct(product_code)) as count20
from fact_sales_monthly
where fiscal_year =2020) distinct_prod20,
(select count(distinct(product_code)) as count21
from fact_sales_monthly
where fiscal_year =2021) distinct_prod21;
