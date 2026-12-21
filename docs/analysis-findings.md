# Detailed Analysis Findings

## 1. Scope and overall collision severity

The project analyses **104,258 police-recorded road collisions** across Great Britain during 2023.

| Severity | Collisions | Share of all collisions |
|---|---:|---:|
| Slight | 79,298 | 76.06% |
| Serious | 23,438 | 22.48% |
| Fatal | 1,522 | 1.46% |
| **Total** | **104,258** | **100.00%** |

Slight collisions make up the largest share of the records. Fatal collisions account for a much smaller proportion of the total, but their distribution across conditions is important to examine carefully.

## 2. When did collisions occur?

### Monthly distribution

| Month | Collisions |
|---|---:|
| January | 8,754 |
| February | 7,558 |
| March | 8,183 |
| April | 7,750 |
| May | 9,075 |
| June | 9,750 |
| July | 9,162 |
| August | 8,417 |
| September | 9,017 |
| October | 9,143 |
| November | 9,161 |
| December | 8,288 |

June recorded the highest monthly count (9,750), while February recorded the lowest (7,558). The difference was 2,192 collisions.

### Day of the week

- Friday recorded the highest count: **17,118**.
- Sunday recorded the lowest count: **11,699**.

This describes the number of recorded collisions by weekday. It does not account for differences in traffic volume or travel behaviour across days.

### Hour of the day

| Hour | Collisions |
|---|---:|
| 17:00 | 9,216 |
| 16:00 | 8,679 |
| 15:00 | 8,589 |
| 08:00 | 6,598 |

The highest hourly count occurred at 17:00, with elevated counts also visible during the afternoon. The 08:00 count indicates a morning peak as well.

## 3. Does severity vary by time of day?

| Period | Slight | Serious | Fatal |
|---|---:|---:|---:|
| Dawn | 69.16% | 27.49% | 3.35% |
| Morning | 77.92% | 20.88% | 1.20% |
| Afternoon | 76.27% | 22.46% | 1.27% |
| Evening | 75.75% | 22.78% | 1.47% |

Dawn had the highest fatal share (3.35%) and serious share (27.49%) among the time periods shown. This is a distribution within each time category, not a measure of risk per journey or hour of travel.

## 4. Urban and rural comparison

| Area | Total collisions | Slight | Serious | Fatal |
|---|---:|---:|---:|---:|
| Urban | 70,312 | 78.57% | 20.62% | 0.81% |
| Rural | 33,934 | 70.85% | 26.34% | 2.81% |

Urban areas recorded more collisions overall. However, rural collisions had a higher fatal share (2.81%) than urban collisions (0.81%).

The result highlights a difference in severity distribution. It does not establish that rural roads have a higher collision risk per journey because the analysis does not include traffic exposure, journey counts or distance travelled.

## 5. Speed limits and road types

The 30 mph single-carriageway combination recorded the largest collision count (43,550).

Among the speed-limit and road-type combinations examined, 60 mph single carriageways had the highest fatal share (4.10%), followed by 50 mph single carriageways (3.63%). For single carriageways, the fatal share increased across the listed speed-limit categories from 0.52% at 20 mph to 4.10% at 60 mph.

These percentages describe severity among collisions in each group. They are not collision rates per vehicle, journey or kilometre travelled. The pattern should therefore be interpreted as an association in the recorded data.

## 6. Weather conditions

Raining with high winds had the highest fatal share among the listed weather categories (2.61%), followed by fine weather with high winds (2.46%).

Fine weather without high winds accounted for the largest fatal count (1,241). A high count in a common weather category can reflect the larger number of collisions recorded under that condition; it does not necessarily indicate a higher fatal proportion.

Small categories, such as snow with high winds (42 collisions), should be interpreted cautiously.

## 7. Lighting conditions

Darkness with no streetlights had a fatal share of **4.28%**, compared with **1.20%** in daylight.

This difference may warrant further investigation into visibility, road design and lighting. The analysis does not isolate lighting from other factors and cannot establish that lighting conditions caused the observed severity difference.

## 8. Road-surface conditions

Flooded road surfaces had the highest fatal share (**4.47%**). This represented 8 fatal collisions among 179 collisions in that category.

Dry roads recorded the largest fatal count (1,020), followed by wet or damp roads (472). The flooded-road percentage is based on a comparatively small group, so it should not be interpreted without considering the underlying count.

## 9. Junction characteristics

The largest frequency was recorded for collisions away from a junction or not at/within 20 metres of a junction: **42,978**.

Among named junction types:
- T or staggered junctions: **29,039**
- Crossroads: **9,507**
- Roundabouts: **7,545**

The fatal share was 2.28% away from junctions and 2.22% at slip roads, the highest among the named junction categories supplied. Mini-roundabouts had the lowest fatal share (0.32%).

The SQL analysis includes both `junction_detail` and `junction_detail_historic`. These fields use different code structures, so the labels and categories should be interpreted with their respective source definitions in mind.

## 10. Local authority districts

The geographic analysis uses the `local_authority_ons_district` identifier.

Examples of districts with high collision counts included:
- Birmingham: 2,199
- Leeds: 1,464
- Westminster: 1,242
- North Yorkshire: 1,129

The analysis also calculates fatal collision counts and fatal shares by district, applying a minimum threshold of 100 collisions in one query. This reduces the influence of very small denominators when comparing percentages.

Local authority totals and percentages are not adjusted for population, road length, traffic volume or number of journeys. They should not be interpreted as a direct ranking of road safety performance.

## 11. Overall interpretation

The findings show that collision frequency and collision severity do not always follow the same pattern. Urban areas account for more recorded collisions, while rural collisions have a higher fatal share. Some higher-speed, unlit and adverse-condition categories also show larger fatal proportions.

The most useful conclusion is not that one factor alone causes severe collisions. Rather, the analysis identifies patterns that can guide more detailed investigation, ideally using traffic exposure, road design, vehicle, casualty and longer-term trend data.

## Interpretation safeguards

- All percentages should be read with their denominator and underlying collision count.
- Small groups can produce unstable percentages.
- The analysis is descriptive and does not establish causation.
- The results are not exposure-adjusted rates.
- The dataset covers police-recorded personal-injury collisions and should not be treated as a record of every road incident.
