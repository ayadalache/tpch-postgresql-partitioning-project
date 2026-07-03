-- ============================================================
-- MULTI-COLUMN RANGE PARTITIONING
-- Partition `orders_multi` by (order date, shippriority, totalprice)
-- ============================================================

-- Inspect original structure
-- \dt+ orders_bkp
-- \d+ orders

CREATE TABLE orders_multi (
    o_orderkey INT,
    o_custkey INT,
    o_orderstatus TEXT,
    o_totalprice INT,
    o_orderdate DATE,
    o_orderpriority TEXT,
    o_clerk TEXT,
    o_shippriority INT,
    o_comment TEXT
) PARTITION BY RANGE (o_orderdate, o_shippriority, o_totalprice);

CREATE TABLE orders_1 PARTITION OF orders_multi
    FOR VALUES FROM (MINVALUE, MINVALUE, MINVALUE) TO ('1990-01-31', 2, 3000);

CREATE TABLE orders_2 PARTITION OF orders_multi
    FOR VALUES FROM ('1990-01-31', 2, 3000) TO ('1991-01-31', 4, 5000);

CREATE TABLE orders_3 PARTITION OF orders_multi
    FOR VALUES FROM ('1991-01-31', 4, 5000) TO (MAXVALUE, MAXVALUE, MAXVALUE);

-- Load data from the backup
INSERT INTO orders_multi SELECT * FROM orders_bkp;
