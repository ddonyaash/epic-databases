-- 1. Letters that do not appear in the first position
SELECT chr(g) AS missing_letter
FROM generate_series(65, 90) AS g
EXCEPT
SELECT DISTINCT SUBSTRING("Code", 1, 1) FROM country
ORDER BY missing_letter;

-- 2. Letters that do not appear in the second position
SELECT chr(g) AS missing_letter
FROM generate_series(65, 90) AS g
EXCEPT
SELECT DISTINCT SUBSTRING("Code", 2, 1) FROM country
ORDER BY missing_letter;

-- 3. Letters that do not appear in the third position
SELECT chr(g) AS missing_letter
FROM generate_series(65, 90) AS g
EXCEPT
SELECT DISTINCT SUBSTRING("Code", 3, 1) FROM country
ORDER BY missing_letter;