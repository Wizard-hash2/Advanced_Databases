-- create database UniversityDb;
-- use UniversityDb;
-- CREATE TABLE Students(Stud_Id varchar(20) PRIMARY KEY, First_Name varchar(20), Last_Name varchar(20), D_O_B Date);

-- CREATE TABLE Courses(cour_id varchar(20) PRIMARY KEY, Course_Name varchar(20), Dept_name varchar(20), School varchar(20));

-- CREATE TABLE Enrollment(Enroll_Id varchar(10) PRIMARY KEY ,  Enrollment varchar(20));

-- CREATE TABLE Stud_Enrollemnr_Course(sec_ID varchar(10) PRIMARY KEY, Stud_Id varchar(20) , Enroll_Id varchar(10) ,cour_id varchar(20),
-- FOREIGN KEY (Stud_Id) REFERENCES Students(Stud_id),
-- FOREIGN KEY (cour_id) REFERENCES Courses(cour_id),
-- FOREIGN KEY (Enroll_Id) REFERENCES Enrollment(Enroll_Id)
-- );
-- INSERT INTO Students VALUES
-- ('S001', 'Alice', 'Kimani', '2000-05-12'),
-- ('S002', 'Brian', 'Otieno', '1999-11-23'),
-- ('S003', 'Cynthia', 'Mwangi', '2001-02-17'),
-- ('S004', 'David', 'Mutua', '2000-08-30');

-- INSERT INTO Courses VALUES
-- ('C101', 'Math101', 'Mathematics', 'Science'),
-- ('C102', 'Eng201', 'English', 'Arts'),
-- ('C103', 'CS301', 'Computer Science', 'Engineering');
-- INSERT INTO Enrollment VALUES
-- ('E001', 'Full-Time'),
--  ('E002', 'Part-Time'),
-- ('E003', 'Audit');

-- INSERT INTO Stud_Enrollemnr_Course VALUES
-- ('SEC04', 'S001', 'E001', 'C101'),
-- ('SEC05', 'S002', 'E002', 'C103'),
-- ('SEC06', 'S003', 'E001', 'C103');

-- 1
SELECT sec.sec_ID, s.*, s.First_Name, sec.cour_id, c.Course_Name
from Stud_Enrollemnr_Course sec
join Students s on s.Stud_id = sec.Stud_id 
join Courses c on c.cour_id = sec.cour_id
where sec.cour_id = "C103";

-- 2
SELECT sec.cour_id, c.Course_Name, count(*) from Stud_Enrollemnr_Course sec 
join Courses c on c.cour_id = sec.cour_id
group by cour_id ;

-- 3
select * from Students
where Stud_id Not IN (
select Stud_id from Stud_Enrollemnr_Course);

-- 4

-- Innwe Join

select S.*, C.* from Students S 
INNER JOIN  Stud_Enrollemnr_Course sec on S.Stud_Id = sec.Stud_Id
INNER JOIN Courses C on C.cour_id = sec.cour_id
;

-- Leeft Join

select s.*, C.* from Students s
LEFT JOIN Stud_Enrollemnr_Course sec on s.Stud_Id = sec.Stud_Id
LEFT JOIN Courses C on C.cour_id = sec.cour_id;
