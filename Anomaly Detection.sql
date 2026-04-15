CREATE VIEW baseline_energy AS
SELECT
    building_id,
    hour,
    AVG(meter_reading) AS avg_energy
FROM fact_energy
WHERE meter_reading IS NOT NULL
GROUP BY building_id, hour;

CREATE VIEW energy_anomalies AS
SELECT
    f.building_id,
    f.timestamp,
    f.hour,
    f.meter_reading,
    b.avg_energy,
    CASE
        WHEN f.meter_reading > 2 * b.avg_energy THEN 'High Spike'
        WHEN f.meter_reading < 0.5 * b.avg_energy THEN 'Low Dip'
        ELSE 'Normal'
    END AS anomaly_flag
FROM fact_energy f
JOIN baseline_energy b
    ON f.building_id = b.building_id
    AND f.hour = b.hour
WHERE f.meter_reading IS NOT NULL;