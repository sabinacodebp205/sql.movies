create database CinemaDB
create table Users(
Id int primary key identity(1,1),
Name nvarchar(20),
Email nvarchar(50),
);
create table Movies(
Id int primary key identity(1,1),
Title nvarchar (50),
Duration time,
);
create table Tickets(
Id int primary key identity(1,1),
UserId int,
foreign key (UserId) references Users(Id),
MovieId int,
foreign key (MovieId) references Movies (Id),
SeatNumber int,
Price int,
);


insert into Users ( Name,Email)
values
('Sabina','sabina@gmail.com'),
('Fatime','fatima@gmail.com'),
('Lale','lae@gmail.com'),
('Senan','senan@gmail.com'),
('Sevda','sevda@gmail.com'),
('Aysu','aysu@gmail.com');
select * from Users;
insert into Movies ( Title,Duration)
values
('Inseption','02:28:00'),
('Forrest Gump', '02:22:00'),
('Fight Club', '02:19:00'),
('Shutter Island', '02:18:00'),
('The Social Network','02:00:00'),
('Black Swan','01:48:20');
select * from Movies;
insert into Tickets (UserId,MovieId,SeatNumber,Price)
values
(2,3,105,13),
(5,1,235,17),
(6,4,234,17),
(2,1,134,21),
(4,2,223,16),
(1,4,114,25),
(4,1,284,13),
(3,5,111,18),
(3,2,112,16);
select * from Tickets;
SELECT 
    u.Name,
    m.Title,
    t.Price,
    t.SeatNumber
FROM Tickets t
INNER JOIN Users u ON t.UserId = u.Id
INNER JOIN Movies m ON t.MovieId = m.Id;

SELECT u.Name
FROM Users u
LEFT JOIN Tickets t ON u.Id = t.UserId
WHERE t.Id IS NULL;

SELECT TOP 1
    u.Name,
    m.Title,
    t.Price
FROM Tickets t
INNER JOIN Users u ON t.UserId = u.Id
INNER JOIN Movies m ON t.MovieId = m.Id
ORDER BY t.Price DESC;


SELECT 
    u.Name AS UserName,
    m.Title AS MovieName,
    t.Price
FROM Tickets t
INNER JOIN Users u ON t.UserId = u.Id
INNER JOIN Movies m ON t.MovieId = m.Id
WHERE t.Price > 15;



