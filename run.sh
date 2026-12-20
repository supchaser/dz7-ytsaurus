#!/usr/bin/env bash
set -euo pipefail
cd /lab
python3 lab.py
for num in 01 02 03 04 05; do
    format="CSV$num"
    yt query yql "$(cat "queries/$num.sql")" --format "${!format}" | tee "results/$num.csv.tmp"
    mv "results/$num.csv.tmp" "results/$num.csv"
done
