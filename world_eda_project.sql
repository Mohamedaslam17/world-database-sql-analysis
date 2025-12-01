-- World Database - SQL Analysis Project
-- This file contains all the SQL queries I used to explore the World dataset.
-- The goal is to understand populations, languages, GDP, and city info.

-- 1) Top 10 countries by population
SELECT Name, Population
FROM country
ORDER BY Population DESC
LIMIT 10;

-- 2) Most spoken official languages based on total population
SELECT cl.Language,
       SUM(c.Population) AS Total_Speakers
FROM countrylanguage cl
JOIN country c ON cl.CountryCode = c.Code
WHERE cl.IsOfficial = 'T'
GROUP BY cl.Language
ORDER BY Total_Speakers DESC;

-- 3) Total population by continent
SELECT Continent,
       SUM(Population) AS Total_Population
FROM country
GROUP BY Continent
ORDER BY Total_Population DESC;

-- 4) Largest city in each continent
SELECT c.Continent, ci.Name AS City, ci.Population
FROM city ci
JOIN country c ON ci.CountryCode = c.Code
WHERE (c.Continent, ci.Population) IN (
    SELECT c2.Continent, MAX(ci2.Population)
    FROM city ci2
    JOIN country c2 ON ci2.CountryCode = c2.Code
    GROUP BY c2.Continent
)
ORDER BY c.Continent;

-- 4B) Smallest city in each continent
SELECT c.Continent, ci.Name AS City, ci.Population
FROM city ci
JOIN country c ON ci.CountryCode = c.Code
WHERE (c.Continent, ci.Population) IN (
    SELECT c2.Continent, MIN(ci2.Population)
    FROM city ci2
    JOIN country c2 ON ci2.CountryCode = c2.Code
    GROUP BY c2.Continent
)
ORDER BY c.Continent;

-- 5) Countries with highest GDP per person
SELECT Name,
       GDP / Population AS GDP_Per_Capita
FROM country
WHERE Population > 0 AND GDP IS NOT NULL
ORDER BY GDP_Per_Capita DESC
LIMIT 10;

-- 5B) Countries with lowest GDP per person
SELECT Name,
       GDP / Population AS GDP_Per_Capita
FROM country
WHERE Population > 0 AND GDP IS NOT NULL
ORDER BY GDP_Per_Capita ASC
LIMIT 10;

-- 6) Number of different languages spoken in each continent
SELECT c.Continent,
       COUNT(DISTINCT cl.Language) AS Unique_Languages
FROM country c
JOIN countrylanguage cl ON c.Code = cl.CountryCode
GROUP BY c.Continent
ORDER BY Unique_Languages DESC;

-- 7) Population vs Life Expectancy data
SELECT Name, Population, LifeExpectancy
FROM country
WHERE LifeExpectancy IS NOT NULL
ORDER BY Population DESC;

-- Optional: Categorizing countries based on population size
SELECT Name, Population, LifeExpectancy,
       CASE
           WHEN Population > 50000000 THEN 'High Population'
           WHEN Population BETWEEN 10000000 AND 50000000 THEN 'Medium Population'
           ELSE 'Low Population'
       END AS Population_Category
FROM country
WHERE LifeExpectancy IS NOT NULL;
