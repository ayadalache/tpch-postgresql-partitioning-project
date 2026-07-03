-- ============================================================
-- COMPOSITE PARTITIONING (RANGE + LIST)
-- Partition `orders_comp` by order date range,
-- then sub-partition each range by shippriority (list)
-- ============================================================

CREATE TABLE orders_comp (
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

-- Top-level range partition, itself sub-partitioned by list
CREATE TABLE part_c1 PARTITION OF orders_comp
    FOR VALUES FROM ('1995-01-01') TO ('1996-01-01')
    PARTITION BY LIST (o_shippriority);

CREATE TABLE orders_c2 PARTITION OF part_c1 FOR VALUES IN (3);
CREATE TABLE orders_c3 PARTITION OF part_c1 FOR VALUES IN (0);

-- Load matching data from the backup
INSERT INTO orders_comp
SELECT * FROM orders_bkp
WHERE o_orderdate BETWEEN '1995-01-01' AND '1995-12-31'
  AND o_shippriority = 0;

-- Verify
SELECT * FROM orders_comp;
-- \d+ orders_comp
-- \d+ orders_c3
