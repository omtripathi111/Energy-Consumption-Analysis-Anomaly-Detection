CREATE TABLE dim_date AS
SELECT
    d::date AS full_date,
    EXTRACT(YEAR FROM d)  AS year,
    EXTRACT(MONTH FROM d) AS month,
    EXTRACT(DAY FROM d)   AS day,
    EXTRACT(DOW FROM d)   AS day_of_week
FROM generate_series(
    '2016-01-01'::date,
    '2016-12-31'::date,
    '1 day'
) d;

SELECT * FROM dim_date LIMIT 5;

CREATE TABLE dim_building AS
SELECT
    building_id,
    site_id,
    primary_use,
    square_feet
FROM raw_building_metadata;

SELECT * FROM dim_building LIMIT 5;

CREATE TABLE dim_meter (
    meter_id INTEGER,
    meter_name VARCHAR(30)
);

INSERT INTO dim_meter VALUES
(0, 'Electricity'),
(1, 'Chilled Water'),
(2, 'Steam'),
(3, 'Hot Water');

SELECT * FROM dim_meter;

