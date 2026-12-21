# Data Notes

## Dataset

- Coverage: United Kingdom, calendar year 2023.
- Records analysed: 104,258 collision rows.
- Fields: 51 columns in the supplied CSV.
- Geographic identifier used: `local_authority_ons_district`.

## Files

The SQL script contains the analysis queries. The Power BI report contains two report pages: Collision Overview and Severity & Contributing Factors.

The CSV is currently omitted from the public repository because the standard GitHub browser upload rejected it as too large. The original local copy should be retained. Before adding it with Git LFS or another hosting method, confirm the source dataset's licence and redistribution permissions.

## Data handling and interpretation

- Preserve collision identifiers as text where their format may contain leading zeros or mixed characters.
- Treat missing, unknown, and unallocated categories distinctly where the source data provides those distinctions.
- Check the denominator when interpreting percentages: the analysis generally calculates severity shares within each category.
- A category with a high percentage but very few records should not be compared uncritically with a large category.
- Collision counts and severity proportions are not exposure-adjusted rates. They do not account for traffic volume, distance travelled, population, road length, or number of journeys.

## Reproducibility

1. Obtain the 2023 collision dataset from its original authorised source.
2. Load the CSV into a SQL database.
3. Run the queries in `UK_Road_Collision_Analysis_2023.sql`.
4. Open the Power BI file in Power BI Desktop and reconnect the data source if prompted.
5. Validate key totals and distributions against the SQL results.

## Source details still to be completed

The project owner should add the exact dataset download URL and the source's licence/terms here before publishing or redistributing the raw CSV.
