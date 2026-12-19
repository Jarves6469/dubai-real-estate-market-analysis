CREATE DATABASE IF NOT EXISTS dubai_real_estate;
use dubai_real_estate;
select * from dubai_clean_sales;

-- Query 1: transactions and total value by area GROUP BY COUNT() SUM()
select AREA_EN,  count(*) AS TOTAL_TRANSACTION, sum(TRANS_VALUE) AS TOTAL_VALUE from dubai_clean_sales
group by AREA_EN;

-- Query 2: average price per sqm by property type AVG() GROUP BY
select prop_type_en, avg(price_per_sqm) as average_price  from dubai_clean_sales
group by prop_type_en
order by average_price desc;

-- Query 3: monthly totals MONTH() GROUP BY
select month,sum(trans_value) as monthly_totals from dubai_clean_sales
group by month
order by month;

-- Query 4: top 10 transactions by value ORDER BY ... DESC LIMIT 10
with dubai as (select *, dense_rank() over(order by trans_value desc ) as rank_no from dubai_clean_sales)
select * from dubai
where rank_no<=10
order by rank_no desc; 
 
-- Query 5: rank areas by value within each year RANK() OVER (PARTITION BY ... ORDER BY...)

with dubai as (select year, area_en, sum(trans_value) as total_value from dubai_clean_sales
group by area_en, year 
order by total_value desc )
select *, rank() over (partition by year order by total_value desc) as value_rank from dubai
order by year, value_rank;



