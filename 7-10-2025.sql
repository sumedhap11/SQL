select null as "prod_id",sum(ol.quantity)
from orderlines as ol
----------------------
SELECT prod_id AS"prod_id",sum(ol.quantity)
FROM orderlines as ol
GROUP BY prod_id
ORDER BY prod_id DESC
---------------------------------------
select null as "prod_id",sum(ol.quantity)
from orderlines as ol

UNION

SELECT prod_id AS"prod_id",sum(ol.quantity)
FROM orderlines as ol
GROUP BY prod_id
ORDER BY prod_id DESC
-------------------------------------
SELECT NULL AS"prod_id" SUM(ol.quantity)
from orderlines as ol

union all
SELECT prod_id AS"prod_id" SUM(ol.quantity)
FROM orderlines as ol
GROUP BY prod_id
ORDER BY prod_id DESC
------------------------
SELECT d.dept_name,ROUND(avg(salary))
from salaries
join dept_emp as de using(emp_no)
join departments as d using(dept_no)
group by dept_no,dept_name;
-------------------------------
SELECT MAX(salary)FROM salaries
---------------------------------
select*,
MAX (salary)
FROM salaries
-----------------------
SELECT*,
MAX(salary) OVER()
FROM salaries
-----------------------
SELECT*,MAX(salary ) OVER()
FROM salaries
LIMIT 100
------------------------
SELECT*,MAX(salary) OVER()
FROM salaries
WHERE salary<70000
------------------------------
SELECT*,AVG(salary) OVER()
FROM salaries
-----------------------------
SELECT*,d.dept_name,AVG(salary) OVER()
FROM salaries
JOIN dept_emp as de using (emp_no)
join departments as d using (dept_no)
------------------------------------------
SELECT *, d.dept_name, AVG(salary) OVER( 
PARTITION BY d.dept_name)
FROM salaries
JOIN dept_emp as de using (emp_no)
JOIN departments as d using (dept_no)

----------------------------------


































