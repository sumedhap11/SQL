SHOW TIMEZONE
--------------
CREATE TABLE TIMEZONES(
ts TIMESTAMP WITHOUT TIME ZONE,
tz TIMESTAMP with TIME ZONE
)
-------------------
INSERT INTO TIMEZONES VALUES(
TIMESTAMP WITHOUT TIME ZONE '2023-03-07 10:50',
TIMESTAMP WITH TIME ZONE '2023-03-07 10:50'
)
----------------------
SELECT * FROM TIMEZONES
----------------
SELECT now()::date;
SELECT CURRENT_DATE
-----------------
SELECT To_CHAR(CURRENT_DATE,'dd/mm/yy')
---------------------
SELECT To_CHAR(CURRENT_DATE,'DOD')
-----------
SELECT To_CHAR(CURRENT_DATE,'ww')
------------------
SELECT AGE(date'1800-01-01')
------------------------
SELECT AGE(date'1992/11/13',date '1800/01/01')
-------------------
SELECT EXTRACT(DAY FROM date'1992/11/13')AS DAY
----------------------
SELECT EXTRACT (MONTH FROM date'1992/11/13')AS MONTH
----------------------
SELECT EXTRACT(YEAR FROM date'1992/11/13')AS YEAR
-----------------------
SELECT date_trunc ('year',date '1992/11/13')
-----------------------
--get me all employees above60
SELECT AGE(birth_date), * FROM employees
WHERE(
EXTRACT(YEAR FROM AGE(birth_date))
)>60;
-----------------------------
--How many employees were hier in february?
SELECT COUNT(emp_no)FROM employees
WHERE EXTRACT(MONTH FROM hire_date)=2;
---------------------
--how many emp were born in november?
SELECT COUNT(emp_no) FROM employees
WHERE EXTRACT(MONTH FROM birth_date)=11;
-----------------------
--who is the oldest emp?
SELECT MAX(AGE(birth_date))FROM employees;
-------------------------