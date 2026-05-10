-- Analysis of Pay Rate by Age, Gender, and Marital Status

WITH latest_pay_rates AS (
    -- Selecting the most recent pay rate for each employee
    SELECT DISTINCT ON ("EmployeeID")
        "EmployeeID",
        "Rate"
    FROM public.employeepayhistory
    ORDER BY "EmployeeID", "RateChangeDate" DESC
),
employee_demographics AS (
    SELECT 
        e."EmployeeID",
        e."Gender",
        e."MaritalStatus",
        -- Calculating approximate age as of 2014 (standard dataset period)
        EXTRACT(YEAR FROM AGE('2014-01-01'::date, e."BirthDate")) AS age,
        lpr."Rate"
    FROM public.employee e
    JOIN latest_pay_rates lpr ON e."EmployeeID" = lpr."EmployeeID"
)
SELECT 
    "Gender",
    "MaritalStatus",
    CASE 
        WHEN age < 30 THEN 'Under 30'
        WHEN age BETWEEN 30 AND 40 THEN '30-40'
        WHEN age BETWEEN 41 AND 50 THEN '41-50'
        ELSE 'Over 50'
    END AS age_group,
    ROUND(AVG("Rate")::numeric, 2) AS average_rate,
    COUNT(*) AS employee_count
FROM employee_demographics
GROUP BY "Gender", "MaritalStatus", age_group
ORDER BY "Gender", "MaritalStatus", age_group;