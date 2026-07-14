CREATE DATABASE collages1;
USE collages1;

CREATE TABLE students (
rollno INT PRIMARY KEY ,
name VARCHAR(50),
marks INT NOT NULL,
grade VARCHAR(2),
city VARCHAR(20)
);

INSERT INTO students
(rollno, name, marks, grade, city)
VALUES
(101, "pritish", 80, "B", "PUNE"),
(102, "aarush", 88, "A", "RAJASTHAN"),
(103, "radhey", 85, "A", "MUMBAI"),
(104, "swati", 70, "C", "RAJASTHAN"),
(105, "priya", 88, "A", "GUJRAT"),
(106, "himani", 89, "A", "RAJASTHAN");

SELECT * FROM students;

SELECT * FROM students WHERE marks >80;
SELECT * FROM students WHERE city = "Rajasthan";
SELECT * FROM students WHERE marks+10 >100;
SELECT * FROM students WHERE marks = 88;
SELECT * FROM students WHERE marks > 88;
SELECT * FROM students WHERE marks > 80 AND city = "RAJASTHAN";
SELECT * FROM students WHERE marks > 70 OR city = "RAJASTHAN";
SELECT * FROM students WHERE marks BETWEEN 70 AND 85;
SELECT * FROM students WHERE city IN ("PUNE", "GUJRAT");
SELECT * FROM students WHERE city NOT IN ("RAJASTHAN", "PUNE");
SELECT * FROM students LIMIT 4;
SELECT * FROM students WHERE marks > 75 LIMIT 3;
SELECT * FROM students ORDER BY NAME ASC;
SELECT * FROM students ORDER BY NAME DESC;
SELECT avg (marks)
FROM students;
SELECT city, count(name)
FROM students 
GROUP BY city;
SET SQL_SAFE_UPDATES=0;
UPDATE students 
SET grade = "O"
WHERE grade = "A";

ALTER TABLE students 
CHANGE name full_name VARCHAR(50);


















































