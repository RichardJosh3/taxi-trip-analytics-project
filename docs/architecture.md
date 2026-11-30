
# Taxi Trip Analytics – Architecture

```mermaid
flowchart TD
    A["Raw CSV Files<br/>Taxi Trips + Taxi Zones"]
    B["Unity Catalog Volume<br/>Databricks"]
    C["Bronze Layer<br/>Raw Delta Tables"]
    D["Silver Layer<br/>PySpark Cleaning<br/>Timestamp Processing<br/>Zone Enrichment"]
    E["Gold Layer<br/>Business Aggregations<br/>Revenue and Trip Metrics"]
    F["Databricks AI/BI Dashboard<br/>Visualizations and Geographic Analysis"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F

    subgraph Platform["Databricks Data Platform"]
        B
        C
        D
        E
        F
    end
```

## Technologies

- Databricks
- Apache Spark / PySpark
- Delta Lake
- Unity Catalog
- Spark SQL
- GitHub
