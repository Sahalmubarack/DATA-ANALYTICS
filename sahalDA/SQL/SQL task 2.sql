CREATE DATABASE student_mark_db;
use student_mark_db;
CREATE TABLE students(
student_name VARCHAR (50),
roll_number INT,
maths INT,
science INT,
malayalam INT,
english INT
);

drop table students;
INSERT INTO students VALUES
('sahal',1,11,22,33,44),
('faizi',2,21,32,43,54),
('minhaj',3,31,42,53,64),
('rinsha',4,23,45,36,27),
('jagath',5,33,44,55,23),
('abhinav',6,44,55,66,22),
('ramzan',7,29,40,50,69),
('adinan',8,32,54,65,76),
('fairoos',9,49,52,13,25),
('arun',10,39,49,59,42);
SELECT * from students;