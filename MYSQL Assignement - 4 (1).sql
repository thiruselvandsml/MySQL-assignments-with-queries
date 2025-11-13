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
 
 SELECT * FROM departments;
 SELECT * FROM employees;
 SELECT * FROM locations;

-- INNER JOIN
-- List employee names, their designation, and department names where employees are assigned to a department.
SELECT * from employees;
SELECT * from departments;

SELECT employee_name,department_name,designation
from employees as e
INNER JOIN departments AS d 
ON e.department_id = d.department_id;

-- LEFT JOIN
-- List all departments along with the total number of employees in each department, including departments with no employees.
SELECT d.department_name, count(e.employee_id) total_employees 
from departments AS d
LEFT JOIN employees AS e 
ON d.department_id = e.department_id
GROUP BY department_name;

-- Right Join:
-- Display all locations along with the names of employees assigned to each location.  If no employees are assigned to a location, display NULL for employee name.
SELECT l.location, e.employee_name
from employees AS e
RIGHT JOIN locations AS l
ON l.location_id = e.location_id;

-- Functions:
-- 1. Built-in Numeric Functions:
-- Find the average age of employees, rounded off to the nearest integer.
SELECT round(avg(age)) average_age FROM employees;

--  Retrieve all employee records including a bonus column, calculated as the square root of their salary rounded up to the nearest larger integer.
SELECT *, CEIL(SQRT(salary)) AS bonus from employees;

-- 2. Built-in String Functions:
--  Extract the first three characters from the location names.
SELECT location, left(location,3) AS trim_location from locations;

-- Concatenate employee names with their designations separated by a hyphen.
SELECT CONCAT(employee_name,' - ',designation) employee_details from employees;

-- Built-in Date Time Functions:
-- Extract the year from the hire date of all employees.
 SELECT employee_name,year(hire_date) hire_year from employees;
 
 -- Calculate the number of days between the hire date and the current date for each employee.
 SELECT employee_name, hire_date, curdate() as currentdate, datediff(curdate(),hire_date) as days_in_hired from employees;
 
-- Format the hire date of employees to display in 'DD-MM-YYYY' format.
SELECT employee_name, DATE_FORMAT(hire_date, '%d,%m-%Y') AS formatted_hire_date FROM employees;

-- Find the 'employment_confirmation' date of each employee which is 3 months from their hire_date.
SELECT employee_name, hire_date, DATE_ADD(hire_date, INTERVAL 3 MONTH) employment_confirmation_date FROM employees;

-- 4. User-defined Functions:
-- Define a function to retrieve the employee count by location name. Find the employee count for the cities Bangalore and Hyderabad..

SELECT COUNT(*) AS employee_count FROM employees,location where location = 'bangalore';
SELECT COUNT(*) AS employee_count FROM employees,location where location = 'hyderabad';
DROP FUNCTION IF EXISTS get_employee_count_by_location;

DELIMITER //

CREATE FUNCTION get_employee_count_by_location(loc_name VARCHAR(100))
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE emp_count INT;

    SELECT COUNT(*) INTO emp_count
    FROM employees e
    JOIN locations l ON e.location_id = l.location_id
    WHERE l.location = loc_name;

    RETURN emp_count;
END //

DELIMITER ;

SELECT get_employee_count_by_location('Bangalore') AS employee_count;
SELECT get_employee_count_by_location('Hyderabad') AS employee_count;
