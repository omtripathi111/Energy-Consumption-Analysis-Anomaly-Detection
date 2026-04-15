ALTER TABLE fact_energy
ADD COLUMN hour INTEGER;

UPDATE fact_energy
SET hour = EXTRACT(HOUR FROM timestamp);