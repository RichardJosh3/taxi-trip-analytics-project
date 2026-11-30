
-- 1. Revenue and trip count by pickup zone
SELECT
    pickup_zone,
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_trips
FROM taxi_catalog.taxi_project_schema.silver_taxi_trips_enriched
GROUP BY pickup_zone
ORDER BY total_revenue DESC;


-- 2. Trip volume and revenue by pickup hour
SELECT
    pickup_hour,
    COUNT(*) AS total_trips,
    SUM(total_amount) AS total_revenue
FROM taxi_catalog.taxi_project_schema.silver_taxi_trips_enriched
GROUP BY pickup_hour
ORDER BY pickup_hour;


-- 3. Pickup and drop-off hour patterns
SELECT
    pickup_hour,
    dropoff_hour,
    COUNT(*) AS total_trips
FROM taxi_catalog.taxi_project_schema.silver_taxi_trips_enriched
GROUP BY pickup_hour, dropoff_hour
ORDER BY pickup_hour, dropoff_hour;


-- 4. Revenue and trip count by time of day
SELECT
    CASE
        WHEN pickup_hour BETWEEN 6 AND 11 THEN 'Morning'
        WHEN pickup_hour BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN pickup_hour BETWEEN 18 AND 22 THEN 'Evening'
        ELSE 'Night'
    END AS time_of_day,
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_trips
FROM taxi_catalog.taxi_project_schema.silver_taxi_trips_enriched
GROUP BY
    CASE
        WHEN pickup_hour BETWEEN 6 AND 11 THEN 'Morning'
        WHEN pickup_hour BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN pickup_hour BETWEEN 18 AND 22 THEN 'Evening'
        ELSE 'Night'
    END
ORDER BY total_revenue DESC;
