--up
ALTER TABLE IF EXISTS tgfserver.configurations ALTER COLUMN after_date TYPE DATE
USING (after_date AT TIME ZONE 'UTC')::DATE;

ALTER TABLE IF EXISTS tgfserver.deployments DROP CONSTRAINT IF EXISTS non_overlapping_deployment;

ALTER TABLE IF EXISTS tgfserver.deployments ALTER COLUMN start_date TYPE DATE
USING (start_date AT TIME ZONE 'UTC')::DATE;

ALTER TABLE IF EXISTS tgfserver.deployments ALTER COLUMN end_date TYPE DATE
USING (end_date AT TIME ZONE 'UTC')::DATE;

ALTER TABLE IF EXISTS tgfserver.deployments
ADD CONSTRAINT non_overlapping_deployment EXCLUDE USING GIST (
	instrument_id WITH =,
	DATERANGE(start_date, end_date) WITH &&);


--down
ALTER TABLE IF EXISTS tgfserver.deployments DROP CONSTRAINT IF EXISTS non_overlapping_deployment;

ALTER TABLE IF EXISTS tgfserver.deployments ALTER COLUMN end_date TYPE TIMESTAMPTZ
USING end_date::TIMESTAMP AT TIME ZONE 'UTC';

ALTER TABLE IF EXISTS tgfserver.deployments ALTER COLUMN start_date TYPE TIMESTAMPTZ
USING start_date::TIMESTAMP AT TIME ZONE 'UTC';

ALTER TABLE IF EXISTS tgfserver.deployments
ADD CONSTRAINT non_overlapping_deployment EXCLUDE USING GIST (
    instrument_id WITH =,
    TSTZRANGE(start_date, end_date) WITH &&);

ALTER TABLE IF EXISTS tgfserver.configurations ALTER COLUMN after_date TYPE TIMESTAMPTZ
USING after_date::TIMESTAMP AT TIME ZONE 'UTC';