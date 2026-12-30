CREATE VIEW metrics AS
WITH base AS (
  SELECT c.*,
         c.income_2024_dollars AS income,
         0.8 * benchmark_price AS loan,
         rate_5yr / 100 / 12   AS r
  FROM city_year c
)
SELECT city, year, income, benchmark_price, avg_rent_2bed, vacancy_rate,
       housing_starts, pop_growth, rate_5yr,
       ROUND(benchmark_price / income, 1) AS price_to_income,
       ROUND(loan * r * POW(1 + r, 300) / (POW(1 + r, 300) - 1), 0) AS monthly_payment,
       ROUND(100 * 12 * loan * r * POW(1 + r, 300) / (POW(1 + r, 300) - 1) / income, 1) AS mortgage_burden_pct,
       ROUND(100 * 12 * avg_rent_2bed / income, 1) AS rent_to_income_pct,
       ROUND(CASE WHEN pop_growth > 0 THEN housing_starts / pop_growth END, 2) AS starts_per_new_resident
FROM base;

USE housing;

CREATE VIEW metrics AS
WITH base AS (
  SELECT c.*,
         c.income_2024_dollars AS income,      -- swap to nominal income once CPI is in
         0.8 * benchmark_price AS loan,        -- 20% down payment
         rate_5yr / 100 / 12   AS r            -- monthly rate
  FROM city_year c
)
SELECT city, year, income, benchmark_price, avg_rent_2bed, vacancy_rate,
       housing_starts, pop_growth, rate_5yr,
       ROUND(benchmark_price / income, 1) AS price_to_income,
       ROUND(loan * r * POW(1 + r, 300) / (POW(1 + r, 300) - 1), 0) AS monthly_payment,
       ROUND(100 * 12 * loan * r * POW(1 + r, 300) / (POW(1 + r, 300) - 1) / income, 1) AS mortgage_burden_pct,
       ROUND(100 * 12 * avg_rent_2bed / income, 1) AS rent_to_income_pct,
       ROUND(CASE WHEN pop_growth > 0 THEN housing_starts / pop_growth END, 2) AS starts_per_new_resident
FROM base;


SELECT city, year, price_to_income,
       RANK() OVER (PARTITION BY year ORDER BY price_to_income) AS affordability_rank,
       ROUND(price_to_income - FIRST_VALUE(price_to_income)
             OVER (PARTITION BY city ORDER BY year), 1) AS change_since_2015
FROM metrics
ORDER BY year, affordability_rank;

SELECT e.year,
       e.price_to_income AS edmonton,
       t.price_to_income AS toronto,
       ROUND(t.price_to_income - e.price_to_income, 1) AS gap_vs_toronto
FROM metrics e
JOIN metrics t ON t.year = e.year AND t.city = 'Toronto'
WHERE e.city = 'Edmonton'
ORDER BY e.year;

SELECT * FROM metrics;