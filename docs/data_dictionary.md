
# Taxi Trip Analytics – Data Dictionary

## Silver Table

Table: `silver_taxi_trips_enriched`

| Column | Description |
|---|---|
| pickup_zone | Pickup zone name |
| dropoff_zone | Drop-off zone name |
| pickup_latitude | Pickup zone latitude |
| pickup_longitude | Pickup zone longitude |
| dropoff_latitude | Drop-off zone latitude |
| dropoff_longitude | Drop-off zone longitude |
| pickup_time | Parsed pickup timestamp |
| dropoff_time | Parsed drop-off timestamp |
| pickup_hour | Hour extracted from pickup time |
| pickup_minute | Minute extracted from pickup time |
| dropoff_hour | Hour extracted from drop-off time |
| trip_distance | Distance traveled during the trip |
| total_amount | Total trip amount |

## Gold Tables

| Table | Description |
|---|---|
| gold_zone_revenue | Revenue and trip count grouped by pickup zone |
| gold_peak_hours | Trip volume and revenue grouped by pickup hour |
| gold_pickup_dropoff_time | Trip counts grouped by pickup and drop-off hours |
| gold_time_of_day_revenue | Revenue and trip count grouped by time of day |

## Data Cleaning Rules

The Silver layer filters records where:

- Pickup timestamp is missing.
- Drop-off timestamp is missing.
- Pickup location ID is missing.
- Drop-off location ID is missing.
- Trip distance is not greater than zero.
- Total amount is not greater than zero.

## Data Enrichment

Taxi trip records are enriched using the taxi zone lookup dataset through pickup and drop-off location ID joins.
