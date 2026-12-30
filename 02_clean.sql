USE housing;
DROP TABLE IF EXISTS completions;
DROP TABLE IF EXISTS mortgage_rate_monthly;
CREATE TABLE mortgage_rate (year INT, rate_5yr_avg DECIMAL(5,2));

SELECT 'income' AS t, COUNT(*) FROM income
UNION ALL SELECT 'population', COUNT(*) FROM population
UNION ALL SELECT 'home_prices', COUNT(*) FROM home_prices
UNION ALL SELECT 'rents', COUNT(*) FROM rents
UNION ALL SELECT 'housing_starts', COUNT(*) FROM housing_starts
UNION ALL SELECT 'mortgage_rate', COUNT(*) FROM mortgage_rate;


CREATE TABLE city_year AS
SELECT i.city, i.year,
       i.median_after_tax_income AS income_2024_dollars,
       p.population,
       p.population - p0.population AS pop_growth,
       h.benchmark_price,
       r.avg_rent_2bed, r.vacancy_rate,
       s.housing_starts,
       m.rate_5yr_avg AS rate_5yr
FROM income i
JOIN population     p  ON p.city  = i.city AND p.year  = i.year
JOIN population     p0 ON p0.city = i.city AND p0.year = i.year - 1
JOIN home_prices    h  ON h.city  = i.city AND h.year  = i.year
JOIN rents          r  ON r.city  = i.city AND r.year  = i.year
JOIN housing_starts s  ON s.city  = i.city AND s.year  = i.year
JOIN mortgage_rate  m  ON m.year  = i.year;

SELECT COUNT(*) FROM city_year;   -- should be 40
SELECT * FROM city_year WHERE city = 'Edmonton';