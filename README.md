# World Database SQL Analysis

**SQL Portfolio Project | PostgreSQL | Supabase | Data Exploration**

## Project Overview

This project demonstrates my developing SQL and analytical skills as part of my Level 3 Data Technician training.

Using a World database containing information about countries, cities, populations and languages, I developed 19 SQL exercises to explore demographic information, identify patterns and answer data-related questions.

The project reflects my interest in using data to support informed decision-making and my career transition from health and social care management into data analysis.

## Project Objectives

- Explore population differences between cities and countries.
- Identify countries with high life expectancy.
- Filter, search and sort geographical data.
- Analyse city populations and country-level indicators.
- Combine related tables using SQL JOINs.
- Calculate averages, frequencies and population density.
- Recognise data quality issues and analytical limitations.

## Tools and Technologies

- **PostgreSQL:** Writing and executing SQL queries.
- **Supabase:** Hosting and exploring the database.
- **SQL:** Filtering, aggregation, joins and calculations.
- **GitHub:** Documenting and presenting the project.

## SQL Skills Demonstrated

| SQL Technique | Application |
|---|---|
| SELECT and WHERE | Retrieve and filter records |
| COUNT and AVG | Calculate totals and averages |
| LIKE and ILIKE | Search city names |
| ORDER BY | Rank and sort results |
| GROUP BY | Summarise data |
| INNER JOIN | Combine cities and countries |
| BETWEEN | Filter population ranges |
| LIMIT and OFFSET | Retrieve ranked subsets |
| CTEs | Organise calculations |
| NULLIF and ROUND | Handle calculations safely |

## Analysis Highlights

The 19 exercises cover:

1. Counting cities in the USA.
2. Identifying the country with the highest life expectancy.
3. Searching for cities containing "New".
4. Finding the 10 most populous cities.
5. Filtering cities with populations above 2 million.
6. Finding cities beginning with "Be".
7. Selecting cities within a population range.
8. Sorting cities alphabetically.
9. Identifying the most populous city.
10. Counting city-name occurrences.
11. Finding the least populous city.
12. Identifying the country with the largest population.
13. Exploring the capital of Spain using a JOIN.
14. Identifying European cities using country codes.
15. Calculating average city population by country.
16. Comparing capital city populations.
17. Calculating country population density.
18. Exploring country-level GNP per capita.
19. Retrieving cities ranked 31st–40th by population.

## Data Quality and Limitations

Data accuracy is an important part of this project.

- Duplicate city records were identified during data preparation and removed.
- Capital-city joins require verification because city IDs may have changed during CSV import.
- The dataset does not contain city-level GDP. Question 18 therefore explores country-level GNP per capita as an alternative, not an equivalent measure.
- Findings depend on the completeness and accuracy of the imported World database.

## Project Files

- **world_analysis.sql:** Contains the 19 SQL exercises.
- **README.md:** Provides the project overview, techniques and limitations.

## What I Learnt

This project strengthened my understanding of relational databases and how SQL can be used to explore and interpret data.

I developed practical experience in filtering records, joining tables, performing calculations, organising queries and recognising potential data quality problems.

I also learnt the importance of checking whether a query produces meaningful and reliable results, rather than simply running without errors.

## Future Improvements

- Validate the capital-city relationships.
- Add screenshots of selected query results.
- Document key findings from the analysis.
- Develop a Power BI dashboard to visualise population trends.
- Continue building more advanced SQL projects.

## About Me

**Tunde Moyo-Peters**

Aspiring Data Analyst with over 10 years of experience in health and social care, including management, performance monitoring, reporting and service improvement.

I am developing practical skills in SQL, Excel, Power BI and Tableau, with a particular interest in healthcare analytics, data quality and evidence-based decision-making.

## Sample SQL Results

### Question 2: Country with the Highest Life Expectancy

The query identified Andorra as having the highest recorded life expectancy in the dataset, at 83.5 years.

