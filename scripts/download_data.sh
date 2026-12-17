#!/usr/bin/env bash
# Downloads NYC Yellow Taxi trips (Jan-Mar 2025) and the taxi zone lookup table
set -e

BASE_URL="https://d37ci6vzurychx.cloudfront.net"
RAW_DIR="data/raw"
mkdir -p "$RAW_DIR/trips"

for month in 01 02 03; do
    file="yellow_tripdata_2025-${month}.parquet"
    if [ -f "$RAW_DIR/trips/$file" ]; then
        echo "✅ $file already exists, skipping"
    else
        echo "⬇️  Downloading $file ..."
        wget -q --show-progress -O "$RAW_DIR/trips/$file" "$BASE_URL/trip-data/$file"
    fi
done

echo "⬇️  Downloading taxi_zone_lookup.csv ..."
wget -q --show-progress -O "$RAW_DIR/taxi_zone_lookup.csv" "$BASE_URL/misc/taxi_zone_lookup.csv"

echo "🎉 Download complete"
