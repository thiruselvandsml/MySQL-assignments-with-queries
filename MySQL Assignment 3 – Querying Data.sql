drop database if exists employee;
CREATE DATABASE  employee;
USE employee;

CREATE TABLE locations(
location_id INT PRIMARY KEY,
location VARCHAR(50)
);

CREATE TABLE departments(
department_id INT PRIMARY KEY,
department_name VARCHAR(50)
);


CREATE TABLE employees(
employee_id INT PRIMARY KEY ,
employee_name VARCHAR(50) NOT NULL,
gender ENUM('M','F'),
age INT CHECK(age>= 18),
hire_date DATE DEFAULT (CURRENT_DATE),
designation VARCHAR(100),
department_id INT,
location_id INT,
salary DECIMAL(10,2),
FOREIGN KEY (department_id) REFERENCES departments(department_id),
FOREIGN KEY (location_id) REFERENCES locations(location_id)
);
 
 INSERT INTO locations (location_id, location) VALUES
 (1,'Chennai'),
 (2,'Bangalore'),
 (3,'Hyderabad'),
 (4,'Pune');
 
 INSERT INTO departments (department_id,department_name) VALUES
 (1,'Software Developer'),
 (2,'Marketing'),
 (3,'Data Science'),
 (4,'Human Resource'),
 (5,'Product Management'),
 (6,'Content Creation'),
 (7,'Finance'),
 (8,'Design'),
 (9,'Research Development'),
 (10,'Customer Support'),
 (11,'Business Development'),
 (12,'Business Development'),
 (13,'IT'),
 (14,'Operations');

INSERT INTO  employees(employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05',NULL,8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);
 
-- 1. Write a query to retrieve distinct salaries from the Employees table.
SELECT DISTINCT salary from employees;

-- 2. Provide aliases for the "age" and "salary" columns as "Employee_Age" and "Employee_Salary", respectively.
SELECT age AS employee_age, salary AS employee_salary FROM employees;

-- 3.	Where Clause & Operators (Arithmetic, Comparison, Logical):
-- *Calculate the net salary per employee by adding a 10% bonus.
SELECT employee_id, employee_name,salary,salary *1.1 net_salary from employees;

-- Retrieve employees with a salary greater than ₹50000 and hired before 2016-01-01.
 SELECT * from employees 
 WHERE salary> 50000 AND hire_date <'2016-01-01';
 
 -- List employees who are Data Analyst or Data Scientist.
  SELECT * FROM employees 
 WHERE designation IN ('Data Analyst','Data Scientist');
 
-- 4. Other operators
 -- *Find the employee whose designation is missing and fill it with "Data Scientist".
 SELECT * FROM employees;
 SET SQL_SAFE_UPDATES=0;
 UPDATE employees
 SET designation ='Data Scientist'
 Where designation IS NULL;
 
 -- *List employees whose department_id is either 1, 3, 4, 9, or 12.
 SELECT * FROM employees
 WHERE department_id in(1,3,4,9,12);
 
 -- *Identify employees whose salary is not between 50000 and 80000.
 SELECT * FROM employees
 WHERE salary NOT BETWEEN '50000' AND '80000';
 
 -- Find employees whose name starts with a vowel.
 select * from employees
 WHERE employee_name  REGEXP '^[AEIOU]';
 
 -- Display the employee names that have 'sh' as the second and third characters.
SELECT * FROM employees
WHERE employee_name LIKE '_sh%';

-- Sorting and Grouping Data:
-- List employees hired after January 1, 2019, ordered by hire date.
SELECT * FROM Employees
WHERE hire_date > '2019-01-01'
ORDER BY hire_date;

-- Find employees sorted by department ID in ascending order and salary in descending order.
SELECT * FROM employees
ORDER BY department_id ASC , salary DESC;

-- LIMIT:
-- Retrieve the top 10 highest paid employees from the Employees table.
SELECT * FROM employees
ORDER BY salary DESC LIMIT 10;

-- Display the first 5 employees hired in the year 2018.
SELECT * FROM employees
WHERE YEAR (hire_date) ='2018'
ORDER BY hire_date LIMIT 5;

-- Aggregate Functions:
-- Calculate the sum of all salaries in the Finance department.
SELECT * from departments;
SELECT * FROM employees;
SELECT SUM(salary) total_salary from employees
WHERE department_id =7;

-- Find the minimum age among all employees.
SELECT min(age) minimum_age from employees;

-- GROUP BY:
-- List the maximum salary for each location.
select * from employees;
SELECT location_id,MAX(salary) maximum_salary 
FROM employees
GROUP BY location_id;

-- Calculate the average salary for each designation containing the word 'Analyst'
SELECT designation, AVG(salary) average_salary 
FROM employees
WHERE designation LIKE '%analyst%'
GROUP BY designation;

-- HAVING:
-- Find departments with less than 3 employees.
select department_id, COUNT(*) employees_count from employees
GROUP BY department_id
HAVING employees_count <3;

-- Find locations with female employees whose average age is below 30.
SELECT  location_id, AVG(age) AS female_avg_age
FROM employees
WHERE gender ='F'
GROUP BY  location_id
HAVING female_avg_age <30;
