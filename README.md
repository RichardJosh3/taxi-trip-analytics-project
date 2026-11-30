# 🚕 Taxi Trip Analytics | End-to-End Data Engineering Project

An end-to-end data engineering project built using **Databricks, Apache Spark, PySpark, Delta Lake, and SQL**, following the Medallion Architecture.

The project processes taxi trip and taxi zone datasets through Bronze, Silver, and Gold layers to produce business-ready analytical datasets and interactive dashboards.

## 📌 Business Objectives

This project explores taxi trip data to answer important business questions:

- Which pickup zones generate the highest revenue?
- What are the busiest pickup hours?
- Which time of day generates the most revenue?
- How do pickup and drop-off patterns vary?
- How can geographic information help analyze taxi activity?

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Databricks | Data engineering platform |
| Apache Spark | Distributed data processing |
| PySpark | Data transformations |
| Delta Lake | Data storage and table format |
| Unity Catalog | Data organization and governance |
| Spark SQL | Analytical queries |
| Git & GitHub | Version control |
| Databricks AI/BI | Dashboard development |

## 🏗️ Architecture

The pipeline follows the Medallion Architecture:

**Raw CSV → Bronze → Silver → Gold → Dashboard**

See the [Project Architecture](docs/architecture.md).

### Bronze Layer – Data Ingestion
- Ingested raw taxi trip and taxi zone CSV datasets.
- Created managed Delta tables.
- Organized data using Unity Catalog.

### Silver Layer – Data Transformation
- Converted pickup and drop-off fields into timestamps.
- Filtered invalid records.
- Extracted pickup hour and minute attributes.
- Enriched trip records using pickup and drop-off zone lookup joins.
- Added geographic coordinates and zone names.

### Gold Layer – Business Analytics
Created four analytical tables:

| Gold Table | Description |
|---|---|
| `gold_zone_revenue` | Revenue and trip count by pickup zone |
| `gold_peak_hours` | Trip volume and revenue by pickup hour |
| `gold_pickup_dropoff_time` | Trip counts by pickup and drop-off hours |
| `gold_time_of_day_revenue` | Revenue and trip count by time of day |

## 📂 Project Notebooks

| Notebook | Description |
|---|---|
| [01 – Bronze Layer](01_bronze_layer.ipynb) | Raw data ingestion and Delta table creation |
| [02 – Silver Layer](02_silver_layer.ipynb) | Data cleaning, transformation, and enrichment |
| [03 – Gold Layer](03_gold_layer.ipynb) | Business aggregations and analytical tables |

## 📊 Dashboard

An interactive two-page Databricks AI/BI dashboard was developed to visualize taxi trip analytics.

### Dashboard – Page 1
![Taxi Dashboard Page 1](docs/dashboard_page1.png)

### Dashboard – Page 2
![Taxi Dashboard Page 2](docs/dashboard_page2.png)

## 📁 Additional Documentation

- [Architecture Diagram](docs/architecture.md)
- [Gold Layer SQL Queries](docs/gold_layer_queries.sql)
- [Data Dictionary](docs/data_dictionary.md)

## 💡 Key Skills Demonstrated

- Medallion Architecture implementation.
- PySpark DataFrame transformations.
- Data cleaning and timestamp processing.
- Joining datasets for geographic enrichment.
- Delta Lake table creation and management.
- Spark SQL aggregations.
- Databricks AI/BI dashboard development.
- GitHub version control.

## 🚀 Future Enhancements

- Incremental data ingestion.
- Automated data quality validation.
- Pipeline orchestration and scheduling.
- Logging and error handling.
- Delta Lake optimization.

*These are planned enhancements and are not part of the currently completed implementation.*

## 👨‍💻 Project Status

The core Bronze, Silver, and Gold pipeline and two-page dashboard have been completed.

**Author:** Richard Josh

**GitHub:** [RichardJosh3](https://github.com/RichardJosh3)
