create database calendar_db;
use  calendar_db;

 CREATE TABLE events (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100),
  date DATE,
  description TEXT,
  category VARCHAR(50)
);


insert into events(title,date,description,category) values ('Deepavali','2025-12-01','Deepavali is a light festival','festival');

select * from events; 