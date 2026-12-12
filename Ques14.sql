create table transactions(
order_id int,
cust_id int,
order_date date,
amount int
);

insert into transactions values 
(1,1,'2020-01-15',150)
,(2,1,'2020-02-10',150)
,(3,2,'2020-01-16',150)
,(4,2,'2020-02-25',150)
,(5,3,'2020-01-10',150)
,(6,3,'2020-02-20',150)
,(7,4,'2020-01-20',150)
,(8,5,'2020-02-20',150)
;

select * from transactions;

SELECT
    MONTH(t.order_date) AS order_month,
    COUNT(DISTINCT t1.cust_id) AS customer_count
FROM transactions t
LEFT JOIN transactions t1
    ON t.cust_id = t1.cust_id
    AND TIMESTAMPDIFF(MONTH, t.order_date, t1.order_date) = 1
GROUP BY YEAR(t.order_date), MONTH(t.order_date)
ORDER BY YEAR(t.order_date), MONTH(t.order_date);