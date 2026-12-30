# Is Edmonton Still the Affordable Alternative?

**Housing affordability in Edmonton vs. Calgary, Toronto and Vancouver, 2015–2024**
MySQL analysis + Power BI dashboard, built on public data from Statistics Canada, CMHC and CREA.

![Dashboard](powerbi_dashboard.png)

## Key findings

**1. Edmonton is still by far the most affordable of the four cities.**
In 2024, a typical home cost **4.9 years** of median after-tax family income in Edmonton, compared with 6.4 in Calgary, 12.3 in Toronto and 14.7 in Vancouver.

| 2024 | Edmonton | Calgary | Toronto | Vancouver |
|---|---|---|---|---|
| Benchmark home price (Dec) | $393,400 | $571,900 | $1,015,900 | $1,160,100 |
| Price-to-income ratio | **4.9×** | 6.4× | 12.3× | 14.7× |
| New mortgage, share of income | **29.7%** | 39.2% | 75.0% | 89.6% |
| 2-bedroom rent, share of income | **22.7%** | 25.3% | 28.7% | 35.2% |

**2. Edmonton's advantage comes from low prices, not high incomes.**
Measured in 2024 dollars, Edmonton's median after-tax family income fell from $96,900 in 2015 to $80,700 in 2024, the lowest of the four cities. Home prices rose only 15% over the same period ($341,800 to $393,400).

**3. Rents were flat for six years, then jumped.**
Edmonton's average 2-bedroom rent barely moved from 2015 to 2021 ($1,261 to $1,271), then rose 20% in three years to $1,529 in 2024.

**4. Housing supply has not kept up with population growth.**
Edmonton's population grew 25% from 2014 to 2024. Housing starts per new resident fell from 0.45 (2016–2020) to 0.27 (2022–2024), even though Edmonton started a record 18,277 homes in 2024. All four cities show the same drop.

| Starts per new resident | 2016–2020 | 2022–2024 |
|---|---|---|
| Edmonton | 0.45 | 0.27 |
| Calgary | 0.47 | 0.25 |
| Toronto | 0.42 | 0.20 |
| Vancouver | 0.60 | 0.28 |

## Data sources

| Data | Source | Table |
|---|---|---|
| Median after-tax family income | Statistics Canada | 11-10-0190-01 |
| Population (July 1) | Statistics Canada | 17-10-0148-01 |
| Housing starts | Statistics Canada / CMHC | 34-10-0156-01 |
| Average 2-bedroom rent | Statistics Canada / CMHC Rental Market Survey | 34-10-0133-01 |
| 5-year conventional mortgage rate | Statistics Canada / CMHC | 34-10-0145-01 |
| Benchmark home price (composite, December) | CREA MLS® Home Price Index | HPI tool |

Cities are census metropolitan areas (CMAs). Raw downloads are in `data/raw/`, cleaned files in `data/clean/`.

## Method

1. **Clean (Excel / Python):** trimmed each download to city, year and value; standardized city names; converted monthly mortgage rates to yearly averages; converted monthly seasonally adjusted housing starts (annual rates) to yearly figures.
2. **Load and join (MySQL):** six tables joined on city and year into one `city_year` table (40 rows: 4 cities × 10 years), with row-count and duplicate checks after each import.
3. **Metrics (MySQL view):**
   - Price-to-income = benchmark price ÷ median after-tax family income
   - Mortgage burden = monthly payment × 12 ÷ income (20% down, 25-year amortization, yearly average 5-year rate)
   - Rent-to-income = 2-bedroom rent × 12 ÷ income
   - Starts per new resident = housing starts ÷ population growth
4. **Dashboard (Power BI):** year slicer, Edmonton KPI cards, and four comparison charts.

SQL scripts in `sql/`, run in order: `01_create_tables.sql`, `02_clean.sql`, `03_analysis.sql`.

## Limitations

- **Income is in 2024 constant dollars.** 2024 ratios are exact; for earlier years, ratios using nominal prices and rents understate past costs. A CPI adjustment (Statistics Canada 18-10-0005-01) is the next step.
- **Mortgage payments are approximate.** They use CMHC's posted conventional rate (most buyers get a lower rate) and monthly compounding (Canadian mortgages compound semi-annually), so the mortgage burden is slightly overstated.
- **Income estimates are survey-based** and vary year to year; some are rated "C" (good) by Statistics Canada. Period averages are used for headline comparisons.
- **Housing starts for 2015** cover July–December only.
- **2021 population growth was unusually low** (COVID), which inflates that year's starts-per-resident ratio; Toronto's population fell, so its 2021 ratio is left blank.
- The ~0.4 "break-even" line on the supply chart assumes roughly 2.5 people per household and is an approximation.

## Tools

MySQL · Power BI · Excel

---
*Tapeesh Kumar, MBA Candidate, Alberta School of Business, University of Alberta*
