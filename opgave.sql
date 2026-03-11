USE tech_company;

-- 1
SELECT employee_number
FROM employees
WHERE employee_name = 'MARTIN';

-- 2
SELECT employee_name
FROM employees
WHERE salary > 1500;

-- 3
SELECT employee_name
FROM employees
WHERE job_title = 'SALESMAN'
  AND salary > 1300;

-- 4
SELECT employee_name
FROM employees
WHERE job_title <> 'SALESMAN';

-- 5
SELECT employee_name, salary - (salary * 0.10) AS salary_after_deduction
FROM employees
WHERE job_title = 'CLERK';

-- 6
SELECT employee_name
FROM employees
WHERE hire_date < '1981-05-01';

-- 7
SELECT employee_name
FROM employees
ORDER BY salary DESC;

-- 8
SELECT *
FROM departments
ORDER BY office_location;

-- 9
SELECT department_name
FROM departments
WHERE office_location = 'NEW YORK';

-- 10
SELECT employee_name
FROM employees
WHERE employee_name LIKE 'J%'
  AND employee_name LIKE '%S';

-- 11
SELECT employee_name
FROM employees
WHERE job_title = 'MANAGER'
  AND employee_name LIKE 'J%'
  AND employee_name LIKE '%S';

-- 12
SELECT department_number, COUNT(employee_number) AS employee_count
FROM employees
GROUP BY department_number;

-- Aggregate 1
SELECT COUNT(*) AS number_of_employees
FROM employees;

-- Aggregate 2
SELECT SUM(salary) AS sum_of_salaries
FROM employees;

-- Aggregate 3
SELECT AVG(salary) AS avg_salary
FROM employees
WHERE department_number = 20;

-- Aggregate 4
SELECT DISTINCT job_title
FROM employees;

-- Aggregate 5
SELECT department_number, COUNT(*) AS number_of_emp_dep
FROM employees
GROUP BY department_number;

-- Aggregate 6
SELECT department_number, MAX(salary) AS max_salary
FROM employees
GROUP BY department_number
ORDER BY max_salary DESC;

-- Aggregate 7
SELECT SUM(salary + COALESCE(commission, 0)) AS sum_salary_commission
FROM employees;

-- Aggregate 8
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Join 1
SELECT *
FROM employees
INNER JOIN departments
  ON employees.department_number = departments.department_number;

-- Join 2
SELECT employee_name, department_name
FROM employees
INNER JOIN departments
  ON employees.department_number = departments.department_number
ORDER BY employee_name ASC;
