create table customer_orders (
order_id integer,
customer_id integer,
order_date date,
order_amount integer
);
select * from customer_orders;

insert into customer_orders values(1,100,cast('2022-01-01' as date),2000),(2,200,cast('2022-01-01' as date),2500),(3,300,cast('2022-01-01' as date),2100)
,(4,100,cast('2022-01-02' as date),2000),(5,400,cast('2022-01-02' as date),2200),(6,500,cast('2022-01-02' as date),2700)
,(7,100,cast('2022-01-03' as date),3000),(8,400,cast('2022-01-03' as date),1000),(9,600,cast('2022-01-03' as date),3000)
;


with cte as (select customer_id, min(order_date) first_visit_date from customer_orders group by customer_id),
visit_date as(
select co.*, c.first_visit_date, 
case when co.order_date = c.first_visit_date then 1 else 0 end as new_customers, 
case when co.order_date != c.first_visit_date then 1 else 0 end as repeat_customers
 from customer_orders co inner join cte c on co.customer_id = c.customer_id)
select order_date, sum(new_customers) as no_of_new_customer, sum(repeat_customers) as no_of_repeat_customers from visit_date group by order_date
;