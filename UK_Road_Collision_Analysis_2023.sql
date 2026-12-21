-- Project: Great Britain Road Collision Analysis (2023)
-- Purpose: Descriptive SQL analysis of the prepared 2023 collision records.
-- Prerequisite: The road_saftey_collision_analysis table must already exist and be populated.
-- This script contains analysis queries only; it does not create the table or import data.
-- Percentage note: Window-function denominators are partitioned by the category
-- being compared, so the result is generally a within-category severity share.
-- No query logic has been changed as part of this documentation update.

-- How did road collision vary within the year 2023
	-- How many collision occured during the year
SELECT 
	COUNT(collision_index) AS number_of_collision
FROM road_saftey_collision_analysis;

	-- Which month recorded the most collision
SELECT
	DATE_FORMAT(`collision_date`,'%Y-%m') AS month_of_year,
    COUNT(collision_index) AS number_of_collisions
FROM 
	road_saftey_collision_analysis
GROUP BY 
	month_of_year
ORDER BY
	number_of_collisions DESC;
    
-- Which day of the week have the most collisions
SELECT 
	`day_name` AS day_of_the_week,
    COUNT(`collision_index`) AS number_of_collisions
FROM 
	road_saftey_collision_analysis
GROUP BY
	day_of_the_week
ORDER BY
	number_of_collisions DESC;


	-- What hours recorded the most collisions
SELECT
	`hour` AS hour_of_collision,
    `time_period` ,
    COUNT(`collision_index`) AS count_of_collisions
FROM
	road_saftey_collision_analysis
GROUP BY 
	hour_of_collision,
    `time_period`
ORDER BY
	count_of_collisions DESC;
    
    -- Does collision severity vary by time
SELECT 
	`time_period`,
    `severity_label`,
    COUNT(`collision_index`) AS count_of_collisions
FROM
	road_saftey_collision_analysis
GROUP BY
	`time_period`,
    `severity_label`
ORDER  BY
	count_of_collisions DESC;

 -- collision severity percentage by time period
SELECT
	`time_period`,
    `severity_label`,
	ROUND(( COUNT(`collision_index`)/
	SUM(COUNT(`collision_index`)) OVER(
		PARTITION BY `time_period`))*100,2) AS percentage_of_severity
FROM
	road_saftey_collision_analysis
GROUP BY
	`time_period`,
    `severity_label`
ORDER BY
	percentage_of_severity DESC;

 -- Number of collisions per area    
SELECT
	CASE
		WHEN `urban_or_rural_area` = 1 THEN 'Urban'
        WHEN `urban_or_rural_area` = 2 THEN 'Rural'
        WHEN `urban_or_rural_area` = 3 THEN 'unallocated' 
		ELSE 'Missing or out of range'
	END AS Urban_or_rural_area,
    COUNT(`collision_index`) AS count_of_collisions
FROM 
		road_saftey_collision_analysis
GROUP BY
	Urban_or_rural_area
ORDER BY 
	count_of_collisions DESC;

-- Does collision severity differ between rural and urban areas
SELECT
	CASE
		WHEN `urban_or_rural_area` = 1 THEN 'Urban'
        WHEN `urban_or_rural_area` = 2 THEN 'Rural'
	END AS Urban_or_rural_area,
    `severity_label`,
    COUNT(`collision_index`) AS count_of_collisions,
    COUNT(`collision_index`)*100/ SUM(COUNT(`collision_index`))OVER(PARTITION BY
			CASE
				WHEN `urban_or_rural_area` = 1 THEN 'Urban'
				WHEN `urban_or_rural_area` = 2 THEN 'Rural'
			END) AS percentage_of_collision
FROM 
	road_saftey_collision_analysis
WHERE 
	`urban_or_rural_area` IN (1,2)
GROUP BY
	Urban_or_rural_area,
    `severity_label`
ORDER BY
	percentage_of_collision DESC;
    
-- Does speed limit have an association with collision severity
SELECT
	`severity_label`,
    `speed_limit`,
    COUNT(`collision_index`) AS count_of_collisions,
    ROUND(COUNT(`collision_index`)*100/SUM(COUNT(`collision_index`))
		OVER(PARTITION BY `speed_limit`),2) AS percentage_of_collision
FROM 
	road_saftey_collision_analysis
GROUP BY 
	`severity_label`,
    `speed_limit`
ORDER BY
	count_of_collisions DESC;
    
    -- Compare collision frequency and severity across road type and speed-limit combinations.
SELECT 
	`road_type`,
    `speed_limit`,
    COUNT(`collision_index`) AS count_of_collisions
