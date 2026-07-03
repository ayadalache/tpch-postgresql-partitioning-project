-- ============================================================
-- RANGE PARTITIONING
-- Partition the `orders` table by order date range
-- ============================================================

-- Back up the original table
ALTER TABLE orders RENAME TO orders_bkp;

-- Inspect original structure
-- \d+ orders_bkp;

-- Create the partitioned parent table
CREATE TABLE orders (
    o_orderkey INT,
    o_custkey INT,
    o_orderstatus TEXT,
    o_totalprice INT,
    o_orderdate DATE,
    o_orderpriority TEXT,
    o_clerk TEXT,
    o_shippriority INT,
    o_comment TEXT
) PARTITION BY RANGE (o_orderdate);

-- Create date-range partitions
CREATE TABLE orders_part1 PARTITION OF orders FOR VALUES FROM ('1990-01-01') TO ('1996-01-01');
CREATE TABLE orders_part2 PARTITION OF orders FOR VALUES FROM ('1996-01-01') TO ('1999-01-01');

-- Load data from the backup
INSERT INTO orders SELECT * FROM orders_bkp;

-- Verify
SELECT * FROM orders_part1;
SELECT COUNT(*) FROM orders_part2;
