# Data Dictionary — Great Britain Road Collision Analysis (2023)

## Scope

This dictionary describes the fields referenced by the project's SQL analysis and supporting documentation. It focuses on the columns used in the analysis rather than listing every field in the original source dataset.

- **Table name:** `road_saftey_collision_analysis`
- **Reported working-table width:** 51 columns
- **Records analysed:** 104,258
- **Reporting period:** 2023
- **Unit of analysis:** One recorded collision

## Fields visible in the project

| Field | Description | Field origin | Notes / verification |
|---|---|---|---|
| `collision_index` | Identifier used to count recorded collisions. | Source field | Exact source type and uniqueness should be verified. |
| `collision_date` | Date on which the collision occurred. | Source field | Used for monthly and weekday analysis. |
| `collision_time` | Time associated with the collision. | Source field | Used as the time value from which the hour grouping is obtained. |
| `severity_label` | Readable collision severity category, such as Slight, Serious or Fatal. | Prepared / derived | Used to group collision records by severity. |
| `day_name` | Day of the week associated with the collision date. | Derived | Day of the week derived from `collision_date`. |
| `hour` | Hour component used for hourly collision analysis. | Derived | Hour extracted from `collision_time`. |
| `time_period` | Grouped time-of-day category used in severity comparisons. | Derived | Groups the hour into a time-of-day category. |
| `urban_or_rural_area` | Urban/rural area classification. | Source field | SQL maps codes 1, 2 and 3 to Urban, Rural and Unallocated. |
| `speed_limit` | Recorded speed limit for the road at the collision location. | Source field | Compared with road type and collision severity. |
| `road_type` | Classification of the road type. | Source field | Compared with speed limit and collision severity. |
| `weather_conditions` | Recorded weather condition at the time of the collision. | Source field | Codes 1–9 are translated into labels in the SQL script. |
| `light_conditions` | Recorded lighting condition at the time of the collision. | Source field | SQL maps selected codes to daylight and darkness categories. Codes used in the SQL script are listed below. |
| `road_surface_conditions` | Recorded road-surface condition. | Source field | Selected codes are translated into readable labels in the SQL script. |
| `junction_detail` | Junction characteristics associated with the collision. | Source field | Used in the junction analysis. |
| `junction_detail_historic` | Historic junction-detail field referenced in the SQL analysis. | Source field / legacy field | Uses a different code structure from `junction_detail`. |
| `local_authority_ons_district` | Local authority district identifier associated with the collision. | Source field | ONS-style district codes used to group collisions by local authority. |

## Category mappings currently visible in SQL

The SQL script explicitly includes these mappings:

### Urban/rural classification

| Code | SQL label |
|---:|---|
| 1 | Urban |
| 2 | Rural |
| 3 | Unallocated |
| Other values | Missing or out of range |

### Weather conditions

| Code | SQL label |
|---:|---|
| 1 | Fine without high winds |
| 2 | Raining without high winds |
| 3 | Snowing without high winds |
| 4 | Fine with high winds |
| 5 | Raining with high winds |
| 6 | Snowing with high winds |
| 7 | Fog or mist |
| 8 | Other |
| 9 | Unknown |

### Lighting conditions

| Code | SQL label |
|---:|---|
| 1 | Daylight |
| 4 | Darkness (streetlights present and lit) |
| 5 | Darkness (streetlights present but unlit) |
| 6 | Darkness (no streetlights) |
| 7 | Darkness (streetlighting unknown) |

The lighting mapping above lists only the codes explicitly present in the current SQL CASE expression. It should not be treated as a complete source-code list.

## Notes

The working table contains 51 columns, but this dictionary lists only the fields referenced in the SQL analysis and supporting documentation. It is not a complete schema export. Where the source distinguishes blank, unknown, not applicable, unallocated and out-of-range values, those categories should not be treated as interchangeable.

## Source reference

The project documents the source as the Department for Transport's STATS19 collision-level data for 2023:

- [Department for Transport — Road Safety Open Data](https://www.gov.uk/government/statistical-data-sets/road-safety-open-data)
- [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)

Confirm the exact downloaded file and its applicable licence statement against the source page before redistribution.
