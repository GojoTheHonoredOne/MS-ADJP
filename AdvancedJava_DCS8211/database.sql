CREATE DATABASE college;

USE college;

CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT
);

INSERT INTO student VALUES
(101, 'Arun', 85),
(102, 'Bala', 90),
(103, 'Chitra', 88);

SELECT * FROM student;