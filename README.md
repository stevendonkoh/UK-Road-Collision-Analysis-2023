# Great Britain Road Collision Analysis (2023)

An end-to-end data analytics portfolio project examining police-recorded road collisions across **Great Britain** during 2023. The project uses **Microsoft Excel** for data inspection and preparation, **MySQL** for structured analysis, and **Power BI** for interactive reporting.

> **Geographic note:** The official STATS19 collision dataset covers Great Britain (England, Scotland and Wales), not Northern Ireland. The repository name retains the original project title, but the analysis and documentation use the more precise geographic description.

## Project at a glance

| Project detail | Description |
|---|---|
| Project type | End-to-end data analysis / business intelligence |
| Subject | Road collision frequency and severity |
| Reporting period | 1 January–31 December 2023 |
| Records analysed | 104,258 collision records |
| Working analysis table | 51 columns, including prepared/derived fields |
| Data preparation | Microsoft Excel |
| Querying and analysis | MySQL |
| Visualisation | Microsoft Power BI |
| Measures and calculations | DAX |
| Dataset | UK Department for Transport STATS19 collision data |

## 1. Business problem

Road safety authorities and transport planners need to understand not only how many collisions occur, but also where and when they happen and which recorded road, environmental and junction conditions are associated with more severe outcomes.

A large collision dataset can be difficult to interpret in its original coded form. This project turns the 2023 collision records into a set of descriptive analyses and an interactive dashboard that makes patterns easier to explore.

The project is exploratory and descriptive. It does not estimate the probability of a collision per journey or prove that any single condition causes a collision or a particular level of severity.

## 2. Project objectives

The analysis was designed to answer the following questions:

1. How many collisions were recorded during 2023?
2. Which months, days of the week and hours recorded the most collisions?
3. How does collision severity vary across different periods of the day?
4. How do collision frequency and severity compare between urban and rural areas?
5. How does the severity distribution vary across speed limits and road types?
6. How do recorded weather conditions relate to collision severity?
7. How do lighting conditions relate to collision severity?
8. How do road-surface conditions relate to collision severity?
9. How do junction characteristics relate to collision frequency and severity?
10. How do collision frequency and severity vary across local authority districts?

## 3. Tools and technologies

| Tool | Role in the project |
|---|---|
| **Microsoft Excel** | Initial inspection and preparation of the collision data before analysis. |
| **MySQL** | Querying the prepared dataset, grouping records, calculating counts and percentages, translating coded values into readable categories, and comparing severity distributions. |
| **Microsoft Power BI** | Building the interactive report and presenting the analysis through charts, KPIs and report pages. |
| **DAX** | Creating report calculations and measures used in the Power BI analysis. |

**File-format clarification:** CSV is the format of the source data file; it is not an analytical tool used in this project.

## 4. Dataset

The project uses the Department for Transport's 2023 STATS19 collision-level dataset. The source records are police-reported personal-injury road collisions across Great Britain.

- **Reporting year:** 2023
- **Analytical grain:** One record per collision
- **Records analysed:** 104,258
- **Working table:** `road_collisions_2023`
- **Working-table fields:** 51 columns in the prepared project dataset, including additional descriptive or derived fields used during analysis.

The analysis uses fields covering collision date and time, collision severity, urban/rural classification, speed limit, road type, weather, light conditions, road surface, junction characteristics and local authority district.

Examples of prepared or derived fields used in the SQL analysis include `severity_label`, `day_name`, `hour` and `time_period`. The SQL script also translates selected numeric source codes into human-readable categories for interpretation.

