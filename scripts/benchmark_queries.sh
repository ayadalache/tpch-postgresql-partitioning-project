#!/bin/bash
# ============================================================
# Runs all 22 TPC-H benchmark queries against the database
# and prints the execution time for each one.
#
# Usage: ./benchmark_queries.sh
# Expects query files named query1_pg.sql ... query22_pg.sql
# in the current directory (see the ./queries folder from dbgen).
# ============================================================

for i in {1..22}; do
    echo "------ Query $i ------"
    { time psql -U tpch_user -d tpch -f "query${i}_pg.sql" -q > /dev/null; } 2>&1 \
        | grep real \
        | awk '{print "Temps: " $2 " secondes"}'
done
