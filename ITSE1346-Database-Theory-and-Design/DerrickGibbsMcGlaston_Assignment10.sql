-- Q1
SELECT department_name, department_id, location_id
FROM departments;

-- Q2
SELECT DISTINCT job_id
FROM employees;

-- Q3
SELECT job_title, max_salary - min_salary AS "Salary Range",
       max_salary * 1.05 AS "New Maximum"
FROM jobs;

-- Q4
SELECT last_name || ', ' || first_name AS "Employee", salary,
       (salary + 100) * 12 AS "New Annual Salary"
FROM employees;

-- Q5
SELECT last_name, salary, commission_pct
FROM employees
WHERE department_id = 80 AND salary >= 10000;

-- Q6
SELECT last_name, job_id, salary
FROM employees
WHERE job_id = 'ST_CLERK' OR salary > 15000;

-- Q7
SELECT last_name, department_id, salary
FROM employees
WHERE department_id <> 50 AND salary < 7000;

-- Q8 (Query A)
SELECT last_name, job_id, salary
FROM employees
WHERE job_id = 'SA_REP'
OR job_id = 'IT_PROG' AND salary > 8000;

-- Q8 (Query B)
SELECT last_name, job_id, salary
FROM employees
WHERE (job_id = 'SA_REP' OR job_id = 'IT_PROG')
AND salary > 8000;

-- Q9
SELECT last_name, salary
FROM employees
WHERE salary BETWEEN 6000 AND 9000;

-- Q10
SELECT last_name, manager_id, department_id
FROM employees
WHERE manager_id IN (100, 101);

-- Q11
SELECT first_name, last_name
FROM employees
WHERE LOWER(last_name) LIKE '_a%';

-- Q12
SELECT last_name, job_id
FROM employees
WHERE job_id LIKE '%MAN';

-- Q13 (1)
SELECT department_id, department_name
FROM departments
WHERE manager_id IS NULL;

-- Q13 (2)
SELECT last_name, salary, commission_pct,
       salary * commission_pct AS monthly_commission
FROM employees
WHERE commission_pct IS NOT NULL;

-- Q14
SELECT department_id, last_name, salary
FROM employees
WHERE department_id IN (50, 60)
ORDER BY department_id, salary DESC;

-- Q15
SELECT last_name, salary * 12 AS annual_salary
FROM employees
ORDER BY annual_salary DESC, last_name
FETCH FIRST 5 ROWS ONLY;

-- Q16
SELECT last_name, hire_date
FROM employees
ORDER BY hire_date, last_name
OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;

-- Q17
SELECT COUNT(*) AS employees, MIN(salary) AS lowest,
       MAX(salary) AS highest, SUM(salary) AS total_payroll,
       ROUND(AVG(salary), 2) AS average
FROM employees;

-- Q18
SELECT COUNT(*) AS all_rows, COUNT(commission_pct) AS with_commission,
       COUNT(DISTINCT department_id) AS departments
FROM employees;

-- Q19
SELECT AVG(commission_pct) AS avg_ignore_nulls,
       AVG(NVL(commission_pct, 0)) AS avg_all_employees
FROM employees;

-- Q20
SELECT department_id, COUNT(*) AS employees, SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
ORDER BY department_id;

-- Q21
SELECT department_id, job_id, COUNT(*) AS employees,
       ROUND(AVG(salary)) AS avg_salary
FROM employees
WHERE department_id IN (50, 80)
GROUP BY department_id, job_id
ORDER BY department_id, job_id;

-- Q22
SELECT job_id, MAX(salary) AS top_salary
FROM employees
WHERE job_id <> 'AD_PRES'
GROUP BY job_id
HAVING MAX(salary) > 10000
ORDER BY top_salary DESC;

-- Q23
SELECT e.last_name, e.department_id, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY e.last_name;

-- Q24
SELECT e.last_name, d.department_name, l.city
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l ON d.location_id = l.location_id
WHERE l.city = 'Seattle'
ORDER BY d.department_name, e.last_name;

-- Q25
SELECT d.department_name, COUNT(e.employee_id) AS employees,
       ROUND(AVG(e.salary)) AS avg_salary
FROM departments d
JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) > 2
ORDER BY employees DESC, d.department_name;

-- Q26
SELECT d.department_name, COUNT(e.employee_id) AS employees
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY employees, d.department_name;

-- Q27
SELECT e.last_name AS employee, m.last_name AS manager
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id
WHERE e.department_id IN (60, 90)
ORDER BY manager, employee;
