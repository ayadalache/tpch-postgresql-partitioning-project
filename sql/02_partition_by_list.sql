-- ============================================================
-- LIST PARTITIONING
-- Partition the `region` table by continent grouping
-- ============================================================

-- Back up the original table
ALTER TABLE region RENAME TO region_bkp;

-- Create the partitioned parent table
CREATE TABLE region (
    r_regionkey INT,
    r_name TEXT,
    r_comment TEXT
) PARTITION BY LIST (r_name);

-- Create partitions grouped by region
CREATE TABLE asia PARTITION OF region FOR VALUES IN ('ASIA');
CREATE TABLE nato PARTITION OF region FOR VALUES IN ('AMERICA', 'EUROPE');
CREATE TABLE mena PARTITION OF region FOR VALUES IN ('AFRICA', 'MIDDLE EAST');

-- Load data from the backup
INSERT INTO region SELECT * FROM region_bkp;

-- Verify
SELECT * FROM mena;
