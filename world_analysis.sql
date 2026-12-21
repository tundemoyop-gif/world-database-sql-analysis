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
