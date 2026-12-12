create table tasks (
date_value date,
state varchar(10)
);

insert into tasks  values ('2019-01-01','success'),('2019-01-02','success'),('2019-01-03','success'),('2019-01-04','fail')
,('2019-01-05','fail'),('2019-01-06','success');

select *, row_number() over(partition by state 
order by date_value) as rn,
date_add(day, -1*row_number() over(partition by state 
order by date_value), date_value) as base_date
 from tasks order by date_value;
 
 
 with all_dates as (
 SELECT *,
       ROW_NUMBER() OVER (
           PARTITION BY state
           ORDER BY date_value
       ) AS rn,
       DATE_SUB(
           date_value,
           INTERVAL ROW_NUMBER() OVER (
               PARTITION BY state
               ORDER BY date_value
           ) DAY
       ) AS base_date
FROM tasks
ORDER BY date_value)
select base_date, state, min(date_value) as start_date, max(date_value)
as end_date from all_dates group by base_date, state 
order by start_date;