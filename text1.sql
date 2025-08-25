SELECT 
    m.FIRST_NAME || ' ' || m.LAST_NAME AS manager_name,
    m.JOB_ID AS manager_position,
    COUNT(e.EMPLOYEE_ID) AS team_size,
    SUM(e.SALARY) AS total_team_salary,
    ROUND(AVG(e.SALARY), 2) AS avg_team_salary
FROM HR.EMPLOYEES e
INNER JOIN HR.EMPLOYEES m ON e.MANAGER_ID = m.EMPLOYEE_ID
WHERE e.MANAGER_ID IS NOT NULL
GROUP BY m.EMPLOYEE_ID, m.FIRST_NAME, m.LAST_NAME, m.JOB_ID
HAVING COUNT(e.EMPLOYEE_ID) >= 3
ORDER BY team_size DESC, total_team_salary DESC;