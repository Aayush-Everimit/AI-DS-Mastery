/* ============================================================================
   SQL MASTER PRACTICE: BASICS, CONSTRAINTS & JOINS
   Database: sql_remaster
   Contents:
     PART 1: Databases, Data Types, Basic Filtering, Constraints & Foreign Keys
     PART 2: SQL Joins (INNER, LEFT, Anti-Joins, GROUP BY, SELF & Multi-Table)
   ============================================================================ */

CREATE DATABASE IF NOT EXISTS sql_remaster;
USE sql_remaster;


/* ============================================================================
   PART 1: SQL BASICS, DATA TYPES, CONSTRAINTS & FOREIGN KEYS
   ============================================================================ */

-- ----------------------------------------------------------------------------
-- 1.1 Creating Tables with Common Data Types & Inserting Records
-- Note: MySQL stores BOOLEAN as TINYINT(1) (1 = TRUE, 0 = FALSE).
--       DATETIME format is strictly 'YYYY-MM-DD HH:MM:SS'.
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
                           emp_id INT,
                           name VARCHAR(50),
                           salary FLOAT,
                           joining DATETIME,
                           is_active BOOLEAN
);

INSERT INTO employees VALUES
                          (101, 'Aarav Sharma', 75000.50, '2024-03-15 09:30:00', TRUE),
                          (102, 'Priya Verma', 82500.00, '2023-11-01 10:00:00', TRUE),
                          (103, 'Rohan Gupta', 60000.75, '2025-01-20 09:15:00', FALSE),
                          (104, 'Ananya Singh', 91000.00, '2022-07-10 11:30:00', TRUE);

-- Basic Filtering & NULL Checks
-- Note: Always use 'IS NULL' / 'IS NOT NULL' (never '= NULL') to check missing values.
SELECT * FROM employees;
SELECT * FROM employees WHERE emp_id = 101;
SELECT * FROM employees WHERE emp_id IS NULL;


-- ----------------------------------------------------------------------------
-- 1.2 NOT NULL Constraint & Fixed-Length CHAR vs Variable VARCHAR
-- Note: NOT NULL prevents inserting rows without a value for that column.
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS students;

CREATE TABLE students (
                          id INT,
                          name CHAR(10) NOT NULL
);

INSERT INTO students VALUES
                         (1, 'ram'),
                         (2, 'mohan'),
                         (3, 'shyam');

SELECT * FROM students;


-- ----------------------------------------------------------------------------
-- 1.3 PRIMARY KEY & FOREIGN KEY Constraints (Referential Integrity)
-- Note: A FOREIGN KEY links a child table (employee3) to a parent table
--       (department) so invalid department IDs cannot be inserted.
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS employee3;
DROP TABLE IF EXISTS department;

CREATE TABLE department (
                            department_id INT PRIMARY KEY,
                            department_name VARCHAR(50)
);

CREATE TABLE employee3 (
                           employee_id INT PRIMARY KEY,
                           name VARCHAR(50),
                           department_id INT,
                           FOREIGN KEY (department_id) REFERENCES department(department_id)
);


/* ============================================================================
   PART 2: SQL JOINS PRACTICE (EASY TO HARD Q&A)
   ============================================================================ */

-- ----------------------------------------------------------------------------
-- 2.1 Schema & Dummy Data Setup for Joins
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- Table 1: Departments (Includes 'Finance' with 0 employees to test LEFT/RIGHT joins)
CREATE TABLE departments (
                             dept_id INT PRIMARY KEY,
                             dept_name VARCHAR(50),
                             location VARCHAR(50)
);

INSERT INTO departments VALUES
                            (10, 'Engineering', 'Bengaluru'),
                            (20, 'Marketing', 'Mumbai'),
                            (30, 'HR', 'Delhi'),
                            (40, 'Finance', 'Hyderabad');

-- Table 2: Employees (Includes manager_id for Self Joins and a NULL dept_id for Kabir)
CREATE TABLE employees (
                           emp_id INT PRIMARY KEY,
                           name VARCHAR(50),
                           dept_id INT,
                           manager_id INT,
                           salary FLOAT
);

INSERT INTO employees VALUES
                          (101, 'Aarav Sharma', 10, NULL, 95000),  -- Top-level manager (no manager_id)
                          (102, 'Priya Verma', 10, 101, 78000),    -- Reports to Aarav
                          (103, 'Rohan Gupta', 20, 101, 65000),    -- Reports to Aarav
                          (104, 'Ananya Singh', 30, 103, 60000),   -- Reports to Rohan
                          (105, 'Kabir Das', NULL, 102, 55000);    -- Unassigned department (dept_id IS NULL)

-- Table 3: Projects (Includes an unassigned project 'Security Audit' with NULL emp_id)
CREATE TABLE projects (
                          proj_id INT PRIMARY KEY,
                          proj_name VARCHAR(50),
                          emp_id INT,
                          budget FLOAT
);

