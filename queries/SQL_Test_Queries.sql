-- SQL-001: Validate Active Employees
SELECT employee_id,employee_name,status FROM employees WHERE status='Active';

-- SQL-002: Validate Salary Sorting
SELECT employee_id,employee_name,salary FROM employees ORDER BY salary DESC;

-- SQL-003: Validate Total Employee Count
SELECT COUNT(*) AS total_employees FROM employees;

-- SQL-004: Validate Department Employee Count
SELECT department_id,COUNT(*) AS employee_count FROM employees GROUP BY department_id ORDER BY department_id;

-- SQL-005: Validate Employee-Department JOIN
SELECT e.employee_id,e.employee_name,d.department_name FROM employees e JOIN departments d ON e.department_id=d.department_id ORDER BY e.employee_id;

-- SQL-006: Validate Salary Range
SELECT employee_id,employee_name,salary FROM employees WHERE salary BETWEEN 55000 AND 65000 ORDER BY salary;

-- SQL-007: Validate Inactive Employees
SELECT employee_id,employee_name,status FROM employees WHERE status='Inactive';

-- SQL-008: Detect Invalid Department References
SELECT e.employee_id,e.employee_name,e.department_id,d.department_name FROM employees e LEFT JOIN departments d ON e.department_id=d.department_id WHERE d.department_id IS NULL;

-- SQL-009: Detect Duplicate Emails
SELECT email,COUNT(*) AS email_count FROM employees GROUP BY email HAVING COUNT(*)>1;

-- SQL-010: Validate Average Salary
SELECT ROUND(AVG(salary),2) AS average_salary FROM employees;

-- SQL-011: Validate Employee Status
SELECT employee_id,employee_name,status FROM employees WHERE status NOT IN ('Active','Inactive');

-- SQL-012: Detect Invalid Salary Values
SELECT employee_id,employee_name,salary FROM employees WHERE salary<=0;

-- SQL-013: Detect Missing Required Data
SELECT employee_id,employee_name,email,department_id,salary,status FROM employees WHERE employee_name IS NULL OR email IS NULL OR department_id IS NULL OR salary IS NULL OR status IS NULL;

-- SQL-014: Validate Department Names
SELECT e.employee_id,e.employee_name,e.department_id,d.department_name FROM employees e JOIN departments d ON e.department_id=d.department_id WHERE d.department_name NOT IN ('Engineering','Human Resources','Finance','Marketing');

-- SQL-015: Detect Duplicate Employee IDs
SELECT employee_id,COUNT(*) AS id_count FROM employees GROUP BY employee_id HAVING COUNT(*)>1;

-- SQL-016: Validate Active Employee Salary
SELECT employee_id,employee_name,salary,status FROM employees WHERE status='Active' AND salary<50000;

-- SQL-017: Validate Engineering Employees
SELECT e.employee_id,e.employee_name,d.department_name FROM employees e JOIN departments d ON e.department_id=d.department_id WHERE d.department_name='Engineering';

-- SQL-018: Validate Inactive Employee Departments
SELECT e.employee_id,e.employee_name,e.status,d.department_name FROM employees e JOIN departments d ON e.department_id=d.department_id WHERE e.status='Inactive';

-- SQL-019: Validate Highest-Paid Employee
SELECT employee_id,employee_name,salary FROM employees WHERE salary=(SELECT MAX(salary) FROM employees);

-- SQL-020: Validate Lowest-Paid Employee
SELECT employee_id,employee_name,salary FROM employees WHERE salary=(SELECT MIN(salary) FROM employees);