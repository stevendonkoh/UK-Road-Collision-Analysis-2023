# Project Methodology

## 1. Project approach

This project follows a practical analytics workflow: source the data, inspect and prepare it, analyse it with SQL, communicate the results in Power BI, and validate key outputs.

The objective is to describe patterns in 2023 police-recorded road collisions across Great Britain and make those patterns accessible through an interactive report.

## 2. Data acquisition

The source is the Department for Transport's STATS19 collision-level dataset for 2023.

- Source publisher: Department for Transport
- Data page: https://www.gov.uk/government/statistical-data-sets/road-safety-open-data
- Collision file: https://data.dft.gov.uk/road-accidents-safety-data/dft-road-casualty-statistics-collision-2023.csv
- Records analysed: 104,258

The collision-level table is the unit of analysis. The dataset covers Great Britain, rather than the whole United Kingdom.

## 3. Data inspection and preparation in Excel

Microsoft Excel was used for the initial inspection and preparation of the source data before database analysis.

The preparation stage is important because the quality of the subsequent SQL queries and dashboard depends on having a consistent working dataset. The project then used a prepared analysis table with the name `road_saftey_collision_analysis`.

The prepared table contains 51 columns. It includes source collision attributes and descriptive or derived fields used in the analysis, such as:
- `severity_label` — readable collision severity category.
- `day_name` — day of the week derived from the collision date.
- `hour` — hour component of the collision time.
- `time_period` — grouped time-of-day category.

The SQL queries also apply CASE expressions to translate selected numeric source codes into descriptive labels. This makes outputs easier to read and present.

## 4. SQL analysis in MySQL

The prepared dataset was analysed in MySQL. The SQL script is organised around ten analytical themes.

| Theme | Main question | Analytical approach |
|---|---|---|
| Overall volume | How many collisions were recorded? | COUNT of collision identifiers. |
| Monthly pattern | Which month recorded the most collisions? | Group by month and count records. |
| Weekday pattern | Which day of the week recorded the most collisions? | Group by weekday and count records. |
| Hourly pattern | Which hours recorded the most collisions? | Group by hour and time period. |
| Time and severity | Does severity vary by time of day? | Group by time period and severity; calculate within-period percentages. |
| Urban/rural | Does severity differ between urban and rural areas? | Translate area codes, group by area and severity, and calculate within-area shares. |
| Speed and road type | How does severity vary across speed limits and road types? | Group by speed limit, road type and severity. |
| Weather and lighting | How does severity vary by environmental conditions? | Translate coded categories and calculate severity shares within each condition. |
| Road surface and junctions | How do surface and junction characteristics relate to severity and frequency? | CASE expressions, common table expressions, grouped counts and within-category percentages. |
| Geography | How do collision frequency and severity vary by local authority? | Group by local authority district and severity; calculate fatal counts and shares. |

### SQL techniques demonstrated

The analysis script uses:
- `COUNT()` for collision totals.
- `GROUP BY` to aggregate by analytical categories.
- `ORDER BY` to rank or sort results.
- `CASE` expressions to translate numeric codes into readable labels.
- Common table expressions (`WITH`) to organise transformations before aggregation.
- Window functions such as `SUM() OVER (PARTITION BY ...)` to calculate percentages within groups.
- `HAVING` to apply a minimum-count threshold in the local-authority fatal-share analysis.
- `ROUND()` to present percentage results at a readable precision.

### Percentage calculation

For a severity share within a category, the calculation is:

`Severity share (%) = (collisions of a given severity in the category / all collisions in that category) × 100`

For example, when calculating the severity distribution within each urban/rural group, the denominator is the total number of collisions in that same group. This makes the severity percentages within each group sum to approximately 100%, subject to rounding.

## 5. Power BI reporting

Microsoft Power BI was used to present the analysis through two report pages.

### Page 1 — Collision Overview

The first page provides an overview of:
- Total collisions.
- Severity distribution.
- Monthly collision trend.
- Collision frequency by weekday.
- Collision frequency by hour.
- Urban/rural comparison.

### Page 2 — Severity & Contributing Factors

The second page explores severity across:
- Speed limits and road types.
- Weather conditions.
- Lighting conditions.
- Road-surface conditions.
- Junction characteristics.
- Local authority districts.

DAX was used for report calculations and measures. The visuals are intended to help a reader move from overall collision volume to the distribution of severity across selected factors.

## 6. Validation and interpretation

The project uses SQL outputs as a reference when reviewing the Power BI report. Headline totals and selected category distributions should be checked against the query results.

Interpretation follows three principles:

1. **Check the denominator.** A percentage must be understood in relation to the group from which it was calculated.
2. **Check the underlying count.** A high percentage based on a small number of collisions may be unstable.
3. **Avoid causal language.** The data shows recorded associations, not proof that a condition caused a collision or a particular severity outcome.

## 7. Limitations

The analysis is descriptive and covers one calendar year. It does not adjust for traffic exposure, distance travelled, road length, population or number of journeys. It cannot establish causation and should not be used as a standalone measure of road risk or local authority performance.

## 8. Reproduction

To reproduce the analysis:
1. Download the 2023 collision dataset from the official DfT source.
2. Inspect and prepare it in Microsoft Excel.
3. Import the prepared data into MySQL as `road_saftey_collision_analysis`.
4. Execute the SQL analysis script.
5. Open the Power BI report and reconnect the data source if required.
6. Validate report totals and category distributions against SQL outputs.

The supplied SQL file contains analysis queries and assumes that the source table has already been created and loaded. It does not provide a database creation script or connection credentials.
