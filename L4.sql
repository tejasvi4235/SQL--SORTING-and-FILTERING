CREATE TABLE IF NOT EXISTS Department(
      Employee_id TEXT,
      Name TEXT,
      Department_id TEXT,
      Manager_id TEXT,
      Salary REAL
);
INSERT INTO Department (EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANAGER_ID, SALARY)
VALUES
      ('100', 'STEVEN KING', '90', '100', 24000),
      ('101', 'NEENA KOCHCAR', '90', '100', 17000),
      ('102', 'LEX DEHAAN', '90', '102', 9000),
      ('103', 'BRUCE LEE', '60', '103', 4800),
      ('104', 'DIANA WILLS', '60', '103', 25000),
      ('105', 'VALLI PATOR', '50', '100', 4200),
      ('1973', 'LUV HAMI', '60', '102', 5000),
      ('106', 'DAVID AUSTIN', '90', '100', 6000);
SELECT Department_id AS "department code",
      COUNT(*) AS "No. of employees"
FROM Department
GROUP BY department_id;

SELECT Department_id AS "department_code",
      SUM(Salary) AS "Total salary of employees"
FROM Department
GROUP BY department_id;

SELECT Department_id AS "department code",
      COUNT(*) AS "No. of employees",
      SUM(Salary) AS "Total salary of employees"
FROM Department
GROUP BY department_id;

SELECT Department_id AS "department_code",
      SUM(Salary) AS "Total Salary"
FROM Department
WHERE Manager_id = '103'
GROUP BY department_id;

SELECT department_id,
      COUNT(*) AS "No. of employees"
FROM Department
GROUP BY department_id
HAVING COUNT(*) > 2;