CREATE TABLE fact_energy AS
SELECT
    r.building_id,
    r.meter AS meter_id,
    r.timestamp,
    CASE 
        WHEN r.meter_reading < 0 THEN NULL
        ELSE r.meter_reading
    END AS meter_reading,
    w.air_temperature
FROM raw_meter_readings r
JOIN raw_building_metadata b
    ON r.building_id = b.building_id
LEFT JOIN raw_weather w
    ON b.site_id = w.site_id
    AND r.timestamp = w.timestamp
WHERE r.timestamp >= '2016-01-01'
  AND r.timestamp <  '2017-01-01';


SELECT * FROM fact_energy LIMIT 10;