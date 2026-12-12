use icc_world;
select * from icc_world_cup;

with cte as (select Team_1 as Team_Name, case when 
Team_1 = Winner then 1 else 0 end as win_flag from icc_world_cup 
union all
select Team_2 as Team_Name,case when 
Team_2 = Winner then 1 else 0 end as win_flag
 from icc_world_cup) 
select Team_Name, count(*) as Matches_Played, sum(win_flag)
as no_of_wins, count(*) - sum(win_flag) as no_of_losses
from cte group by Team_Name;
