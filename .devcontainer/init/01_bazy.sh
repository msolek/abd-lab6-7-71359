#!/bin/bash
# Przygotowanie baz sklep_test i sklep_prod (tak jak na maszynie z laboratorium):
# 10 000 klientów i 100 000 zamówień, bez ANALYZE.
set -e
for db in sklep_test sklep_prod; do
    psql -v ON_ERROR_STOP=1 -U postgres -c "CREATE DATABASE $db;"
    psql -v ON_ERROR_STOP=1 -U postgres -d "$db" -f /docker-entrypoint-initdb.d/dane.sql.txt
done
