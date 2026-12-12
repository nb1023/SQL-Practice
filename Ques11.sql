with cte_number as(
select 1 as num 

union all

select num+1 from cte_number where num<6)
select num from cte_number;


create table sales (
product_id int,
period_start date,
period_end date,
average_daily_sales int
);

insert into sales values(1,'2019-01-25','2019-02-28',100),
(2,'2018-12-01','2020-01-01',10),
(3,'2019-12-01','2020-01-31',1);

WITH RECURSIVE r_cte AS (
    SELECT
        MIN(period_start) AS dates,
        MAX(period_end) AS max_date
    FROM sales

    UNION ALL

    SELECT
        DATE_ADD(dates, INTERVAL 1 DAY),
        max_date
    FROM r_cte
    WHERE dates < max_date
)
SELECT
    s.product_id,
    YEAR(r.dates) AS report_year,
    SUM(s.average_daily_sales) AS total_amount
FROM r_cte r
JOIN sales s
    ON r.dates BETWEEN s.period_start AND s.period_end
GROUP BY
    s.product_id,
    YEAR(r.dates)
ORDER BY
    s.product_id,
    report_year;