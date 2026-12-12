
create table user (
user_id         int     ,
 join_date       date    ,
 favorite_brand  varchar(50));

 create table orders (
 order_id       int     ,
 order_date     date    ,
 item_id        int     ,
 buyer_id       int     ,
 seller_id      int 
 );

 create table items
 (
 item_id        int     ,
 item_brand     varchar(50)
 );


 insert into user values 
 (1,'2019-01-01','Lenovo'),
 (2,'2019-02-09','Samsung'),
 (3,'2019-01-19','LG'),(4,'2019-05-21','HP');

 insert into items values (1,'Samsung'),
 (2,'Lenovo'),(3,'LG'),(4,'HP');

 insert into orders values (1,'2019-08-01',4,1,2),
 (2,'2019-08-02',2,1,3),(3,'2019-08-03',3,2,3),
 (4,'2019-08-04',1,4,2)
 ,(5,'2019-08-04',1,3,4),(6,'2019-08-05',2,2,4);
 
 
 select * from user;
 select * from orders;
 select * from items;
 
 with cte as(select o.*, i.item_brand from 
 orders o left join items i on o.item_id = 
 i.item_id),
 cte1 as(
 select c.*, u.favorite_brand, row_number()
 over(partition by seller_id order by order_date , c.order_id)
 as rnk from cte c left join user 
 u on c.seller_id = u.user_id)
 select seller_id,  (case when item_brand = favorite_brand
 then "yes" else "no" end ) as 2nd_item_fav_brand 
 from cte1 as c1 where rnk = 2;
 
 
 WITH cte AS (
    SELECT
        o.*,
        i.item_brand
    FROM orders o
    LEFT JOIN items i
        ON o.item_id = i.item_id
),
cte1 AS (
    SELECT
        c.*,
        u.favorite_brand,
        ROW_NUMBER() OVER (
            PARTITION BY c.seller_id
            ORDER BY c.order_date, c.order_id
        ) AS rnk
    FROM cte c
    LEFT JOIN user u
        ON c.seller_id = u.user_id
),
second_orders AS (
    SELECT
        seller_id,
        CASE
            WHEN item_brand = favorite_brand THEN 'yes'
            ELSE 'no'
        END AS second_item_fav_brand
    FROM cte1
    WHERE rnk = 2
)
SELECT
    u.user_id AS seller_id,
    COALESCE(s.second_item_fav_brand, 'no') AS second_item_fav_brand
FROM user u
LEFT JOIN second_orders s
    ON u.user_id = s.seller_id
ORDER BY u.user_id;