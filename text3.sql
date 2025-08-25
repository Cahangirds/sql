SELECT 
    CASE 
        WHEN COMMISSION_PCT IS NULL OR COMMISSION_PCT = 0 THEN 'No Commission'
        ELSE 'With Commission'
    END AS commission_status,
    COUNT(*) AS employee_count,
    ROUND(AVG(SALARY), 2) AS avg_salary,
    ROUND(MIN(SALARY), 2) AS min_salary,
    ROUND(MAX(SALARY), 2) AS max_salary,
    ROUND(SUM(SALARY), 2) AS total_salary
FROM HR.EMPLOYEES
WHERE DEPARTMENT_ID IN (80, 50, 60)
GROUP BY CASE 
    WHEN COMMISSION_PCT IS NULL OR COMMISSION_PCT = 0 THEN 'No Commission'
    ELSE 'With Commission'
END
ORDER BY avg_salary DESC;