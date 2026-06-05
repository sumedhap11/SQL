SELECT * FROM job
INSERT INTO job(job_name)VALUES('Cowboy')
----------------
SELECT*FROM JOB
---------------
DELETE FROM job
WHERE job_name='Cowboy'
Returning job_id,job_name
----------
SELECT *FROM JOB
-----------------
CREATE TABLE information(
info_id SERIAL PRIMARY KEY,
title VARCHAR(500) NOT NULL,
person VARCHAR(50) NOT NULL UNIQUE
);
----
SELECT*FROM information
ALTER TABLE information
RENAME TO new_info
------
SELECT*FROM information
----
SELECT*FROM new_info
ALTER tABLE new_info
RENAME COLUMN person to people
SELECT*FROM new_info
INSERT INTO new_info(title) Values
('some new title')

-------
ALTER TABLE new_info
ALTER COLUMN people DROP NOT NULL
-------------------
INSERT INTO new_info(title)VALUES

---------------------
SELECT*FROM NEW_INFO
----
SELECT*FROM new_info
---
ALTER TABLE new_info
DROP COLUMN people

SELECT *FROM new_info
---
ALTER TABLE new_info
DROP column people
--
ALTER TABLE new_info
DROP COLUMN IF EXISTS people
----
CREATE TABLE employees(
emp_id SERIAL PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
birthdate DATE CHECK(birthdate>'1900-01-01'),
hire_date Date CHECK (hire_date> birthdate),
salary INTEGER CHECK(salary>0)
);
--
SELECT*FROM employees
--
INSERT INTO employees (first_name,last_name,birthdate,hire_date,salary)
VALUES('Jose','Portilla','1990-11-03','2010-01-01',100);

INSERT INTO employees (first_name,last_name,birthdate,hire_date,salary)
VALUES('Sammy','Smith','1990-11-03','2010-01-01',100);

SELECT *FROM employees





