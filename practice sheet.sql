CREATE DATABASE collage;

USE collage;

CREATE TABLE student (
id INT PRIMARY KEY,
name VARCHAR (50),
age INT NOT NULL
);

INSERT INTO student VALUES( 1, "PRITISH" , 23);
INSERT INTO student VALUES( 2, "SWATI" , 21);

SELECT * FROM student;





