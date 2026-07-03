-- ============================================================
-- HASH PARTITIONING
-- Partition the `customer` table into 4 hash buckets
-- ============================================================

-- Back up the original table
ALTER TABLE customer RENAME TO customer_bkp;

-- Inspect original structure
-- \d+ customer_bkp;

-- Create the partitioned parent table
CREATE TABLE customer (
    c_custkey INT,
    c_name TEXT,
    c_address TEXT,
    c_nationkey INT,
    c_phone TEXT,
    c_acctbal INT,
    c_mktsegmen TEXT,
    c_comment TEXT
) PARTITION BY HASH (c_custkey);

-- Create 4 evenly-distributed hash partitions
CREATE TABLE customer_part1 PARTITION OF customer FOR VALUES WITH (modulus 4, remainder 0);
CREATE TABLE customer_part2 PARTITION OF customer FOR VALUES WITH (modulus 4, remainder 1);
CREATE TABLE customer_part3 PARTITION OF customer FOR VALUES WITH (modulus 4, remainder 2);
CREATE TABLE customer_part4 PARTITION OF customer FOR VALUES WITH (modulus 4, remainder 3);

-- Load data from the backup
INSERT INTO customer SELECT * FROM customer_bkp;

-- Verify
-- \d+ customer_part1;
