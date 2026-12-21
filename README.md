# Great Britain Road Collision Analysis (2023)

I analysed **104,258 police-recorded road collisions across Great Britain in 2023** to understand when and where collisions occurred and how recorded severity varied across road and environmental conditions. The analysis found that rural collisions had a higher fatal share than urban collisions (**2.81% compared with 0.81%**), while the highest collision volume occurred in June (**9,750 records**).

I used **Microsoft Excel** for initial data inspection and preparation, **MySQL** for analysis, and **Power BI** to present the results in a two-page interactive report. This is an independent project completed by me and prepared as a portfolio example for junior data analyst roles.

> **Geographic scope:** The STATS19 collision dataset documented for this project covers Great Britain (England, Scotland and Wales), not Northern Ireland. The repository name retains “UK”, but the analysis refers to Great Britain for accuracy.

## Project overview

| Detail | Description |
|---|---|
| Project | Great Britain Road Collision Analysis (2023) |
| Project type | Independent data analysis and business intelligence |
| Role | Solo — data preparation, SQL analysis and Power BI reporting |
| Reporting period | 1 January–31 December 2023 |
| Records analysed | 104,258 collision records |
| Working analysis table | `road_collisions_2023` |
| Working-table width | 51 columns, as recorded during the project |
| Tools | Microsoft Excel, MySQL and Microsoft Power BI |
| DAX | Referenced in the existing project notes; specific measures require verification |

## 1. Business problem

Road safety stakeholders need to understand where and when collisions are frequently recorded and how the severity of those collisions varies across different conditions. Raw collision records contain many fields and coded categories, making it difficult to identify useful patterns without preparation and analysis.

I used the 2023 collision data to answer practical descriptive questions about collision frequency and severity. The project is intended to support further investigation; it does not measure collision risk per journey or prove that any particular condition causes a collision.

## 2. Objectives and questions

I set out to answer the following questions:

1. How many collisions were recorded in 2023?
2. Which months, weekdays and hours had the highest collision counts?
3. How did the distribution of collision severity vary by time of day?
4. How did collision frequency and severity compare between urban and rural areas?
5. How did severity vary across speed limits and road types?
6. How did recorded weather and lighting conditions relate to collision severity?
7. How did road-surface and junction categories relate to collision frequency and severity?
8. How did collision counts and severity vary across local authority districts?

## 3. Dataset

The existing project documentation identifies the source as the **Department for Transport's STATS19 collision-level dataset for 2023**.

- **Publisher:** UK Department for Transport (DfT)
- **Dataset:** STATS19 road safety open data — collision records
- **Period:** 2023
- **Geographic coverage:** Great Britain
- **Records analysed:** 104,258
- **Working table:** `road_collisions_2023`
- **Working-table columns:** 51

The analysis uses collision-level records and fields relating to collision date and time, severity, urban/rural classification, speed limit, road type, weather, light conditions, road surface, junction characteristics and local authority district.

Examples of fields visible in the SQL analysis include `collision_index`, `collision_date`, `severity_label`, `day_name`, `hour`, `time_period`, `urban_or_rural_area`, `speed_limit`, `road_type`, `weather_conditions`, `light_conditions` and `local_authority_ons_district`.

