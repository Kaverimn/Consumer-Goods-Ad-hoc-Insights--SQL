/* 7. Get the complete report of the Gross sales amount for the customer “Atliq
Exclusive” for each month. This analysis helps to get an idea of low and
high-performing months and take strategic decisions.
The final report contains these columns: Month, Year, Gross sales Amount*/

select monthname(date) as month, year(date) as year ,
round(sum(g.gross_price*s.sold_quantity),2) as gross_sales_amount,
concat(round(sum(g.gross_price*s.sold_quantity)/1000000,2),"M") as gross_sales_mln
from fact_sales_monthly s
join fact_gross_price g using (product_code)
join dim_customer c using (customer_code)
where customer = "Atliq Exclusive"
group by month,year
order by year ;