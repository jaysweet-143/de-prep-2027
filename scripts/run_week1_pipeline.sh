#!/usr/bin/env bash
set -e
mkdir -p data/raw data/processed
echo "Downloading raw data..."
curl -f -o data/raw/transactions_2026-12-23_raw.csv https://raw.githubusercontent.com/jaysweet-143/de-prep-2027/refs/heads/feature/week1-capstone/data/raw/transactions_2026-12-23_raw.csv
echo "Raw data downloaded successfully!"
echo "Number of lines in raw data:"
wc -l data/raw/transactions_2026-12-23_raw.csv
echo "Displaying unique transaction duplicates:"
tail -n +2 data/raw/transactions_2026-12-23_raw.csv | cut -d',' -f1 | sort | uniq -d 
echo "Currency breakdown:"
tail -n +2 data/raw/transactions_2026-12-23_raw.csv | cut -d',' -f5 | sort | uniq -c
echo "Locating late transactions:"
grep ",2026-11-" data/raw/transactions_2026-12-23_raw.csv
echo "Removing TEST transactions and saving clean data in transactions_2026-12-23_clean.csv ..."
grep -v ",TEST," data/raw/transactions_2026-12-23_raw.csv > data/processed/transactions_2026-12-23_clean.csv
echo "Clean data saved successfully!"
echo "Number of lines in clean data:"
wc -l data/processed/transactions_2026-12-23_clean.csv
echo "Pipeline completed successfully!"
