CREATE TABLE Person (
    PersonID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Score INT
);

INSERT INTO Person (PersonID, Name, Email, Score)
VALUES
(1, 'Alice', 'alice2018@hotmail.com', 88),
(2, 'Bob', 'bob2018@hotmail.com', 11),
(3, 'Davis', 'davis2018@hotmail.com', 27),
(4, 'Tara', 'tara2018@hotmail.com', 45),
(5, 'John', 'john2018@hotmail.com', 63);

CREATE TABLE Friend (
    PersonID INT,
    FriendID INT,
    PRIMARY KEY (PersonID, FriendID),
    FOREIGN KEY (PersonID) REFERENCES Person(PersonID),
    FOREIGN KEY (FriendID) REFERENCES Person(PersonID)
);

INSERT INTO Friend (PersonID, FriendID)
VALUES
(1, 2),
(1, 3),
(2, 1),
(2, 3),
(3, 5),
(4, 2),
(4, 3),
(4, 5);

select * from Friend;
select * from Person;

with cte as (select f.PersonId, sum(p.Score) as total_score
, count(1) as no_of_friends from Friend f inner join
Person p on f.FriendId = p.PersonId group by f.PersonId 
having total_score>100)
select c.*, p.Name from cte c join Person p on 
c.PersonId = p.PersonId;