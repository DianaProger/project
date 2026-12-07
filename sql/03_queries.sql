-- 1. Активные сотрудники с зарплатой выше 6000, отсортированные от самой высокой к самой низкой
SELECT employee_id, full_name, salary, hire_date
FROM employees
WHERE termination_date IS NULL AND salary > 6000
ORDER BY salary DESC;

-- 2. Количество сотрудников и средняя зарплата по department_id
SELECT department_id, COUNT(*) AS employee_count, ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY department_id
ORDER BY avg_salary DESC;

-- 3. Сотрудники с указанием названия их отдела и заработной платы 
SELECT e.full_name, d.department_name, e.salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY d.department_name, e.salary DESC;

-- 4. Топ-5 самых высокооплачиваемых сотрудников
SELECT full_name, salary, hire_date
FROM employees
ORDER BY salary DESC
LIMIT 5;

-- 5. Количество уволенных сотрудников в каждом отделе
SELECT d.department_name, COUNT(*) AS terminated_count
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE e.termination_date IS NOT NULL
GROUP BY d.department_name
ORDER BY terminated_count DESC;