**Source links**
- [DfT — Road Safety Open Data](https://www.gov.uk/government/statistical-data-sets/road-safety-open-data)
- [2023 collision CSV file](https://data.dft.gov.uk/road-accidents-safety-data/dft-road-casualty-statistics-collision-2023.csv)
- [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)

The source is documented as available under the Open Government Licence. Check the current DfT source page and licence conditions before reusing or redistributing the data. **[TO CONFIRM: exact source file downloaded and licence statement at the time of download.]**

The original data file is not included in this repository. The field descriptions currently available are documented in the [provisional data dictionary](docs/data-dictionary.md); it is not yet a verified, complete definition of all 51 columns.

## 4. Tools and techniques

| Tool | How I used it |
|---|---|
| Microsoft Excel | Initial inspection and preparation of the source data before database analysis. The exact cleaning operations are not yet documented. |
| MySQL | Aggregation, filtering, sorting, conditional labels, grouped percentages and analysis across the project questions. |
| Microsoft Power BI | Creation of a two-page report with KPI cards, charts and slicers. |
| DAX | Mentioned in existing project documentation; **[TO CONFIRM]** exact measures created and used. |

CSV is the source file format, not an analytical tool.

The SQL script demonstrates `COUNT()`, `GROUP BY`, `ORDER BY`, `CASE`, common table expressions, window functions such as `SUM() OVER (PARTITION BY ...)`, `HAVING` and `ROUND()`.

## 5. Data preparation

I used Excel to inspect and prepare the source data before loading the working dataset into MySQL. The prepared analysis table is documented as containing 51 columns, including fields used to support analysis by severity, weekday, hour and time period.

The exact Excel operations — such as duplicate handling, missing-value treatment, data-type changes and the creation of derived columns — have not yet been recorded in the repository. I have therefore not claimed specific cleaning steps here.

The SQL queries also translate selected numeric codes into readable labels, including urban/rural area and weather categories. Code mappings should be checked against the relevant DfT lookup tables before extending or changing the analysis.

## 6. Analysis approach

I organised the SQL analysis around ten themes:

1. Overall collision volume.
2. Monthly collision pattern.
3. Weekday distribution.
4. Hourly distribution.
5. Severity by time of day.
6. Urban and rural comparison.
7. Speed limits and road types.
8. Weather and lighting conditions.
9. Road surface and junction characteristics.
10. Local authority district comparisons.

For severity percentages, the denominator is generally the total number of collisions within the category being examined. For example, the rural fatal share is the number of fatal collisions in rural areas divided by all collisions classified as rural. This is a **within-category severity share**, not a collision rate per journey or vehicle.

## 7. Key findings

The figures below are the results currently recorded in the project's analysis notes and SQL documentation. They have not been independently recalculated from the original source file.

### Overall collision severity

A total of **104,258 collisions** were analysed.

| Severity | Collisions | Share |
|---|---:|---:|
| Slight | 79,298 | 76.06% |
| Serious | 23,438 | 22.48% |
| Fatal | 1,522 | 1.46% |
| **Total** | **104,258** | **100.00%** |

### Time patterns

- **June** recorded the highest monthly count: **9,750**.
- **February** recorded the lowest monthly count: **7,558**.
- **Friday** recorded the highest weekday count: **17,118**; Sunday recorded the lowest: **11,699**.
- **17:00** was the busiest hour, with **9,216** collisions.
- Dawn had the highest fatal share among the time-of-day groups in the analysis: **3.35%**.

### Urban and rural comparison

| Area | Collisions | Fatal share |
|---|---:|---:|
| Urban | 70,312 | 0.81% |
| Rural | 33,934 | 2.81% |

Urban areas recorded more collisions overall, but the fatal share among recorded rural collisions was higher. This is a difference in severity distribution, not proof that an individual journey on a rural road is more likely to result in a fatal collision.

### Road and environmental conditions

- The 30 mph single-carriageway combination recorded the largest collision count: **43,550**.
- Among the speed-limit and road-type combinations examined, 60 mph single carriageways had a fatal share of **4.10%**.
- Darkness with no streetlights had a fatal share of **4.28%**, compared with **1.20%** in daylight.
- Flooded road surfaces had a fatal share of **4.47%**, representing **8 fatal collisions among 179 collisions** in that category.
- The largest junction-related frequency was recorded away from a junction or not at/within 20 metres of one: **42,978**. Among named junction types, T or staggered junctions recorded **29,039**.

Small categories, especially the flooded-road group, should be interpreted alongside their underlying counts.

See [Detailed Analysis Findings](docs/analysis-findings.md) for additional results and interpretation.

## 8. Power BI dashboard

The report contains two pages.

### Page 1 — Collision Overview

This page presents the overall collision count, severity distribution, monthly trend, collisions by weekday and hour, and an urban/rural comparison.

![Collision Overview dashboard](Screenshot%202026-12-20%20222135.png)

### Page 2 — Severity & Contributing Factors

This page compares severity across speed limits, lighting, road-surface and weather conditions, and presents local authority and junction-related charts.

![Severity and contributing factors dashboard](Screenshot%202026-12-21%20020034.png)

**Screenshot context:** The second screenshot has the Area Type slicer set to **Rural**. Its local authority and junction figures therefore represent the filtered rural subset, not all 104,258 collisions. The local authority chart currently displays district codes rather than readable authority names.

The interactive report is available as [UK_Road_Collision_Analysis_2023.pbix](UK_Road_Collision_Analysis_2023.pbix). Open it in Power BI Desktop; a data-source reconnection may be required.

## 9. Recommendations for further investigation

These recommendations follow from the descriptive findings. They are not claims that the project itself changed road safety outcomes.

| Finding | Suggested next step |
|---|---|
| Friday and the 17:00 hour had the highest collision counts. | Examine traffic volume and travel patterns by hour and weekday before considering targeted traffic-management measures. |
| Rural collisions had a higher fatal share than urban collisions. | Investigate rural road design, speed, vehicle mix and traffic exposure to understand the difference more fully. |
| 60 mph single carriageways had a higher fatal share than some other speed-limit/road-type groups. | Review these road environments alongside road geometry, traffic volume and vehicle speeds. |
| Darkness with no streetlights had a higher fatal share than daylight. | Examine visibility, lighting provision and other factors that may differ between these collision groups. |
| Flooded roads had a high fatal share but only 179 collisions. | Treat this as a signal for further investigation, not a standalone priority measure; validate with more years of data. |

## 10. Limitations and assumptions

- **No exposure adjustment:** The analysis does not account for traffic volume, vehicle-kilometres, distance travelled, road length, population or number of journeys.
- **No causal inference:** The results show patterns and associations in recorded data. They do not prove that weather, lighting, speed limit or road type caused a collision or its severity.
- **Small categories:** Percentages based on small numbers of records can be unstable.
- **One-year scope:** The analysis covers 2023 only and cannot establish long-term trends.
- **Police-recorded data:** The dataset covers police-recorded personal-injury collisions, not every road incident.
- **Geographic comparisons:** Local authority figures are not adjusted for population, road length or traffic exposure and should not be treated as direct safety rankings.
- **Data preparation detail:** The exact Excel cleaning steps and complete 51-column schema are not currently available in the repository.
- **Dashboard filter:** Page 2's screenshot is filtered to Rural, so its values should not be compared directly with all-area totals without applying the same filter.

## 11. How to reproduce the project

1. Download the 2023 collision-level dataset from the official [DfT Road Safety Open Data page](https://www.gov.uk/government/statistical-data-sets/road-safety-open-data).
2. Inspect and prepare the data in Microsoft Excel. The exact preparation steps are **[TO CONFIRM]**.
3. Import the prepared data into MySQL and create/populate a table named `road_collisions_2023`.
4. Run the queries in [UK_Road_Collision_Analysis_2023.sql](UK_Road_Collision_Analysis_2023.sql).
5. Open [UK_Road_Collision_Analysis_2023.pbix](UK_Road_Collision_Analysis_2023.pbix) in Power BI Desktop.
6. Reconnect the report to the relevant data source if Power BI requests it.
7. Compare headline totals and selected category distributions in Power BI with the SQL outputs.

**Reproduction limitation:** The SQL file contains analysis queries. It does not create the database table, import the source data or provide connection credentials. The original data and Excel preparation workbook are not included in this repository.

## 12. Repository structure

```text
UK-Road-Collision-Analysis-2023/
├── README.md
├── .gitignore
├── UK_Road_Collision_Analysis_2023.sql
├── UK_Road_Collision_Analysis_2023.pbix
├── Screenshot 2026-12-20 222135.png
├── Screenshot 2026-12-21 020034.png
└── docs/
    ├── analysis-findings.md
    ├── data-dictionary.md
    ├── data-notes.md
    └── project-methodology.md
```

The raw dataset and Excel workbook are not currently included.

## 13. Next steps

- Complete and verify the data dictionary against the prepared 51-column table.
- Document the exact Excel preparation and data-quality checks.
- Add a reproducible database setup/import guide if the required steps can be documented.
- Replace local authority codes in the dashboard with readable district names.
- Capture clean dashboard screenshots without recovery notifications or desktop overlays.
- Validate the reported findings against the original dataset and reconcile the 12 records not included in the urban/rural totals.

## Author

**Steven Donkoh**  
[GitHub profile](https://github.com/stevendonkoh)

