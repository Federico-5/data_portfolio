# Federico Ciandri — Data Analytics Portfolio

Ciao, I'm Federico — a Business Analytics graduate student focused on data-driven decision making. This repository collects academic and independent projects applying statistics, econometrics, and data cleaning/visualization to real-world datasets.

- MS in Business Analytics (Data Analysis), Baruch College – Zicklin School of Business (expected May 2027)
- BA Business Administration, City College of New York, Summa Cum Laude (May 2024)
- Python, R, MySQL, Tableau, Excel
- Fluent in English, Italian, and Spanish

## Projects

### [U.S. Air Quality Dashboard](us-air-quality/)
An interactive Tableau dashboard on EPA air quality data for U.S. counties from 2016 to 2025. It maps where poor air days are most frequent, finds counties with good typical air but extreme episodes, tracks AQI categories over ten years, and compares the main pollutants by region.

**Tools:** Tableau (calculated fields, mapping, dashboard filters), EPA AirData

### [NYC Parking Violations Analysis](nyc-parking-violations/)
Python/pandas exploratory analysis of 10,000 NYC parking and camera-issued violations pulled from the NYC Open Data API — cleaning inconsistent categorical data and identifying which violation types, boroughs, and precincts drive citywide enforcement activity.

**Tools:** Python, pandas, matplotlib, REST API integration

### [Are Immigrants Economically Essential? — CPS Microdata Analysis](immigrant-earnings-cps/)
An econometrics research paper (ECO B2000, CCNY) using IPUMS CPS microdata to test whether immigrant and native-born workers differ in income, employment, and labor supply once education, location, industry, and occupation are controlled for — progressing from simple regressions to fixed-effects models.

**Tools:** R, dplyr, ggplot2, fixest (fixed-effects regression)

### [Wine Retail Database — MySQL Design and SQL Analysis](wine-retail-database/)
A relational database for a multi-state wine retailer (CIS 9340, Baruch): a 26-table schema in third normal form, ER model, data dictionary, and a synthetic dataset of about 35,000 rows, plus ten analytical queries on revenue by channel, subscription plans, inventory alerts, and customer rankings.

**Tools:** MySQL, SQL (CTEs, window functions), MySQL Workbench

## Structure

- **`us-air-quality/`** — Tableau dashboard
  - `tableau/` — packaged Tableau workbook with data
  - `images/` — dashboard image
- **`nyc-parking-violations/`** — Python/pandas analysis
  - `notebook/` — Jupyter notebook (data pull, cleaning, EDA)
  - `data/` — raw dataset (CSV)
  - `images/` — exported charts
  - `docs/` — summary write-up and slide deck
- **`immigrant-earnings-cps/`** — R econometrics analysis
  - `report/` — full written paper (PDF)
  - `code/` — R script for regressions and figures
- **`wine-retail-database/`** — MySQL database design and SQL analysis
  - `model/` — MySQL Workbench model
  - `sql/` — schema, synthetic data, and ten analytical queries with results
  - `docs/` — data dictionary for all 26 tables
  - `images/` — ER diagram

Each project folder has its own README with methodology, findings, and a guide to its contents.
