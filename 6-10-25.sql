SELECT*FROM employees
WHERE first_name ILIKE 'K%'
ORDER BY hire_date;
----------
SELECT dept_no,COUNT(emp_no)
FROM dept_emp
----------
SELECT dept_no,emp_no
FROM dept_emp
GROUP BY dept_no
---------
SELECT dept_no,emp_no
FROM dept_emp
GROUP BY dept_no,emp_no
ORDER BY dept_no
----------
SELECT dept_no,count(emp_no)
FROM dept_emp
GROUP BY dept_no
----------
SELECT emp_no,salary from_date
FROM salaries
--------
SELECT emp_no,MAX(from_date)
FROM salaries
GROUP BY emp_no
--------
SELECT emp_no,MAX(from_date)
FROM salaries
GROUP BY emp_no,from_date
---------
SELECT emp_no,MAX(from_date),MAX(salary)
FROM salaries
GROUP BY emp_no,from_date
---------
SELECT hire_date,COUNT(emp_no) as "amount"
FROM employees
GROUP BY hire_date
ORDER BY "amount" DESC;
---------
SELECT e.emp_no,count(t.title)as "amount of tiles"
FROM employees as e
JOIN titles as t USING(emp_no)
WHERE EXTRACT(YEAR FROM e.hire_date)>1991
GROUP BY e.emp_no
ORDER BY e.emp_no;
------------
SELECT e.emp_no,de.from_date,de.to_date
FROM employees as e
JOIN dept_emp AS de USING(emp_no)
WHERE de.dept_no='d005'
GROUP BY e.emp_no,de.from_date,de.to_date
ORDER BY e.emp_no
----------
SELECT DISTINCT e.emp_no,de.from_date,de.to_date
FROM employees as e
JOIN dept_emp as de USING(emp_no)
WHERE de.dept_no='d005'
ORDER by e.emp_no,de.to_date;
-------------
SELECT e.emp_no,count(t.title)as"amount of titles"
FROM employees as e
JOIN titles as t USING(emp_no)
WHERE extract (year from e.hire_date)>1991
GROUP BY e.emp_no
HAVING count(t.title)>2
ORDER BY e.emp_no
-------------
SELECT e.emp_no,count(s.from_date)as"amount of raises"
FROM employees as e
JOIN salaries as s USING(emp_no)
JOIN dept_emp as de USING (emp_no)
WHERE de.dept_no='d005'
GROUP BY e.emp_no
HAVING count(s.from_date)>15
ORDER BY e.emp_no;
--------
SELECT d.dept_name,count(e.emp_no) as"# of employees"
FROM employees as e
INNER JOIN dept_emp as de on de.emp_no=e.emp_no
INNER JOIN departments as d on de.dept_no=d.dept_no
GROUP BY d.dept_name
ORDER BY dept_name
---------




SELECT e.emp_no,count(de.dept_no) as"worked for # departments"
FROM employees as e
JOIN dept_emp as deusing(emp_no)
GROUP BY e.emp_no
HAVING count(de.dept_no)>1
ORDER BY e.emp_no;
------
SELECT d.dept_name,COUNT(e.emp_no) as"# of wmployees"
FROM employees as e
INNER JOIN dept_emp as de on de.emp_no
----





























