CREATE DATABASE collages;
use collages;

Create table student(
rollno INT PRIMARY KEY,
name VARCHAR(50)
);

SELECT * FROM student;

insert into student 
(rollno, name )
VALUES 
(101, "PRITISH"),
(102, "AARUSH"),
(103, "RADHEY");