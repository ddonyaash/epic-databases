-- 1. The ratio of population per square mile for each country
SELECT 
    "Name", 
    "Population", 
    "SurfaceArea",
    ("Population" * 2.589988) / "SurfaceArea" AS pop_per_sq_mile
FROM country
WHERE "SurfaceArea" > 0
ORDER BY pop_per_sq_mile DESC;

-- 2. Population density analysis (per square mile)
-- 1 sq mile = 2.589988 sq km
WITH country_ratios AS (
    SELECT 
        "Name",
        CASE 
            WHEN "SurfaceArea" > 0 THEN ("Population" * 2.589988) / "SurfaceArea"
            ELSE 0 
        END AS pop_per_sq_mile
    FROM country
    WHERE "SurfaceArea" > 0
),
calculated_stats AS (
    SELECT 
        MIN(pop_per_sq_mile) AS min_val,
        MAX(pop_per_sq_mile) AS max_val,
        percentile_cont(0.5) WITHIN GROUP (ORDER BY pop_per_sq_mile) AS median_val
    FROM country_ratios
)

SELECT *
FROM calculated_stats;

-- 3. The result in two-column format
WITH country_ratios AS (
    SELECT 
        "Name",
        CASE 
            WHEN "SurfaceArea" > 0 THEN ("Population" * 2.589988) / "SurfaceArea"
            ELSE 0 
        END AS pop_per_sq_mile
    FROM country
    WHERE "SurfaceArea" > 0
),
calculated_stats AS (
    SELECT 
        MIN(pop_per_sq_mile) AS min_val,
        MAX(pop_per_sq_mile) AS max_val,
        percentile_cont(0.5) WITHIN GROUP (ORDER BY pop_per_sq_mile) AS median_val
    FROM country_ratios
)

SELECT 'Minimum' AS "Metric", min_val AS "Value" FROM calculated_stats
UNION ALL
SELECT 'Maximum' AS "Metric", max_val AS "Value" FROM calculated_stats
UNION ALL
SELECT 'Median' AS "Metric", median_val AS "Value" FROM calculated_stats;