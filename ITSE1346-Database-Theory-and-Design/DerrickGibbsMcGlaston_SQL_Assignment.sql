-- Q1
SELECT *
FROM locations;

-- Q2
SELECT job_title, min_salary, max_salary,
       (min_salary + max_salary) / 2 AS "Mid Point"
FROM jobs;

-- Q3
SELECT first_name || ' ' || last_name AS employee_name,
       job_id, salary * 12 AS annual_salary
FROM employees
WHERE department_id = 60;

-- Q4
SELECT DISTINCT location_id
FROM departments;

-- Q5
SELECT last_name, salary
FROM employees
WHERE department_id = 50 AND salary > 3000;

-- Q6
SELECT last_name, hire_date
FROM employees
WHERE TRUNC(hire_date) BETWEEN DATE '1997-01-01' AND DATE '1998-12-31';

-- Q7
SELECT last_name, job_id
FROM employees
WHERE LOWER(last_name) LIKE '%s';

-- Q8
SELECT last_name, salary, commission_pct
FROM employees
WHERE commission_pct IS NULL AND salary > 10000;

-- Q9
SELECT last_name, job_id, salary
FROM employees
WHERE job_id IN ('AC_MGR', 'AD_ASST', 'MK_REP');

-- Q10
SELECT last_name, department_id, hire_date
FROM employees
WHERE department_id IN (20, 80)
ORDER BY hire_date DESC;

-- Q11
SELECT last_name, salary
FROM employees
ORDER BY salary, last_name
FETCH FIRST 3 ROWS ONLY;

-- Q12
SELECT last_name, LOWER(email) AS email_lower,
       LENGTH(last_name) AS name_length,
       UPPER(SUBSTR(last_name, 1, 3)) AS code
FROM employees
WHERE department_id = 50;

-- Q13
SELECT last_name,
       TO_CHAR(hire_date, 'FMMonth DD, YYYY', 'NLS_DATE_LANGUAGE=English') AS hired,
       TO_CHAR(salary, 'FM$999,990.00') AS pay
FROM employees
WHERE department_id IN (90, 110);

-- Q14
SELECT last_name, commission_pct,
       ROUND(salary * 12 * (1 + NVL(commission_pct, 0))) AS annual_pay,
       CASE
           WHEN commission_pct >= 0.25 THEN 'High commission'
           ELSE 'Standard'
       END AS commission_level
FROM employees
WHERE job_id = 'SA_REP';

-- Q15
SELECT job_id, COUNT(*) AS employees, ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY job_id
ORDER BY employees DESC, job_id;

-- Q16
SELECT department_id, COUNT(*) AS employees, MIN(salary) AS lowest_salary
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) > 2
ORDER BY department_id;

-- Q17
SELECT region_id, COUNT(*) AS countries
FROM wf_countries
GROUP BY region_id
HAVING COUNT(*) > 20
ORDER BY countries DESC;

-- Q18
CREATE TABLE training_course (
    course_code VARCHAR2(10 CHAR),
    title VARCHAR2(60 CHAR) CONSTRAINT tc_title_nn NOT NULL,
    hours NUMBER(3),
    cost NUMBER(7, 2) DEFAULT 0,
    department_id NUMBER(4),
    CONSTRAINT tc_code_pk PRIMARY KEY (course_code),
    CONSTRAINT tc_title_uk UNIQUE (title),
    CONSTRAINT tc_hours_ck CHECK (hours BETWEEN 1 AND 200),
    CONSTRAINT tc_cost_ck CHECK (cost >= 0),
    CONSTRAINT tc_department_id_fk FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
);

-- Q19
CREATE TABLE training_enrollment (
    enrollment_id NUMBER GENERATED ALWAYS AS IDENTITY,
    course_code VARCHAR2(10 CHAR) CONSTRAINT te_course_code_nn NOT NULL,
    employee_id NUMBER(6) CONSTRAINT te_employee_id_nn NOT NULL,
    enroll_date DATE DEFAULT SYSDATE,
    status VARCHAR2(10 CHAR) DEFAULT 'Enrolled',
    CONSTRAINT te_enrollment_id_pk PRIMARY KEY (enrollment_id),
    CONSTRAINT te_course_code_fk FOREIGN KEY (course_code)
        REFERENCES training_course (course_code),
    CONSTRAINT te_employee_id_fk FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id),
    CONSTRAINT te_status_ck CHECK (status IN ('Enrolled', 'Completed', 'Dropped')),
    CONSTRAINT te_employee_course_uk UNIQUE (employee_id, course_code)
);

-- Q20
ALTER TABLE training_course ADD (instructor_name VARCHAR2(40 CHAR));

-- Q20
ALTER TABLE training_course MODIFY (title VARCHAR2(80 CHAR));

-- Q20
DESC training_course;

-- Q21
INSERT INTO training_course (course_code, title, hours, cost, department_id)
VALUES ('SQL101', 'Oracle SQL Basics', 16, 450, 60);

-- Q21
INSERT INTO training_course (course_code, title, hours, cost, department_id)
VALUES ('XLS200', 'Advanced Excel', 8, 200, 110);

-- Q21
INSERT INTO training_course (course_code, title, hours, department_id)
VALUES ('LEAD300', 'Leadership Skills', 12, 90);

-- Q22
INSERT INTO training_enrollment (employee_id, course_code)
VALUES (107, 'SQL101');

-- Q22
INSERT INTO training_enrollment (employee_id, course_code, enroll_date)
VALUES (104, 'SQL101', DATE '2026-11-02');

-- Q22
INSERT INTO training_enrollment (employee_id, course_code)
VALUES (206, 'XLS200');

-- Q22
INSERT INTO training_enrollment (employee_id, course_code)
VALUES (101, 'LEAD300');

-- Q22
INSERT INTO training_enrollment (employee_id, course_code)
VALUES (102, 'LEAD300');

-- Q23
INSERT INTO training_enrollment (employee_id, course_code)
SELECT employee_id, 'LEAD300'
FROM employees
WHERE department_id = 50;

-- Q24
SELECT employee_id, course_code, status
FROM training_enrollment
WHERE employee_id = 104 AND course_code = 'SQL101';

-- Q24
UPDATE training_enrollment
SET status = 'Completed'
WHERE employee_id = 104 AND course_code = 'SQL101';

-- Q24
SELECT course_code, hours, cost
FROM training_course
WHERE hours > 10;

-- Q24
UPDATE training_course
SET cost = cost * 1.10
WHERE hours > 10;

-- Q25
DELETE FROM training_enrollment
WHERE employee_id = 206 AND course_code = 'XLS200';

-- Q25
DELETE FROM training_course
WHERE course_code = 'SQL101';

-- Q26
SELECT course_code, status, COUNT(*) AS employees
FROM training_enrollment
GROUP BY course_code, status
ORDER BY course_code, status;

-- Q26
SELECT course_code, title, hours, cost, department_id
FROM training_course
ORDER BY course_code;
