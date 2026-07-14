CREATE DATABASE XYZ_comapny;
USE xyz_comapny;
CREATE TABLE employee(
id INT PRIMARY KEY ,
name VARCHAR(100),
salary INT 
);

INSERT INTO employee 
( id, name, salary)
VALUES 
(1, "PRITISH", 25000),
(2, "AARUSH", 30000),
(3, "RADHEY", 40000);

SELECT * FROM employee;