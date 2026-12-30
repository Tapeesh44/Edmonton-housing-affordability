CREATE DATABASE housing;
USE housing;

CREATE TABLE income      (city VARCHAR(20), year INT, median_after_tax_income DECIMAL(12,2));
CREATE TABLE population  (city VARCHAR(20), year INT, population INT);
CREATE TABLE home_prices (city VARCHAR(20), year INT, benchmark_price DECIMAL(12,2));
CREATE TABLE rents       (city VARCHAR(20), year INT, avg_rent_2bed DECIMAL(8,2), vacancy_rate DECIMAL(4,1));
CREATE TABLE completions (city VARCHAR(20), year INT, units INT);
CREATE TABLE mortgage_rate_monthly (month DATE, rate_5yr DECIMAL(5,2));
ALTER TABLE income ADD COLUMN quality CHAR(1);
CREATE TABLE housing_starts (
    city VARCHAR(20),
    year INT,
    housing_starts INT,
    months_of_data INT
);

-- Expect 40 rows each (4 cities x 10 years)
SELECT 'income' AS t, COUNT(*) FROM income
UNION ALL SELECT 'home_prices', COUNT(*) FROM home_prices;

-- Any city spelled differently?
SELECT DISTINCT city FROM income;

TRUNCATE TABLE population;

