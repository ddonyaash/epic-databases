-- 1. Simple average
SELECT 
    cl."Language", 
    AVG(co."LifeExpectancy") AS average_life_expectancy
FROM countrylanguage cl
JOIN country co ON cl."CountryCode" = co."Code"
WHERE co."LifeExpectancy" IS NOT NULL
GROUP BY cl."Language"
ORDER BY average_life_expectancy DESC;


-- 2. Weighted average 
WITH language_speakers AS (
    SELECT 
        cl."Language",
        co."LifeExpectancy",
        (co."Population" * (cl."Percentage" / 100)) AS speaker_count
    FROM countrylanguage cl
    JOIN country co ON cl."CountryCode" = co."Code"
    WHERE co."LifeExpectancy" IS NOT NULL 
      AND co."Population" > 0
)
SELECT 
    "Language",
    SUM("LifeExpectancy" * speaker_count) / SUM(speaker_count) AS weighted_average_life_expectancy
FROM language_speakers
GROUP BY "Language"
HAVING SUM(speaker_count) > 0
ORDER BY weighted_average_life_expectancy DESC;