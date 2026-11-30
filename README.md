# Taxi Trip Analytics – End-to-End Data Engineering Project

## Project Overview

This project implements an end-to-end taxi trip analytics pipeline using **Databricks, Apache Spark, PySpark, Delta Lake, and SQL**.

The pipeline follows the Medallion Architecture to ingest raw taxi trip and taxi zone data, clean and enrich the records, and create analytical datasets for business reporting.

## Business Objectives

The project aims to help a taxi company understand:

- Which pickup zones generate the most revenue?
- What are the busiest pickup hours?
- Which time of day generates the most revenue?
- How do pickup and drop-off patterns vary?
- Which zones and routes are important for business analysis?

## Technology Stack

- **Cloud & Platform:** Databricks
- **Processing:** Apache Spark, PySpark
- **Storage Format:** Delta Lake
- **Query Language:** SQL
- **Architecture:** Medallion Architecture
- **Version Control:** Git and GitHub
- **Visualization:** Databricks AI/BI Dashboard

## Architecture

The project uses three layers:

1. **Bronze:** Ingests raw taxi trip and taxi zone CSV files into managed Delta tables.
2. **Silver:** Cleans records, converts timestamps, extracts time attributes, and enriches trip data by joining pickup and drop-off zone information.
3. **Gold:** Creates business-level analytical tables for revenue, peak hours, pickup/drop-off patterns, and time-of-day performance.

## Pipeline Implementation

### Bronze Layer
- Ingested taxi trip and taxi zone CSV datasets.
- Created managed Delta tables in Unity Catalog.
- Organized data using a dedicated catalog, schema, and volume.

### Silver Layer
- Converted pickup and drop-off fields into timestamp columns.
- Filtered invalid records, including missing timestamps and location IDs, non-positive trip distances, and non-positive total amounts.
- Extracted pickup hour and minute attributes.
- Joined taxi trip records with the zone lookup dataset.
- Added pickup and drop-off zone names and geographic coordinates.

### Gold Layer
Created the following analytical tables:

| Gold Table | Purpose |
|---|---|
| `gold_zone_revenue` | Revenue and trip count by pickup zone |
| `gold_peak_hours` | Trip volume and revenue by pickup hour |
| `gold_pickup_dropoff_time` | Pickup and drop-off hour patterns |
| `gold_time_of_day_revenue` | Revenue and trip count by time of day |

## Dashboard

A two-page Databricks dashboard was created to visualize the analytical results.

- Revenue by time of day
- Top pickup zones by revenue
- Zone-level geographic analysis
- Interactive filtering and cross-filtering

Add dashboard screenshots in the `docs/` folder.

## Repository Structure

```text
taxi-trip-analytics-project/
├── README.md
├── 01_bronze_layer.ipynb
├── 02_silver_layer.ipynb
└── 03_gold_layer.ipynb
```

## Key Learning Outcomes

- Implemented a Medallion Architecture pipeline.
- Used PySpark DataFrame transformations and joins.
- Worked with Delta tables and Unity Catalog.
- Applied data cleaning and timestamp transformations.
- Created analytical datasets using Spark SQL.
- Built an interactive Databricks dashboard.
- Used GitHub for source control and project versioning.

## Future Enhancements

- Implement incremental data ingestion.
- Add automated data quality checks.
- Orchestrate pipeline execution using Databricks Jobs or Lakeflow.
- Implement logging and failure handling.
- Optimize Delta tables using appropriate partitioning and file management strategies.

## Project Status

Core Bronze, Silver, and Gold processing and dashboard development have been completed. The enhancements listed above are planned improvements, not currently implemented features.
