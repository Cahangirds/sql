SELECT 
    EXTRACT(YEAR FROM HIRE_DATE) AS hire_year,
    COUNT(*) AS employees_hired,
    SUM(SALARY) AS total_salary_budget,
    ROUND(AVG(SALARY), 2) AS avg_salary,
    MIN(HIRE_DATE) AS first_hire_date,
    MAX(HIRE_DATE) AS last_hire_date
FROM HR.EMPLOYEES
WHERE HIRE_DATE BETWEEN TO_DATE('2003-01-01', 'YYYY-MM-DD') 
    AND TO_DATE('2008-12-31', 'YYYY-MM-DD')
GROUP BY EXTRACT(YEAR FROM HIRE_DATE)
HAVING COUNT(*) >= 5
ORDER BY hire_year;