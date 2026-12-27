# U.S. Air Quality: Where, How Extreme, and How It's Changing

An interactive Tableau dashboard on air quality across U.S. counties from 2016 to 2025, built from EPA Air Quality Index (AQI) data. It shows where poor air days are most frequent, which counties have extreme episodes despite good typical air, how conditions have changed over ten years, and which pollutants matter most in each region.

**Course:** CIS 9655 — Data Visualization, Baruch College (Fall 2026), individual project

![Dashboard](images/dashboard.png)

## Questions

1. Where in the United States are poor air quality days most frequent?
2. Do counties with good typical air quality still have extreme episodes?
3. How has the mix of AQI categories changed from 2016 to 2025?
4. Which pollutants most often determine air quality in each region?

## Data

- **Source:** U.S. Environmental Protection Agency, [AirData, Annual AQI by County](https://aqs.epa.gov/aqsweb/airdata/download_files.html)
- **Size:** 9,965 county-year records covering reporting counties in the 50 states and Washington, D.C.
- **Level of detail:** one row per county per year, with days in each AQI category, maximum and median AQI, and the number of days each pollutant was the main one
- A higher AQI means worse air. Values up to 50 are Good, and values above 100 are unhealthy for at least some groups.

## Key findings

**Poor air days are concentrated in Southern California (2025).** In 415 of 975 reporting counties, no day went above an AQI of 100.

| County | Share of reported days with AQI above 100 |
|---|---:|
| San Bernardino, California | 30.1% |
| Riverside, California | 29.9% |
| Los Angeles, California | 26.8% |
| Kern, California | 17.8% |
| El Paso, Texas | 17.3% |

**Good typical air does not rule out extreme days.** Of the 915 counties with a median AQI of 50 or less in 2025, 176 had at least one day above 150. Platte, Wyoming had a median of 15 and a maximum of 723.

**There is no steady improvement or decline over the decade.** Good days stayed between 68% and 76% of reported days. 2020 had the highest share of Hazardous days (0.07%), and 2023 had the lowest share of Good days (68.4%).

**The main pollutant depends on the region (2025).** The West is the only region where fine particles (PM2.5) lead ozone.

| Region | Ozone | PM2.5 | PM10 |
|---|---:|---:|---:|
| Northeast | 62.0% | 36.6% | 0.1% |
| South | 51.0% | 47.0% | 0.8% |
| Midwest | 50.0% | 47.7% | 1.8% |
| West | 41.5% | 50.3% | 7.3% |

## Dashboard design

| View | Chart | Main design choice |
|---|---|---|
| Where poor air days occur | Filled county map | Percentage of reported days instead of a count, because counties report different numbers of days |
| Typical vs. extreme air | Scatterplot | Log scale for maximum AQI, which ranges from 15 to 2,122, with reference lines at a median of 50 and a maximum of 150 |
| AQI categories over time | Six line charts | A separate scale for each category, so rare categories such as Hazardous stay visible, in the official EPA colors |
| Main pollutant by region | 100% stacked bars | Labeled bars sorted by ozone share, so regions can be compared directly |

**Interactivity:** a year filter updates the map, scatterplot, and pollutant chart, and their titles. The trend chart always shows 2016–2025, because filtering it to one year would remove the comparison.

## Limitations

- Uncolored counties on the map had no reported data. That does not mean their air was clean.
- Reporting varies: 31 counties had fewer than 100 reported days in 2025, and the number of reporting counties fell from 1,016 in 2016 to 975 in 2025.
- Maximum AQI reflects a single day, so one wildfire or dust storm can define a county's result.
- The pollutant chart shows how often each pollutant was the main one, not how concentrated it was.

## Repository contents

| Path | Description |
|---|---|
| [`tableau/US_Air_Quality_Dashboard.twbx`](tableau/US_Air_Quality_Dashboard.twbx) | Packaged Tableau workbook with the data included (open in Tableau Desktop, Tableau Public, or the free Tableau Reader) |
| [`images/dashboard.png`](images/dashboard.png) | Image of the finished dashboard |

## Tools

Tableau (calculated fields, mapping, log scales, dashboard filters), EPA AirData
