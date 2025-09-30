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



-- 4 transaction
--  Accounts(account_id PK, balance numeric)
BEGIN;


UPDATE Accounts
SET balance = balance - 500.00
WHERE account_id = 'A001'
RETURNING balance INTO STRICT bal_after;

-- If deduction caused negative balance then rollback
IF bal_after < 0 THEN
    ROLLBACK;
    RAISE EXCEPTION 'Insufficient funds';
END IF;

-- else a Credited receiver
UPDATE Accounts
SET balance = balance + 500.00
WHERE account_id = 'B001';

COMMIT;




-- 5 Logical and physical

SELECT e.name, d.department_name, e.salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.department = 'Engineering' AND e.salary > 75000;


-- Logical view

π_e.name, d.department_name, e.salary (
    σ_e.department='Engineering' ∧ e.salary>75000 (
        employees e ⋈_e.dept_id = d.dept_id departments d
    )
)

-- Physical view

EXPLAIN FORMAT=JSON
SELECT e.name, d.department_name, e.salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.department = 'Engineering' AND e.salary > 75000;







-- Cost _estimation

No Index

-- Creating a table. A CLUSTERED index is usually created automatically on the PRIMARY KEY.
CREATE TABLE Students_NoIndex (
Stud_Id varchar(20) PRIMARY KEY,
First_Name varchar(20), 
Last_Name varchar(20), 
D_O_B Date);

);

-- Example Query (Will be slow on a large table, as LastName is not indexed)
SELECT FirstName, LastName, Stud_Id, D_O_B Date
FROM Students_WithIndex
WHERE Stud_Id = '1';

With Index

-- Creating a table with the same structure
CREATE TABLE Students_WithIndex (
Stud_Id varchar(20) PRIMARY KEY,
First_Name varchar(20), 
Last_Name varchar(20), 
D_O_B Date);

);

-- Creating the non-clustered index on the LastName column
CREATE INDEX IX_Students_Stud_Id 
ON Students_WithIndex (Stud_Id);

-- Example Query (Will be much faster on a large table because it can use the index)
SELECT FirstName, LastName, Stud_Id, D_O_B Date
FROM Students_WithIndex
WHERE Stud_Id = '1';



COMPARISON
.Indexes make it fast to retrieve data, due to use of efficient search algorithms.
.Reduced disk Input/Output, by using sorted index structure the db mininizes the number of data blocks it needs to read from the disk.
.Query optimization, as index availability and statistics to choose the most efficient execution plan.









-- Heuristic


-- Complex query

SELECT s.student_id, s.name, d.dept_name, c.course_name, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
JOIN Departments d ON s.dept_id = d.dept_id
WHERE (s.status = 'active' OR s.status = 'onleave')
  AND (c.course_level = '400' OR c.course_level = '500')
  AND (e.grade IS NOT NULL AND e.grade NOT IN ('F','W'))
  AND (s.join_date >= '2023-01-01' OR s.referral_source = 'scholarship')
  AND EXISTS (
    SELECT 1 FROM Student_Flags f
    WHERE f.student_id = s.student_id
      AND (f.flag = 'probation' OR f.flag = 'review')
  );


-- Heirisic 1 selection early

  WITH
  filtered_students AS (
    SELECT student_id, name, dept_id
    FROM Students
    WHERE (status = 'active' OR status = 'onleave')
      AND (join_date >= '2023-01-01' OR referral_source = 'scholarship')
  ),
  filtered_courses AS (
    SELECT course_id, course_name
    FROM Courses
    WHERE course_level IN ('400','500')
  ),
  filtered_enrollments AS (
    SELECT enroll_id, student_id, course_id, grade
    FROM Enrollments
    WHERE grade IS NOT NULL AND grade NOT IN ('F','W')
  ),
  flagged_students AS (
    SELECT DISTINCT student_id
    FROM Student_Flags
    WHERE flag IN ('probation','review')
  )
SELECT s.student_id, s.name, d.dept_name, c.course_name, e.grade
FROM filtered_students s
JOIN filtered_enrollments e ON s.student_id = e.student_id
JOIN filtered_courses c ON e.course_id = c.course_id
JOIN Departments d ON s.dept_id = d.dept_id
JOIN flagged_students f ON s.student_id = f.student_id;  


-- Heuristic 2 replace OR
WITH base_students AS (
  SELECT student_id, name, dept_id FROM Students
  WHERE status = 'active' AND (join_date >= '2023-01-01' OR referral_source = 'scholarship')
  UNION
  SELECT student_id, name, dept_id FROM Students
  WHERE status = 'onleave' AND (join_date >= '2023-01-01' OR referral_source = 'scholarship')
)


-- Minimize nested subqueries

WITH base_students AS (
  SELECT student_id, name, dept_id
  FROM Students
  WHERE status = 'active' AND (join_date >= '2023-01-01' OR referral_source = 'scholarship')
  UNION
  SELECT student_id, name, dept_id
  FROM Students
  WHERE status = 'onleave' AND (join_date >= '2023-01-01' OR referral_source = 'scholarship')
),
filtered_courses AS (
  SELECT course_id, course_name
  FROM Courses
  WHERE course_level IN ('400','500')
),
filtered_enrollments AS (
  SELECT student_id, course_id, grade
  FROM Enrollments
  WHERE grade IS NOT NULL AND grade NOT IN ('F','W')
),
flagged_students AS (
  SELECT DISTINCT student_id
  FROM Student_Flags
  WHERE flag IN ('probation','review')
)
SELECT s.student_id, s.name, d.dept_name, c.course_name, e.grade
FROM base_students s
JOIN filtered_enrollments e ON s.student_id = e.student_id
JOIN filtered_courses c ON e.course_id = c.course_id
JOIN Departments d ON s.dept_id = d.dept_id
JOIN flagged_students f ON s.student_id = f.student_id;


-- Comparing
- eduction in rows read from large tables
- change in access type from ALL → range/ref/eq_ref
- elimination of temporary tables or filesorts
- total execution time and CPU/IO breakdown from EXPLAIN ANALYZE





--- nO 5

--- A

SELECT customers.name, orders.date, products.name
FROM order_items        -- 800,000 rows 
JOIN orders ON order_items.order_id = orders.order_id
JOIN customers ON orders.customer_id = customers.id
JOIN products ON order_items.product_id = products.id
WHERE customers.country = 'USA'
AND products.category = 'Electronics';

-- B
SELECT customers.name, orders.date, products.name
FROM customers          -- 50,000 rows 
JOIN orders ON customers.customer_id = orders.customer_id
JOIN order_items ON orders.order_id = order_items.order_id
JOIN products ON order_items.product_id = products.id
WHERE customers.country = 'USA'
AND products.category = 'Electronics';



Query B is faster because it filters first, then joins

