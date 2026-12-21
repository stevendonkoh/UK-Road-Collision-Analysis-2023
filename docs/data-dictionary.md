# Data Dictionary — Great Britain Road Collision Analysis (2023)

## Scope and verification status

This dictionary documents fields that are explicitly visible in the project's SQL queries or existing documentation. The original source file and prepared Excel workbook are not currently in the repository, so the complete set of 51 working-table columns, their exact data types, null counts and all source definitions could not be independently checked.

**Important:** This is a provisional dictionary, not a verified schema export. Items marked **[TO CONFIRM]** should be checked against the prepared table and the Department for Transport's current STATS19 data guide before the project is presented as fully reproducible.

- **Table name:** `road_collisions_2023`
- **Reported working-table width:** 51 columns
- **Records analysed:** 104,258
- **Reporting period:** 2023
- **Unit of analysis:** One recorded collision

## Fields visible in the project

| Field | Description | Field origin | Notes / verification |
|---|---|---|---|
| `collision_index` | Identifier used to count recorded collisions. | Source field | Exact source type and uniqueness should be verified. |
| `collision_date` | Date on which the collision occurred. | Source field | Used to derive monthly and weekday groupings. Exact type should be verified. |
| `collision_time` | Time associated with the collision. | Source field | **[TO CONFIRM]** Confirm exact source column name; the SQL refers to derived hour fields. |
| `severity_label` | Readable collision severity category, such as Slight, Serious or Fatal. | Prepared / derived | **[TO CONFIRM]** Confirm how this was created and which source field it maps to. |
| `day_name` | Day of the week associated with the collision date. | Derived | **[TO CONFIRM]** Confirm the Excel or SQL transformation used. |
| `hour` | Hour component used for hourly collision analysis. | Derived | **[TO CONFIRM]** Confirm source time field and handling of missing/invalid times. |
| `time_period` | Grouped time-of-day category used in severity comparisons. | Derived | **[TO CONFIRM]** Add the exact hour boundaries and category labels. |
| `urban_or_rural_area` | Urban/rural area classification. | Source field | SQL maps codes 1 and 2 to Urban and Rural, and code 3 to Unallocated. Confirm all source codes against the DfT lookup. |
| `speed_limit` | Recorded speed limit for the road at the collision location. | Source field | Exact units and special/missing codes should be verified. |
| `road_type` | Classification of the road type. | Source field | SQL groups this field with speed limit and severity. Add source-code labels from the official lookup. |
| `weather_conditions` | Recorded weather condition at the time of the collision. | Source field | SQL contains readable mappings for codes 1–9; verify against the applicable STATS19 guide. |
| `light_conditions` | Recorded lighting condition at the time of the collision. | Source field | SQL maps selected codes to daylight and darkness categories. Confirm handling of other codes. |
| `road_surface_conditions` | Recorded road-surface condition. | Source field | **[TO CONFIRM]** Exact field name and complete code mapping should be checked against the table and lookup. |
| `junction_detail` | Junction characteristics associated with the collision. | Source field | SQL analyses junction categories. Confirm the full code mapping. |
| `junction_detail_historic` | Historic junction-detail field referenced in the SQL analysis. | Source field / legacy field | SQL notes that this field uses a different code structure from `junction_detail`. Confirm its provenance and whether it is required in the final model. |
| `local_authority_ons_district` | Local authority district identifier associated with the collision. | Source field | Values are ONS-style district codes. A verified code-to-name lookup is needed for readable labels. |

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

## Information still required for a complete dictionary

To complete and verify this document, compare it with the prepared MySQL table or original source file and add:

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
