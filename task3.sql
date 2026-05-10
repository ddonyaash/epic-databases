--  Percentage of population living in the capital city

SELECT 
    co."Name" AS country_name,
    ci."Name" AS capital_name,
    ((ci."Population"::decimal / co."Population") * 100) AS capital_population_percentage
FROM country co
JOIN city ci ON co."Capital" = ci."ID"
-- Filtering out countries with 0 population to avoid division by zero errors
WHERE co."Population" > 0 
ORDER BY capital_population_percentage ASC
LIMIT 10;