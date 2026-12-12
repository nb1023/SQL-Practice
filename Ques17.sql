CREATE TABLE billings (
    emp_name VARCHAR(10),
    bill_date DATE,
    bill_rate INT
);

INSERT INTO billings VALUES
('Sachin', '1990-01-01', 25),
('Sehwag', '1989-01-01', 15),
('Dhoni', '1989-01-01', 20),
('Sachin', '1991-02-05', 30);


CREATE TABLE HoursWorked (
    emp_name VARCHAR(20),
    work_date DATE,
    bill_hrs INT
);

INSERT INTO HoursWorked VALUES
('Sachin', '1990-07-01', 3),
('Sachin', '1990-08-01', 5),
('Sehwag', '1990-07-01', 2),
('Sachin', '1991-07-01', 4);

select * from billings;
select * from HoursWorked;

with cte as(
SELECT *,
       LEAD(DATE_SUB(bill_date, INTERVAL 1 DAY), 1, '9999-12-01')
           OVER (PARTITION BY emp_name ORDER BY bill_date ASC) AS bill_end_date
FROM billings)
select c.emp_name, sum(c.bill_rate*h.bill_hrs) as total from cte c inner join HoursWorked as h on c.emp_name = h.emp_name 
and h.work_date between c.bill_date and c.bill_end_date group by c.emp_name;
;