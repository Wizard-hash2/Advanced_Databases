
# SCO304 Advanced Database System Practical Exercise

![Database System Overview](image.png)

## Overview
This repository contains the completed practical exercises for SCO304 Advanced Database System course. The exercises cover fundamental database concepts, query processing, and optimization techniques.

## Exercise 1: Review of Database Fundamentals

### 1. SQL Refresher – Basic Queries
**Database Created:** UniversityDB with tables:
- `Students` (Stud_Id, First_Name, Last_Name, D_O_B)
- `Courses` (cour_id, Course_Name, Dept_name, School)
- `Enrollment` (Enroll_Id, Enrollment)
- `Stud_Enrollemnr_Course` (sec_ID, Stud_Id, Enroll_Id, cour_id)

**Completed Queries:**
- ✅ Selected all students enrolled in course "C103" (Computer Science)
- ✅ Found number of students in each course using GROUP BY
- ✅ Retrieved students not enrolled in any course using subqueries

### 2. JOIN Operations
**Implemented:**
- ✅ INNER JOIN to list students and their registered courses
- ✅ LEFT JOIN to include students without courses

### 3. Transaction and ACID Properties
**Demonstrated:** Bank transfer scenario showing:
- ✅ Deduction from Account A
- ✅ Addition to Account B  
- ✅ Rollback mechanism for failed transactions (atomicity)

## Exercise 2: Query Processing and Optimization

### 1. Logical vs. Physical Query Plan
**Completed:**
- ✅ Generated logical plans using relational algebra (σ, π, ⋈)
- ✅ Compared with physical plans using EXPLAIN FORMAT=JSON

### 2. Cost Estimation
**Performance Analysis:**
- ✅ Created tables with and without indexes
- ✅ Measured execution time differences
- ✅ Demonstrated how indexes improve query performance through:
  - Efficient search algorithms
  - Reduced disk I/O operations
  - Optimized query execution plans

### 3. Heuristic Optimization Techniques
**Applied Optimization Strategies:**
- ✅ **Selection Early:** Applied WHERE conditions before JOINs
- ✅ **OR Replacement:** Converted OR conditions to UNION operations
- ✅ **Subquery Minimization:** Used CTEs to reduce nested subqueries

**Before Optimization:** Complex query with multiple JOINs and OR conditions
**After Optimization:** Restructured using CTEs and early filtering

### 4. Query Efficiency Analysis
**Compared two join strategies:**
- ✅ Query A: Starting from largest table (order_items - 800,000 rows)
- ✅ Query B: Starting from smallest table (customers - 50,000 rows)
- ✅ **Result:** Query B significantly faster due to early filtering

## Key Learning Outcomes

1. **Database Design:** Proper normalization and table relationships
2. **Query Optimization:** Understanding of cost-based and heuristic optimization
3. **Performance Analysis:** Ability to measure and improve query performance
4. **Transaction Management:** Implementation of ACID properties
5. **Index Strategy:** Understanding impact of indexes on query performance

## Technologies Used
- MySQL Database
- SQL Query Language
- Database Performance Analysis Tools

## Files Structure
- `1_SQL.sql` - Complete implementation of all practical exercises
- `README.md` - This documentation
- `image.png` - Database system overview diagram

---
*Completed as part of SCO304 Advanced Database System course practical requirements*