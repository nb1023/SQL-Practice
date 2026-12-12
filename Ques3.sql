create table entries ( 
name varchar(20),
address varchar(20),
email varchar(20),
floor int,
resources varchar(10));

insert into entries 
values ('A','Bangalore','A@gmail.com',1,'CPU'),('A','Bangalore','A1@gmail.com',1,'CPU'),('A','Bangalore','A2@gmail.com',2,'DESKTOP')
,('B','Bangalore','B@gmail.com',2,'DESKTOP'),('B','Bangalore','B1@gmail.com',2,'DESKTOP'),('B','Bangalore','B2@gmail.com',1,'MONITOR');

select * from entries;


with floor_visits as (select name, floor as most_visited_floor from (select name, floor, count(1) as no_of_floor_visit,
rank() over(partition by name order by count(1) desc) as rnk
from entries group by name, floor) as t where rnk = 1),
cte as(
select name, count(*) as total_visits, group_concat(resources) as resources_used from 
entries group by name)
select fv.*, c.total_visits, c.resources_used from floor_visits fv join cte c on fv.name = c.name;