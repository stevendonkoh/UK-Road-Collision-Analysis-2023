# UK Road Collision Analysis (2023)

An end-to-end data analysis project exploring road collisions recorded across the United Kingdom during 2023. The project uses SQL for data exploration and validation, and Power BI to communicate patterns in collision frequency and severity.

## Project overview

**Dataset:** 104,258 recorded collisions  
**Period:** January–December 2023  
**Tools:** MySQL, Power BI, DAX, CSV  
**Focus:** Collision frequency, severity, time patterns, road and environmental conditions, junction characteristics, and geography.

## Objectives

- Examine when collisions occur most frequently.
- Compare slight, serious, and fatal collision outcomes.
- Explore how severity distributions vary by urban/rural setting, speed limit, weather, lighting, road surface, and junction type.
- Identify local authority areas with the highest recorded collision counts.
- Present the findings in an interactive Power BI report.

## Dashboard

The Power BI report is organised into two pages:

1. **Collision Overview** — headline collision KPIs, monthly trend, severity distribution, weekday and hourly patterns, and urban/rural comparison.
2. **Severity & Contributing Factors** — severity breakdowns by speed limit, weather, lighting, road surface, junction characteristics, and local authority.

Dashboard screenshots and the Power BI report are included in this repository. Open the `.pbix` file in Power BI Desktop to explore the report interactively.

## Key findings

- **104,258** collisions were recorded in the dataset.
- Slight collisions accounted for **79,298 (76.06%)**; serious collisions **23,438 (22.48%)**; and fatal collisions **1,522 (1.46%)**.
- **June** recorded the highest monthly collision count (9,750), while **February** recorded the lowest (7,558).
- **Friday** had the highest number of collisions (17,118); **Sunday** had the lowest (11,699).
- The busiest hour was **17:00**, with 9,216 collisions.
- Urban areas recorded more collisions overall (70,312), while rural collisions had a higher fatal share (2.81%) than urban collisions (0.81%).
- Among the supplied speed-limit/road-type combinations, 60 mph single carriageways had the highest fatal proportion (4.10%).
- Darkness on roads without street lighting had a higher fatal proportion (4.28%) than daylight collisions (1.20%).
- Flooded road surfaces showed a 4.47% fatal proportion, but this was based on only 179 collisions and 8 fatal outcomes.
- Away from junctions or more than 20 metres from a junction recorded the largest frequency (42,978). Among named junction types, T/staggered junctions were most frequent (29,039).

More detailed results and interpretation are provided in [analysis findings](docs/analysis-findings.md).

## Repository contents

- `UK_Road_Collision_Analysis_2023.sql` — SQL analysis queries.
- `UK_Road_Collision_Analysis_2023.pbix` — interactive Power BI report.
- Dashboard screenshots — visual previews of the report.
- `docs/analysis-findings.md` — detailed findings and interpretation.
- `docs/data-notes.md` — data handling notes, caveats, and reproducibility information.

The source CSV is not currently included because GitHub's standard browser uploader rejected it for being too large. It can be added later using Git Large File Storage (Git LFS), subject to the dataset's redistribution terms.

## Method

1. Load the 2023 collision records from CSV.
2. Inspect and prepare fields for analysis.
3. Use SQL aggregations and conditional calculations to answer the analysis questions.
4. Build DAX measures and descriptive categories in Power BI.
5. Compare dashboard outputs against SQL results.

## Important interpretation notes

- These results describe recorded collisions, not the risk per trip, driver, vehicle, or kilometre travelled. Traffic exposure is not adjusted for.
- Percentages are distributions among recorded collisions within the relevant category, unless otherwise stated.
- A high percentage from a small category should be interpreted cautiously. For example, the flooded-road fatal proportion is based on a small number of collisions.
- Associations between conditions and severity do not establish causation.
- Local authority comparisons reflect recorded collision counts and should not be interpreted as population- or traffic-adjusted risk rankings.

## Data source and licensing

The dataset used for this project is a 2023 UK road-collision dataset based on STATS19 records. **The exact download URL and applicable licence/redistribution statement still need to be added.** Please check the original source terms before redistributing the CSV publicly.

## Author

**Steven Donkoh**  
GitHub: [@stevendonkoh](https://github.com/stevendonkoh)
