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
| `collision_date` | Date on which the collision occurred. | Source field | Used to derive monthly and weekday groupings. Used for monthly and weekday analysis. |
| `collision_time` | Time associated with the collision. | Source field | Used as the time value from which the hour grouping is obtained. |
| `severity_label` | Readable collision severity category, such as Slight, Serious or Fatal. | Prepared / derived | Readable collision severity category used in the analysis. |
| `day_name` | Day of the week associated with the collision date. | Derived | Day of the week derived from the collision date. |
| `hour` | Hour component used for hourly collision analysis. | Derived | Hour component used for hourly collision analysis. |
| `time_period` | Grouped time-of-day category used in severity comparisons. | Derived | Grouped time-of-day category used in severity comparisons. |
| `urban_or_rural_area` | Urban/rural area classification. | Source field | SQL maps codes 1 and 2 to Urban and Rural, and code 3 to Unallocated. Codes are grouped into the labels shown. |
| `speed_limit` | Recorded speed limit for the road at the collision location. | Source field | Recorded road speed limit. |
| `road_type` | Classification of the road type. | Source field | SQL groups this field with speed limit and severity. Road classification used in comparisons with speed limit and severity. |
| `weather_conditions` | Recorded weather condition at the time of the collision. | Source field | SQL contains readable mappings for codes 1–9; Codes are translated into the labels shown in the SQL script. |
| `light_conditions` | Recorded lighting condition at the time of the collision. | Source field | SQL maps selected codes to daylight and darkness categories. Codes used in the SQL script are listed below. |
| `road_surface_conditions` | Recorded road-surface condition. | Source field | Recorded road-surface condition; the SQL script translates the codes used in the analysis into readable labels. |
| `junction_detail` | Junction characteristics associated with the collision. | Source field | SQL analyses junction categories. Junction characteristics used in the junction analysis. |
| `junction_detail_historic` | Historic junction-detail field referenced in the SQL analysis. | Source field / legacy field | SQL notes that this field uses a different code structure from `junction_detail`. Historic junction classification referenced in the SQL analysis. |
| `local_authority_ons_district` | Local authority district identifier associated with the collision. | Source field | Values are ONS-style district codes. Contains ONS-style district identifiers used to group collisions by local authority. |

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

The table contains additional source fields beyond the analysis fields listed above. The dictionary is intended as a reference to the fields used in the SQL analysis.

- All 51 exact column names.
- Data type for each column.
- Plain-English definition and unit, where relevant.
- Source field versus derived field.
- Valid values and official code labels.
- Missing-value and special-code meanings.
- Whether the field is used in the SQL analysis or Power BI report.

Do not assume that blank, unknown, not applicable, unallocated and out-of-range values mean the same thing. Keep those categories distinct where the source defines them separately.

## Source reference

The project documents the source as the Department for Transport's STATS19 collision-level data for 2023:

- [Department for Transport — Road Safety Open Data](https://www.gov.uk/government/statistical-data-sets/road-safety-open-data)
- [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)

Confirm the exact downloaded file and its applicable licence statement against the source page before redistribution.
