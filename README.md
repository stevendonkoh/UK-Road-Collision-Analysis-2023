# UK Road Collision Analysis (2023)

An end-to-end data analysis project exploring road collisions recorded across the United Kingdom during 2023. SQL was used to investigate and validate patterns, while Power BI was used to present the findings in an interactive report.

## Project overview

| Item | Description |
|---|---|
| Period | January–December 2023 |
| Records analysed | 104,258 collisions |
| Tools | MySQL, Power BI, DAX, CSV |
| Main focus | Collision frequency and severity, time patterns, road and environmental conditions, junctions, and geography |

## Project objectives

- Identify when collisions occur most frequently.
- Compare slight, serious, and fatal collision outcomes.
- Examine severity patterns across urban/rural areas, speed limits, weather, lighting, road surfaces, and junction types.
- Explore collision distribution across local authority districts.
- Communicate findings through an interactive Power BI dashboard.

## Power BI dashboard

The report contains two pages:

1. **Collision Overview** — headline KPIs, monthly trend, severity distribution, weekday and hourly patterns, and urban/rural comparison.
2. **Severity & Contributing Factors** — severity breakdowns by speed limit, weather, lighting, road surface, junction characteristics, and local authority.

### Dashboard preview

**Collision Overview**

![Collision Overview dashboard](Screenshot%202026-12-20%20222135.png)

**Severity & Contributing Factors**

![Severity and contributing factors dashboard](Screenshot%202026-12-21%20020034.png)

Open [UK_Road_Collision_Analysis_2023.pbix](UK_Road_Collision_Analysis_2023.pbix) in Power BI Desktop to interact with the report.

## Key findings

- **104,258** collisions were recorded.
- Slight collisions accounted for **79,298 (76.06%)**; serious collisions **23,438 (22.48%)**; fatal collisions **1,522 (1.46%)**.
- **June** had the highest monthly count (9,750), while **February** had the lowest (7,558).
- **Friday** had the highest weekday count (17,118); **Sunday** had the lowest (11,699).
- The busiest hour was **17:00**, with 9,216 collisions.
- Urban areas recorded more collisions overall (70,312), while rural collisions had a higher fatal share (2.81%) than urban collisions (0.81%).
- Among the speed-limit/road-type combinations examined, 60 mph single carriageways had the highest fatal proportion (4.10%).
- Darkness on roads without streetlights had a higher fatal proportion (4.28%) than daylight collisions (1.20%).
- Flooded road surfaces had a 4.47% fatal proportion, based on 179 collisions and 8 fatal outcomes.
- Away from junctions or more than 20 metres from a junction recorded the largest frequency (42,978). Among named junction types, T/staggered junctions were most frequent (29,039).

See [detailed analysis findings](docs/analysis-findings.md) and [data notes](docs/data-notes.md).

## Files in this repository

- [SQL analysis script](UK_Road_Collision_Analysis_2023.sql)
- [Power BI report](UK_Road_Collision_Analysis_2023.pbix)
- [Collision Overview screenshot](Screenshot%202026-12-20%20222135.png)
- [Severity & Contributing Factors screenshot](Screenshot%202026-12-21%20020034.png)
- [Detailed analysis findings](docs/analysis-findings.md)
- [Data notes and limitations](docs/data-notes.md)

The source CSV is not currently included because GitHub's standard browser uploader rejected it as too large. The original local copy should be retained. It can be added later using Git Large File Storage (Git LFS), subject to the dataset's redistribution terms.

## Methodology

1. Load and inspect the 2023 collision records from CSV.
2. Prepare and interpret relevant fields.
3. Use SQL aggregations, conditional logic, and window functions to answer the analysis questions.
4. Build DAX measures and descriptive categories in Power BI.
5. Compare dashboard outputs against SQL results.

## Interpretation and limitations

- These results describe recorded collisions, not risk per trip, driver, vehicle, or kilometre travelled. Traffic exposure is not adjusted for.
- Percentages represent distributions among recorded collisions within the relevant category, unless stated otherwise.
- High percentages from small categories require caution. For example, the flooded-road fatal proportion is based on only eight fatal outcomes.
- Associations between road conditions and severity do not establish causation.
- Local authority comparisons are not adjusted for population, road length, or traffic volume.

## Data source and licensing

The dataset used is a 2023 UK road-collision dataset based on STATS19 records. The exact download URL and applicable licence/redistribution statement have not yet been added. Check the original source terms before redistributing the CSV publicly.

## Author

**Steven Donkoh**  
[GitHub profile](https://github.com/stevendonkoh)