INSERT INTO projects VALUES
                         (501, 'Cloud Migration', 102, 120000),
                         (502, 'Brand Relaunch', 103, 85000),
                         (503, 'AI Chatbot', 102, 150000),
                         (504, 'Security Audit', NULL, 50000);


-- ----------------------------------------------------------------------------
-- LEVEL 1: EASY (BASIC INNER & LEFT JOINS)
-- ----------------------------------------------------------------------------

-- Q1: Basic Match
-- List each employee's name along with their department name and location
-- (only for employees assigned to a department).
-- Note: INNER JOIN returns only matching rows from both tables (excludes Kabir & Finance).
SELECT
    e.name,
    d.dept_name,
    d.location
FROM employees e
         INNER JOIN departments d ON e.dept_id = d.dept_id;


-- Q2: All Employees
-- Show ALL employees (name and salary) and their department name (NULL if unassigned).
-- Note: LEFT JOIN preserves all records from the left table (employees).
SELECT
    e.name,
    e.salary,
    d.dept_name
FROM employees e
         LEFT JOIN departments d ON e.dept_id = d.dept_id;


-- Q3: All Projects
-- List ALL projects (proj_name and budget) along with the assigned employee's name.
-- Note: Keeps 'Security Audit' even though its emp_id is NULL.
SELECT
    p.proj_name,
    p.budget,
    e.name AS assigned_employee
FROM projects p
         LEFT JOIN employees e ON p.emp_id = e.emp_id;


-- ----------------------------------------------------------------------------
-- LEVEL 2: MEDIUM (ANTI-JOINS & AGGREGATIONS WITH GROUP BY)
-- ----------------------------------------------------------------------------

-- Q4: Empty Departments (Anti-Join Pattern)
-- Find the name of any department that currently has zero employees.
-- Note: LEFT JOIN + WHERE right_table.key IS NULL isolates unmatched rows.
SELECT
    d.dept_name
FROM departments d
         LEFT JOIN employees e ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;


-- Q5: Unassigned Work (Anti-Join Pattern)
-- Find the name of any project that has no employee assigned to it.
SELECT
    p.proj_name
FROM projects p
         LEFT JOIN employees e ON p.emp_id = e.emp_id
WHERE e.emp_id IS NULL;


-- Q6: Employee Count per Department
-- Show every department name (including 0-employee departments) and total employees.
-- Note: Use COUNT(e.emp_id) instead of COUNT(*) so NULL rows count as 0 instead of 1.
-- Grouping by both dept_id and dept_name prevents merging different departments with the same name.
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS employee_count
FROM departments d
         LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name;


-- Q7: Total Project Budget per Employee
-- List each employee's name and total budget of assigned projects (0 if none).
-- Note: COALESCE(SUM(...), 0) converts NULL sums for employees without projects into 0.
SELECT
    e.name,
    COALESCE(SUM(p.budget), 0) AS total_budget
FROM employees e
         LEFT JOIN projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id, e.name;


-- ----------------------------------------------------------------------------
-- LEVEL 3: HARD (SELF JOINS & MULTI-TABLE JOINS)
-- ----------------------------------------------------------------------------

-- Q8: Manager Lookup (Self Join)
-- Display each employee's name alongside their manager's name (keep top-level managers).
-- Note: Treat 'e' as the worker and 'm' as the manager lookup directory:
--       Worker's manager_id = Manager's emp_id.
SELECT
    e.name AS employee_name,
    m.name AS manager_name
FROM employees e
         LEFT JOIN employees m ON e.manager_id = m.emp_id;


-- Q9: 3-Table Join
-- List proj_name, assigned employee's name, and dept_name ONLY for employees in 'Bengaluru'.
-- Note: Chaining INNER JOINs links projects -> employees -> departments cleanly.
SELECT
    p.proj_name,
    e.name AS employee_name,
    d.dept_name
FROM projects p
         INNER JOIN employees e ON p.emp_id = e.emp_id
         INNER JOIN departments d ON e.dept_id = d.dept_id
WHERE d.location = 'Bengaluru';


-- Q10: Salary Comparison (Self Join + Filter)
-- Find employees who earn more than their direct manager, showing both salaries.
-- Note: INNER JOIN automatically excludes top-level managers who have no boss.
SELECT
    e.name AS employee_name,
    e.salary AS employee_salary,
    m.salary AS manager_salary
FROM employees e
         INNER JOIN employees m ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;

-- Optional Test Case for Q10: Update Kabir's salary above Priya's (78,000) to verify output
UPDATE employees SET salary = 80000 WHERE emp_id = 105;

SELECT
    e.name AS employee_name,
    e.salary AS employee_salary,
    m.salary AS manager_salary
FROM employees e
         INNER JOIN employees m ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;
