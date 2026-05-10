-- Subordination chains using Recursive CTE

WITH RECURSIVE subordination_chains AS (
    -- 1. Anchor Member: Start with all employees to capture chains 
    -- originating from any level of the hierarchy.
    -- To start only from top-level management, add: WHERE "ManagerID" IS NULL
    SELECT 
        "EmployeeID",
        "ManagerID",
        CAST("EmployeeID" AS TEXT) AS chain,
        1 AS level
    FROM public.employee
    
    UNION ALL
    
    -- 2. Recursive Member: Join employees with their respective managers.
    -- This step appends the current EmployeeID to the existing chain string.
    SELECT 
        e."EmployeeID",
        e."ManagerID",
        sc.chain || ' -> ' || e."EmployeeID" AS chain,
        sc.level + 1
    FROM public.employee e
    JOIN subordination_chains sc ON sc."EmployeeID" = e."ManagerID"
)
-- 3. Final Result Set:
-- Displays all generated chains ordered by length (level) to see 
-- the deepest hierarchies first.
SELECT 
    chain 
FROM subordination_chains
ORDER BY level DESC, chain;