**Official source:** [Department for Transport — Road Safety Open Data](https://www.gov.uk/government/statistical-data-sets/road-safety-open-data). The individual 2023 collision file is listed under the 2023 downloads. The direct source file is [dft-road-casualty-statistics-collision-2023.csv](https://data.dft.gov.uk/road-accidents-safety-data/dft-road-casualty-statistics-collision-2023.csv).

**Licence:** The Road Safety Data catalogue identifies the dataset as available under the [Open Government Licence](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/). Refer to the source page and licence terms when reusing the data.

## 5. Data preparation and analysis workflow

The project followed this workflow:

1. **Source the data:** Obtain the 2023 collision-level dataset from the Department for Transport.
2. **Inspect and prepare in Excel:** Review the dataset structure, inspect fields and data types, and prepare the working data for analysis.
3. **Load into MySQL:** Store the prepared records in the `road_collisions_2023` table.
4. **Analyse with SQL:** Use aggregations, conditional expressions, common table expressions and window functions to answer the project questions.
5. **Build the Power BI report:** Present the results in two report pages and use DAX for report calculations.
6. **Review the outputs:** Compare headline totals and category distributions with the SQL analysis and interpret percentages alongside their underlying counts.

For a fuller description of the workflow and analytical approach, see [Project Methodology](docs/project-methodology.md).

## 6. Power BI dashboard

The report is organised into two pages.

### Page 1 — Collision Overview

This page provides a high-level view of the collision dataset, including:

- Total collision KPI
- Collision severity distribution
- Monthly collision trend
- Collisions by day of the week
- Collisions by hour
- Urban and rural collision comparison

### Page 2 — Severity & Contributing Factors

This page examines how collision severity is distributed across selected conditions and locations, including:

- Speed limits and road types
- Weather conditions
- Lighting conditions
- Road-surface conditions
- Junction characteristics
- Local authority districts

### Dashboard screenshots

**Collision Overview**

![Collision Overview dashboard](Screenshot%202026-12-20%20222135.png)

**Severity & Contributing Factors**

![Severity and contributing factors dashboard](Screenshot%202026-12-21%20020034.png)

Open the [Power BI report](UK_Road_Collision_Analysis_2023.pbix) in Power BI Desktop to explore the report.

## 7. Key findings

### Overall severity

A total of **104,258 collisions** were analysed.

| Severity | Collisions | Share |
|---|---:|---:|
| Slight | 79,298 | 76.06% |
| Serious | 23,438 | 22.48% |
| Fatal | 1,522 | 1.46% |
| **Total** | **104,258** | **100.00%** |

### Time patterns

- **June** recorded the most collisions (9,750), while **February** recorded the fewest (7,558).
- **Friday** had the highest weekday total (17,118); **Sunday** had the lowest (11,699).
- **17:00** was the busiest hour, with 9,216 collisions.
- Dawn had the highest fatal share among the time-of-day groups shown in the analysis (3.35%).

### Location and road context

- Urban areas recorded 70,312 collisions and rural areas recorded 33,934.
- The fatal share was higher in rural collisions (2.81%) than in urban collisions (0.81%).
- Among the speed-limit/road-type combinations examined, 60 mph single carriageways had a fatal share of 4.10%.
- Darkness with no streetlights had a fatal share of 4.28%, compared with 1.20% in daylight.
- Flooded road surfaces had a fatal share of 4.47%, representing 8 fatal collisions among 179 collisions.
- The largest junction-related frequency was recorded away from a junction or not at/within 20 metres of one (42,978). Among named junction types, T/staggered junctions were most frequent (29,039).

These are descriptive findings from the recorded collision data. Percentages should always be interpreted alongside the number of records in each category.

See [Detailed Analysis Findings](docs/analysis-findings.md) for the full breakdown and interpretation.

## 8. Recommendations and practical implications

The results suggest several areas that road-safety stakeholders may wish to investigate further:

- **Prioritise time-based investigation:** The higher collision volumes around weekday travel periods and the 17:00 peak can inform more detailed traffic-management and safety studies.
- **Investigate rural road severity:** The higher fatal share in rural collisions warrants further examination alongside traffic exposure, road design and travel speeds.
- **Review higher-speed road environments:** The observed severity patterns on higher-speed single carriageways support further engineering and enforcement research.
- **Assess visibility conditions:** The difference between daylight and unlit-darkness severity shares supports further investigation of visibility, road design and lighting.
- **Treat small categories cautiously:** The flooded-road result is based on a small number of records and should not be used alone to set priorities.

These are directions for further investigation, not causal conclusions or policy prescriptions established by this analysis.

## 9. Limitations

- **No exposure adjustment:** Counts and severity shares are not rates per journey, vehicle, kilometre travelled or road length.
- **No causal inference:** The analysis identifies associations in recorded data; it cannot show that weather, lighting, road type or another factor caused a collision or its severity.
- **Small-category effects:** Percentages from categories with few records can change substantially with a small number of additional cases.
- **Geographic comparability:** Local authority results are not adjusted for population, traffic volume, road length or differences in reporting context.
- **Police-reported data:** The dataset represents collisions reported to and recorded by the police and should not be interpreted as a complete record of every road incident.
- **Descriptive scope:** The project analyses one calendar year and does not establish long-term trends or evaluate the effect of a road-safety intervention.

## 10. Repository contents

| File | Description |
|---|---|
| [Power BI report](UK_Road_Collision_Analysis_2023.pbix) | Interactive two-page Power BI report. |
| [SQL analysis script](UK_Road_Collision_Analysis_2023.sql) | SQL queries used for the ten analysis themes. |
| [Collision Overview screenshot](Screenshot%202026-12-20%20222135.png) | Preview of dashboard page 1. |
| [Severity & Contributing Factors screenshot](Screenshot%202026-12-21%20020034.png) | Preview of dashboard page 2. |
| [Project Methodology](docs/project-methodology.md) | Project workflow, analysis design and technical approach. |
| [Analysis Findings](docs/analysis-findings.md) | Detailed results and interpretations. |
| [Data Notes](docs/data-notes.md) | Dataset details, preparation notes, reproducibility and limitations. |

The raw data file is not included in this repository at present. Use the official Department for Transport source linked above to obtain the dataset. This avoids maintaining a separate copy of the source data in the repository.

## 11. Reproducing the project

1. Download the 2023 collision dataset from the official [Department for Transport data page](https://www.gov.uk/government/statistical-data-sets/road-safety-open-data).
2. Inspect and prepare the data in Microsoft Excel.
3. Import the prepared data into MySQL and name the table `road_collisions_2023`.
4. Run the queries in [UK_Road_Collision_Analysis_2023.sql](UK_Road_Collision_Analysis_2023.sql). The script assumes that the table has already been created and loaded; it does not create the table or import the source file.
5. Open [UK_Road_Collision_Analysis_2023.pbix](UK_Road_Collision_Analysis_2023.pbix) in Power BI Desktop. If prompted, reconnect the report to the relevant data source.
6. Compare the report totals and distributions with the SQL outputs.

See [Data Notes](docs/data-notes.md) for additional details.

## Author

**Steven Donkoh**  
[GitHub profile](https://github.com/stevendonkoh)
