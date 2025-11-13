CREATE DATABASE employee;
USE employee;

CREATE TABLE departments(
	department_id INT,
    department_name VARCHAR(100)
    );
    
    CREATE TABLE location(
    location_id INT,
    location VARCHAR(30)
    );
    
    CREATE TABLE employees(
    employee_id INT,
    employee_name VARCHAR(50),
    gender ENUM ('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    salary DECIMAL(10,2)
    );
    
    ALTER TABLE employees
    ADD COLUMN email VARCHAR(50);
    
   
   ALTER TABLE employees
   MODIFY COLUMN designation VARCHAR(50);
    
   ALTER TABLE employees
   DROP COLUMN age;
   
   ALTER TABLE employees
   RENAME COLUMN hire_date to date_of_joining;
   
   RENAME TABLE departments to departments_info,location to locations;
   
  TRUNCATE TABLE employees; 
  
	DROP TABLE employees;
    DROP DATABASE employee;