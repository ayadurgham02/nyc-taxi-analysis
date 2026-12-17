# NYC Taxi Trips Analysis 🚕

Analysis of NYC Yellow Taxi trips (Q1 2025) using **PySpark**.

## Project structure

    data/
      raw/          # Original downloaded data (not in git)
      processed/    # Cleaned & transformed data (not in git)
    notebooks/      # Analysis notebooks
    scripts/        # Helper scripts

## Setup

    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements.txt
    bash scripts/download_data.sh

## Data source

[NYC TLC Trip Record Data](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page)