FROM
	road_saftey_collision_analysis
GROUP BY 
	`road_type`,
    `speed_limit`
ORDER BY
	count_of_collisions DESC;
    
    -- How is collision severity associated with speed limit and road types
SELECT 
	`speed_limit`,
    `road_type`,
    `severity_label`,
    COUNT(`collision_index`) AS count_of_collisions,
    ROUND(COUNT(`collision_index`)*100/ SUM(COUNT(`collision_index`))
		OVER(PARTITION BY `road_type` ,`speed_limit`),2) AS percentage_of_collision
FROM 
	road_saftey_collision_analysis
GROUP BY
	`speed_limit`,
    `road_type`,
    `severity_label`
ORDER BY
	count_of_collisions DESC;
    
-- How do weather conditions relate to collision severity
SELECT
	CASE
		WHEN `weather_conditions`=1 THEN 'Fine without high winds'
        WHEN `weather_conditions`=2 THEN 'Raining without high winds'
        WHEN `weather_conditions`=3 THEN 'Snowing without high winds'
        WHEN `weather_conditions`=4 THEN 'Fine with high winds'
        WHEN `weather_conditions`=5 THEN 'Raining with high winds'
        WHEN `weather_conditions`=6 THEN 'Snowing with high winds'
        WHEN `weather_conditions`=7 THEN 'Fog or mist'
        WHEN `weather_conditions`=8 THEN 'Other'
        WHEN `weather_conditions`=9 THEN 'Unknown'
		ELSE 'unexpected code'
	END AS Weather_condition,
    COUNT(`collision_index`) AS count_of_collisions
FROM
	road_saftey_collision_analysis
GROUP BY 
	`weather_conditions`
ORDER BY
	count_of_collisions DESC;
   
   -- Does collision severity differ accross weather conditions?
WITH weather_data AS(
SELECT
	CASE
		WHEN `weather_conditions`=1 THEN 'Fine without high winds'
        WHEN `weather_conditions`=2 THEN 'Raining without high winds'
        WHEN `weather_conditions`=3 THEN 'Snowing without high winds'
        WHEN `weather_conditions`=4 THEN 'Fine with high winds'
        WHEN `weather_conditions`=5 THEN 'Raining with high winds'
        WHEN `weather_conditions`=6 THEN 'Snowing with high winds'
        WHEN `weather_conditions`=7 THEN 'Fog or mist'
        WHEN `weather_conditions`=8 THEN 'Other'
        WHEN `weather_conditions`=9 THEN 'Unknown'
		ELSE 'unexpected code'
	END AS Weather_condition,
    `severity_label`,
    `collision_index`
FROM 
	road_saftey_collision_analysis
    )
SELECT
	Weather_condition,
    `severity_label`,
    COUNT(`collision_index`) AS count_of_collisions,
    ROUND(COUNT(`collision_index`)*100/SUM(COUNT(`collision_index`))
		OVER(PARTITION BY Weather_condition),2) AS percentage_of_collision
FROM 
	weather_data
GROUP BY
	`severity_label`,
    Weather_condition
ORDER BY 
	Weather_condition,
	percentage_of_collision DESC;
    
    -- Does collision severity differ accross lightning conditions
    
WITH light_info AS(
	SELECT
		CASE
			WHEN `light_conditions` = 1 THEN 'Daylight'
            WHEN `light_conditions` = 4 THEN 'Darkness (streetlights present and lit)'
            WHEN `light_conditions` = 5 THEN 'Darkness (streetlights present but unlit)'
            WHEN `light_conditions` = 6 THEN 'Darkness (no streetlights)'
            WHEN `light_conditions` = 7 THEN 'Darkness (streetlighting unknown)'
		END AS Light_condition,
        `severity_label`,
        `collision_index`
	FROM
		road_saftey_collision_analysis
)
SELECT
	`severity_label`,
    Light_condition,
    COUNT(`collision_index`) AS count_of_collisions,
   ROUND( COUNT(`collision_index`) *100/
    SUM(COUNT(`collision_index`))OVER(PARTITION BY Light_condition),2) AS percentage_of_collision
FROM
	light_info
GROUP BY
	`severity_label`,
    Light_condition
ORDER BY
	Light_condition,
	percentage_of_collision DESC;
    
    -- Does collision severity vary accross road surface conditions?
