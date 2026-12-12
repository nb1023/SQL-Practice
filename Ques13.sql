CREATE TABLE users (
    user_id INTEGER,
    name VARCHAR(20),
    join_date DATE
);

INSERT INTO users VALUES
(1, 'Jon', '2020-02-14'),
(2, 'Jane', '2020-02-14'),
(3, 'Jill', '2020-02-15'),
(4, 'Josh', '2020-02-15'),
(5, 'Jean', '2020-02-16'),
(6, 'Justin', '2020-02-17'),
(7, 'Jeremy', '2020-02-18');


CREATE TABLE events (
    user_id INTEGER,
    type VARCHAR(10),
    access_date DATE
);

INSERT INTO events VALUES
(1, 'Pay', '2020-03-01'),
(2, 'Music', '2020-03-02'),
(2, 'P', '2020-03-12'),
(3, 'Music', '2020-03-15'),
(4, 'Music', '2020-03-15'),
(1, 'P', '2020-03-16'),
(3, 'P', '2020-03-22');


select * from users;
select * from events;

select count(distinct u.user_id) as total_users, 
count(distinct case when datediff(e.access_date,u.join_date) <= 30 then
u.user_id end) as days, 
(1.0* count(distinct case when datediff(e.access_date,u.join_date) <= 30 then
u.user_id end)/count(distinct u.user_id))*100 as total_percent
from users u left join events e on u.user_id = e.user_id
and e.type = 'P' where u.user_id in (
select user_id from events where type = 'Music');