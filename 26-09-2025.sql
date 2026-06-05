SHOW Timezone

CREATE TABLE Timezones(
ts TIMESTAMP WITHOUT TIME ZONE,
tz TIMESTAMP WITH TIME ZONE
)
----
INSERT INTO TIMEZONES VALUES(
TIMESTAMP WITHOUT TIME ZONE '2023-03-07 10:50'
TIMESTAMP WITH TIME ZONE '2023-03-07 10:50'
)
---
SELECT TO_CHAR(CURRENT_DATE,'DD/MM/YY')
-----
SELECT TO_CHAR(CURRENT_DATE,'DDD')
------
SELECT TO_CHAR(CURRENT_DATE,'WW')
-----
SELECT AGE(date'1800-01-01')
--
SELECT AGE(date'1992/11/13',date'1800/01/01')
---
select extract (day from date'1992/11/13')as day
---
select extract(month from date'1992/11/13')as month
--
select extract(year from date'1992/11/13')as year
--
select date_trunc('year',date'1992/11/13')
--
select age(birth_date),*from employees
where(
extract (year from age(birth_date)))>60;

)
---
select count(birth_date)from employees
where birth_date
--
select count(emp_no)from employees
where extract (month from hire_date)=2;
----
select count(emp_no)from employees
where extract (month from birth_date)=11;
--
select max(age(birth_date))from employees
--