WITH road_surface_info AS(
SELECT 
	CASE 
		WHEN `road_surface_conditions`= -1 THEN 'Missing Data'
        WHEN `road_surface_conditions` = 1 THEN 'Dry'
        WHEN `road_surface_conditions` = 2 THEN 'Wet/Damp'
        WHEN `road_surface_conditions` = 3 THEN 'Snow'
        WHEN `road_surface_conditions` = 4 THEN 'Frost/Ice'
        WHEN `road_surface_conditions` = 5 THEN 'Flood'
        WHEN `road_surface_conditions` = 9 THEN 'Unknown(self_reported)'
        ELSE 'unverified'
	END AS road_condition,
    `severity_label`,
    `collision_index`
FROM 
	road_saftey_collision_analysis
)
SELECT
	road_condition,
    `severity_label`,
    COUNT(`collision_index`) AS count_of_collisions,
    ROUND(COUNT(`collision_index`)*100.0/
    SUM(COUNT(`collision_index`))OVER(PARTITION BY road_condition),2) AS percentage_of_collision
FROM 
	road_surface_info
GROUP BY
	`severity_label`,
    road_condition
ORDER BY 
	road_condition,
    percentage_of_collision DESC;
    
    -- How do junction characteristics relate to collision frequency and severity
WITH junction_characteristics AS(
SELECT
	CASE
		WHEN `junction_detail` = -1 THEN 'Unknown '
        WHEN `junction_detail` = 0 THEN 'Not at or within 20 mteter of junc'
        WHEN `junction_detail` = 13 THEN 'T or staggered junction'
        WHEN `junction_detail` = 16 THEN 'Cross road'
        WHEN `junction_detail` = 17 THEN 'Junction with more than 4 arms'
        WHEN `junction_detail` = 18 THEN 'Using private drive or entrance'
        WHEN `junction_detail` = 19 THEN 'Other'
        WHEN `junction_detail` = 99 THEN 'Unknown'
        ELSE 'unexpected code'
	END AS Junc_detail,
    CASE
		WHEN `junction_detail_historic` = -1 THEN 'Data missing'
        WHEN `junction_detail_historic` = 0 THEN 'Not at or within 20 meters of a junction'
        WHEN `junction_detail_historic` = 1 THEN 'Round about'
        WHEN `junction_detail_historic` = 2 THEN 'Mini round-about'
        WHEN `junction_detail_historic` = 3 THEN 'T or staggered junction'
        WHEN `junction_detail_historic` = 5 THEN 'slip road'
        WHEN `junction_detail_historic` = 6 THEN 'Crossroads'
        WHEN `junction_detail_historic` = 7 THEN 'Junction with more than 4 arms'
        WHEN `junction_detail_historic` = 8 THEN 'Usind private drive or entrance'
        WHEN `junction_detail_historic` = 9 THEN 'Others'
        WHEN `junction_detail_historic` = 99 THEN 'Unknown'
        ELSE 'unexpected code'
	END AS junc_detail_historic,
    `severity_label`,
    `collision_index`
FROM 
	road_saftey_collision_analysis
)
SELECT
	junc_detail,
    junc_detail_historic,
    `severity_label`,
    COUNT(`collision_index`) AS count_of_collisions,
   ROUND( COUNT(`collision_index`)*100/
    SUM(COUNT(`collision_index`))OVER(PARTITION BY junc_detail,junc_detail_historic),2) AS percentage_of_collisions
    
FROM
	junction_characteristics
GROUP BY 
	junc_detail,
    `severity_label`,
    junc_detail_historic
ORDER BY 
	junc_detail,
    percentage_of_collisions DESC;
    
    -- How do geographical areas relate to collision frequency and severity
SELECT
	`local_authority_ons_district`,
    `severity_label`,
    COUNT(`collision_index`) AS count_of_collisions,
    ROUND(
		COUNT(`collision_index`) *100/
		SUM(COUNT(`collision_index`))OVER(PARTITION BY `local_authority_ons_district`),
        2) AS percentage_of_collision
FROM
	road_saftey_collision_analysis
GROUP BY
	`local_authority_ons_district`,
    `severity_label`
ORDER BY 
	percentage_of_collision DESC;

SELECT
	`local_authority_ons_district`,
	COUNT(`collision_index`) AS count_of_collisions,
    SUM(
		CASE
			WHEN `severity_label` = 'Fatal' THEN 1
            ELSE 0
		END
    ) AS Fatal_collisions,
    ROUND(SUM(
		CASE
			WHEN `severity_label` = 'Fatal' THEN 1
            ELSE 0
		END
    )*100/
	COUNT(`collision_index`),2) AS Fatal_collision_percentage
FROM
	road_saftey_collision_analysis
GROUP BY 
	`local_authority_ons_district`
HAVING
	COUNT(`collision_index`) >= 100
ORDER BY
	Fatal_collision_percentage DESC;
    
    
    
   
    