# NYC Taxi Trips Analysis 🚕

End-to-end analysis of **NYC Yellow Taxi trips (Jan–Mar 2025, ~11.2M trips)** using **PySpark**:
reading, data quality checks, cleaning, feature engineering, joins, analytics (DataFrame API + Spark SQL),
and partitioned Parquet output.

## Pipeline

    data/raw/trips               Parquet, 11,198,026 trips
          │  02 · clean          → 8,553,697 valid · 2,644,329 quarantined (with reject reason)
          ▼
    data/processed/trips_clean
          │  03 · add columns    → duration, hour, weekday, month, avg speed
          ▼
    data/processed/trips_enriched
          │  04 · join zones     → pickup / dropoff borough & zone (broadcast join)
          ▼
    data/processed/trips_with_zones
          │  06 · partitionBy("pickup_month")
          ▼
    data/processed/trips_final/pickup_month=2025-01 | 2025-02 | 2025-03

## Notebooks

| # | Notebook | What it does |
|---|----------|--------------|
| 01 | `01_read_data` | Read trips & zones (manual schema), check schema drift, CSV vs Parquet benchmark |
| 02 | `02_clean_data` | Profile data quality, flag bad rows with `reject_reason`, split clean / quarantine |
| 03 | `03_add_columns` | Add duration, hour, weekday, month and speed columns; sanity-check outliers |
| 04 | `04_join_zones` | Left-join trips with taxi zones twice (pickup / dropoff); read the `explain()` plan |
| 05 | `05_questions` | Answer 4 business questions with both DataFrame API and Spark SQL |
| 06 | `06_write_partitioned` | Write final data partitioned by month; demonstrate partition pruning |

## Key findings

- **Top pickup zone:** XX (XX trips)
- **Highest average fare:** at XX:00 ($XX) · **Busiest hour:** XX:00
- **Tip rate (credit card):** XX% of fare · cash tips are *not recorded* in the data, so cash shows ~0%
- **Busiest weekday:** XX · note: Q1 2025 has 90 days, so one weekday appears only 12 times — compared using trips per day

## Data quality

- XX% of trips were rejected. Most common reason: `XX`
- Rejected rows are kept in `trips_quarantine` with the reason, instead of being silently dropped

## Performance notes

- **CSV vs Parquet (Jan 2025):** CSV XX MB vs Parquet XX MB · read + query: XX s vs XX s
- **Broadcast join:** the zones table (265 rows) is broadcast, so 8.5M trips are never shuffled
  (without it, the plan needs a SortMergeJoin with 4 shuffles)
- **Partition pruning:** filtering by `pickup_month` reads 1 of 3 partitions

## Setup

    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements.txt
    bash scripts/download_data.sh

Then run the notebooks in order (01 → 06).

## Data source

[NYC TLC Trip Record Data](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page)