-- Number of people employed in each department on May 01, 1999

SELECT 
    d."Name" AS department_name, 
    COUNT(edh."EmployeeID") AS employee_count
FROM public.employeedepartmenthistory edh
JOIN public.department d ON edh."DepartmentID" = d."DepartmentID"
WHERE 
    edh."StartDate" <= '1999-05-01' 
    AND (edh."EndDate" >= '1999-05-01' OR edh."EndDate" IS NULL)
GROUP BY d."Name"
ORDER BY employee_count DESC;