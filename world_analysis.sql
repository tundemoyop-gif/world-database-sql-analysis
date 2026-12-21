-- Question 1: Count cities in the USA
-- Dataset: World Database
-- Database used: PostgreSQL (Supabase)

SELECT COUNT(*) AS total_usa_cities
FROM public.cities
WHERE country_code = 'USA';
