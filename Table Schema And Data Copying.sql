CREATE TABLE raw_meter_readings (
    building_id    INTEGER,
    meter          INTEGER,
    timestamp      TIMESTAMP,
    meter_reading  NUMERIC
);

CREATE TABLE raw_building_metadata (
    site_id        INTEGER,
    building_id    INTEGER,
    primary_use    VARCHAR(50),
    square_feet    INTEGER,
    year_built     INTEGER,
    floor_count    INTEGER
);

CREATE TABLE raw_weather (
    site_id          INTEGER,
    timestamp        TIMESTAMP,
    air_temperature  NUMERIC,
    cloud_coverage   NUMERIC,
    dew_temperature  NUMERIC,
    precip_depth_1_hr NUMERIC,
    sea_level_pressure NUMERIC,
    wind_direction   NUMERIC,
    wind_speed       NUMERIC
);