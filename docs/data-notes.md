# Dataset, Preparation and Reproducibility Notes

## 1. Dataset source

**Publisher:** UK Department for Transport (DfT)  
**Dataset:** STATS19 road safety open data — collision-level records  
**Year used:** 2023  
**Geographic coverage:** Great Britain (England, Scotland and Wales)  
**Official dataset page:** https://www.gov.uk/government/statistical-data-sets/road-safety-open-data  
**Direct 2023 collision file:** https://data.dft.gov.uk/road-accidents-safety-data/dft-road-casualty-statistics-collision-2023.csv  
**Catalogue/licence information:** https://findtransportdata.dft.gov.uk/dataset/road-safety-data

The project repository is named UK Road Collision Analysis, but the official STATS19 collision dataset used for this analysis covers **Great Britain**, not Northern Ireland. Use “Great Britain” when describing the geographic scope of the dataset.

The Department for Transport catalogue identifies the Road Safety Data as available under the **Open Government Licence (OGL)**. Review the official [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/) and the current dataset page before reusing or redistributing data.

## 2. Dataset structure

- **Unit of analysis:** A recorded collision.
- **Reporting period:** Calendar year 2023.
- **Records analysed:** 104,258.
- **Prepared project table:** `road_saftey_collision_analysis`.
- **Working analysis table width:** 51 columns, as recorded during the project.
- **Geographic field used:** `local_authority_ons_district`.

The analysis uses collision-level information including date, time, severity, area classification, speed limit, road type, weather, lighting, road surface, junction characteristics and local authority district.

The prepared working table includes descriptive or derived fields used by the SQL queries, including:
- `severity_label`
- `day_name`
- `hour`
- `time_period`

The SQL script also converts selected coded fields into readable category labels within queries. Examples include urban/rural classification, weather, lighting, road surface and junction descriptions.

## 3. Tools used

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data inspection and preparation. |
| MySQL | Store and query the prepared collision records. |
| Microsoft Power BI | Build the interactive report and communicate results. |
| DAX | Create calculations and measures in the Power BI report. |

CSV refers to the source file format, not a tool used for analysis.

## 4. Data preparation and quality considerations

The project workflow included inspecting and preparing the source data in Excel before loading the working dataset into MySQL.

During analysis, particular attention was paid to the meaning of coded values and to the denominator used for severity percentages. The SQL queries translate selected numeric codes into human-readable labels so that the results can be interpreted in tables and reports.

When reproducing or extending the work:
- Keep collision identifiers in a suitable data type so that formatting is not unintentionally altered.
- Distinguish genuinely missing values from source categories such as “unknown”, “not applicable” or “unallocated”.
- Confirm source-code definitions against the DfT lookup tables before recoding any additional fields.
- Check row counts after importing and transforming the data.
- Validate totals and category counts against the SQL outputs before publishing visuals.
- Do not treat an unknown or missing category as equivalent to a known condition.

This document describes the preparation workflow at a project level. It does not claim that every possible data-quality issue in the source data has been resolved.

## 5. Analytical conventions

The SQL analysis generally calculates the percentage of collision severity **within each category**. For example, when comparing severity by weather condition, the denominator is the total number of collisions in that weather category.

This is different from calculating each category's share of all collisions. Always identify the denominator before interpreting a percentage.

The project also uses a minimum collision-count threshold of 100 in one local-authority fatal-share query to reduce the effect of very small denominators in that particular comparison.

## 6. Repository files

- `UK_Road_Collision_Analysis_2023.sql` — SQL analysis queries.
- `UK_Road_Collision_Analysis_2023.pbix` — Power BI report.
- `Screenshot 2026-12-20 222135.png` — Collision Overview page.
- `Screenshot 2026-12-21 020034.png` — Severity & Contributing Factors page.
- `docs/project-methodology.md` — Project workflow and analysis design.
- `docs/analysis-findings.md` — Detailed findings and interpretation.
- `docs/data-notes.md` — Dataset, preparation and reproducibility notes.

The raw source file is not stored in this repository. Download it from the official Department for Transport source linked above.

## 7. Reproducibility steps

1. Download the 2023 collision-level data from the official DfT page.
2. Inspect and prepare the data in Microsoft Excel.
3. Import the prepared data into MySQL as `road_saftey_collision_analysis`.
4. Run the queries in `UK_Road_Collision_Analysis_2023.sql`.
5. Open the Power BI report in Power BI Desktop.
6. Reconnect the report to the relevant data source if Power BI requests it.
7. Validate headline totals and selected category distributions against the SQL results.

**Important:** The SQL file contains analytical queries. It assumes that the `road_saftey_collision_analysis` table already exists and has been populated. It does not include a CREATE TABLE statement, source-data import procedure or database connection credentials.

## 8. Limitations

- The dataset represents police-recorded personal-injury road collisions.
- Collision counts and severity shares are not adjusted for traffic volume, distance travelled, population, road length or number of journeys.
- The analysis covers one calendar year and cannot establish long-term trends.
- Associations between conditions and severity do not establish causation.
- Percentages from small categories can be unstable.
- Local authority comparisons should not be interpreted as direct performance rankings.

## 9. Suggested future extensions

Potential extensions, beyond the scope of the current project, include:
- Compare multiple years to identify changes over time.
- Incorporate traffic volume or vehicle-kilometre estimates to calculate exposure-adjusted rates.
- Join casualty-level and vehicle-level STATS19 tables for more detailed analysis.
- Explore geographic patterns using mapped coordinates and spatial analysis.
- Investigate whether observed differences persist after controlling for other recorded factors.
