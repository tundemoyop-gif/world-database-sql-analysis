-- Question 1: Count cities in the USA
-- Dataset: World Database
-- Database used: PostgreSQL (Supabase)

SELECT COUNT(*) AS total_usa_cities
FROM public.cities
WHERE country_code = 'USA';


-- Question 2: Country with the highest life expectancy

SELECT name, life_expectancy
FROM public.countries
WHERE life_expectancy IS NOT NULL
ORDER BY life_expectancy DESC
LIMIT 1;

-- Question 3: Find cities containing 'New'
-- Using ILIKE for a case-insensitive search

SELECT name, country_code, population
FROM public.cities
WHERE name ILIKE '%New%'
ORDER BY name ASC;


-- Question 4: Display the 10 most populous cities
-- Sort cities by population from highest to lowest

SELECT name, country_code, population
FROM public.cities
ORDER BY population DESC
LIMIT 10;

-- Question 5: Cities with a population greater than 2 million
-- Filter cities and sort by population from highest to lowest

SELECT name, country_code, population
FROM public.cities
WHERE population > 2000000
ORDER BY population DESC;


-- Question 6: Find cities beginning with 'Be'
-- Use LIKE to search for city names starting with Be

SELECT name, country_code, population
FROM public.cities
WHERE name LIKE 'Be%'
ORDER BY name ASC;


SELECT name, country_code, population
FROM public.cities
WHERE population BETWEEN 500000 AND 1000000
ORDER BY population DESC;


-- Question 8: Display cities sorted by name in ascending order
-- Arrange city names alphabetically from A to Z

SELECT name, country_code, population
FROM public.cities
ORDER BY name ASC;


-- Question 9: Identify the most populated city
-- Find the city with the highest population in the database

SELECT name, country_code, population
FROM public.cities
WHERE population IS NOT NULL
ORDER BY population DESC
LIMIT 1;


-- Question 10: City name frequency analysis
-- Count how many times each city name appears in the database
-- Display unique city names alphabetically

SELECT name, COUNT(*) AS occurrences
FROM public.cities
GROUP BY name
ORDER BY name ASC;

-- Question 11: Identify the city with the lowest population
-- Sort cities from the smallest to the largest population

SELECT name, country_code, population
FROM public.cities
WHERE population IS NOT NULL
ORDER BY population ASC
LIMIT 1;


-- Question 12: Identify the country with the largest population
-- Sort countries from highest to lowest population

SELECT name, continent, population
FROM public.countries
WHERE population IS NOT NULL
ORDER BY population DESC
LIMIT 1;


-- Question 13: Identify the capital of Spain
-- Demonstrate a JOIN between countries and cities
-- Note: Capital IDs must match the original city IDs
-- for this JOIN to produce a reliable result.

SELECT
    co.name AS country,
    ci.name AS capital_city
FROM public.countries AS co
INNER JOIN public.cities AS ci
    ON co.capital = ci.id
WHERE co.name = 'Spain';



-- Question 14: Identify cities located in Europe
-- Join cities and countries using their country codes
-- Filter the results to European countries

SELECT
    ci.name AS city,
    co.name AS country,
    co.continent,
    ci.population
FROM public.cities AS ci
INNER JOIN public.countries AS co
    ON ci.country_code = co.code
WHERE co.continent = 'Europe'
ORDER BY ci.name ASC;


-- Question 15: Calculate the average city population by country
-- Join cities and countries using their country codes
-- Group cities by country and calculate the average population

SELECT
    co.name AS country,
    ROUND(AVG(ci.population), 2) AS average_population
FROM public.cities AS ci
INNER JOIN public.countries AS co
    ON ci.country_code = co.code
GROUP BY co.code, co.name
ORDER BY average_population DESC;


-- Question 16: Compare capital city populations
-- Join countries and cities using the capital city ID
-- IMPORTANT: City IDs must match the original World database IDs
-- Verify this relationship before relying on the results

SELECT
    co.name AS country,
    ci.name AS capital_city,
    ci.population AS capital_population
FROM public.countries AS co
INNER JOIN public.cities AS ci
    ON co.capital = ci.id
WHERE ci.population IS NOT NULL
ORDER BY ci.population DESC;


-- Question 17: Identify countries with low population density
-- Calculate population per square kilometre
-- Sort countries from lowest to highest population density

SELECT
    name AS country,
    population,
    surface_area,
    ROUND(
        population::NUMERIC / NULLIF(surface_area, 0),
        2
    ) AS population_density
FROM public.countries
WHERE surface_area > 0
  AND population IS NOT NULL
ORDER BY population_density ASC;


-- Question 18: Cities with high GDP per capita
-- Data limitation: City-level GDP is not available in this dataset.
-- Alternative analysis: Identify countries with above-average
-- GNP per capita using the country-level data available.
-- GNP is recorded in millions in the World sample dataset.
-- This is a proxy analysis, not a city-level GDP calculation.

WITH country_gnp AS (
    SELECT
        name AS country,
        ROUND(
            (gnp * 1000000) / NULLIF(population, 0),
            2
        ) AS gnp_per_capita
    FROM public.countries
    WHERE gnp IS NOT NULL
      AND population > 0
)
SELECT country, gnp_per_capita
FROM country_gnp
WHERE gnp_per_capita > (
    SELECT AVG(gnp_per_capita)
    FROM country_gnp
)
ORDER BY gnp_per_capita DESC;


-- Question 19: Display cities ranked 31st to 40th by population
-- Sort cities from highest to lowest population
-- Skip the first 30 records and return the next 10

SELECT
    name,
    country_code,
    population
FROM public.cities
WHERE population IS NOT NULL
ORDER BY population DESC, name ASC, country_code ASC, id ASC
LIMIT 10
OFFSET 30;

