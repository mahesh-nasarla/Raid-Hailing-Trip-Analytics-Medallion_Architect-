# 🚖 Ride-Hailing Trip Data Platform | Databricks Data Engineering Project

An end-to-end data engineering and analytics learning project built using **Databricks, SQL, Lakeflow Spark Declarative Pipelines, Unity Catalog and Medallion Architecture**.

This project demonstrates how raw ride-hailing data can be ingested, cleaned, validated and transformed into business-ready data for analysis and dashboard reporting.

---

## 1. Project Overview

The Ride-Hailing Trip Data Platform is a data engineering and analytics project developed using Databricks.

The project starts with raw ride-hailing trip data and processes it through three layers: Bronze, Silver and Gold.

The Bronze layer stores the raw data, the Silver layer cleans and validates the records, and the Gold layer creates summary tables for business analysis.

The final results are used to understand business performance, monthly revenue, city performance, vehicle performance, payment collections and data quality.

## 2. Project Objectives

- Ingest raw CSV data into Databricks.
- Build Bronze, Silver and Gold data layers.
- Clean and standardize raw data using SQL.
- Identify duplicate and invalid records.
- Separate clean and rejected records.
- Create business summary tables.
- Validate data quality using row-count reconciliation.
- Analyse business performance through an interactive dashboard.
- Convert data into meaningful business insights.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Databricks | Data engineering and analytics platform |
| SQL | Data ingestion, cleaning and transformation |
| Lakeflow Spark Declarative Pipelines | Building and running ETL pipelines |
| Unity Catalog | Organizing and managing data |
| Unity Catalog Volumes | Storing the raw CSV dataset |
| Medallion Architecture | Organizing Bronze, Silver and Gold layers |
| Databricks AI/BI Dashboards | Visualizing business results |

## 4. Dataset Overview

**Dataset:** `ride_trips_raw.csv`

| Dataset information | Details |
|---|---|
| Total records | 1,214 |
| Total columns | 20 |
| Data period | 2025 |
| Locations | 8 Indian cities |
| Dataset type | Synthetic ride-hailing data |
| File format | CSV |

### Important Columns

- `trip_id` – Unique trip identifier
- `customer_id` – Customer identifier
- `driver_id` – Driver identifier
- `trip_date` – Date of the trip
- `city` – City where the trip took place
- `region` – Business region
- `vehicle_type` – Type of vehicle
- `booking_channel` – Booking source
- `distance_km` – Trip distance
- `fare_amount` – Original trip fare
- `discount_amount` – Discount provided
- `payment_method` – Payment method
- `payment_status` – Payment status
- `driver_payout` – Amount paid to the driver
- `customer_rating` – Customer rating

## 5. Medallion Architecture

The project follows the Medallion Architecture with three data layers.

### Bronze Layer – Raw Data

**Table:** `bronze_ride_trips`

- Ingested the raw CSV data using a streaming table.
- Preserved the original source values.
- Captured the source filename.
- Added the data loading timestamp.

**Records loaded: 1,214**

### Silver Layer – Clean Data

Two tables were created.

**1. `silver_trips_clean`**

- Removed duplicate records using `SELECT DISTINCT`.
- Removed extra spaces using `TRIM()`.
- Standardized text using `INITCAP()`.
- Handled missing city and payment values using `COALESCE()`.
- Filled missing fare values using distance and rate per kilometre.
- Kept missing customer ratings as NULL.
- Applied validation rules to remove invalid distances and negative rates.

**2. `silver_trips_rejected`**

- Stored records with invalid distances.
- Stored records with negative rates.
- Added rejection reasons to identify why records were rejected.

### Gold Layer – Business-Ready Data

Created five Gold materialized views.

| Gold table | Purpose |
|---|---|
| `gold_monthly_trips` | Monthly trips, revenue, distance, driver payout and platform earnings |
| `gold_city_summary` | City and regional performance |
| `gold_vehicle_summary` | Vehicle performance, revenue and customer ratings |
| `gold_payment_summary` | Payment method revenue and pending collections |
| `gold_data_quality` | Data quality counts and reconciliation |

## 6. Architecture Workflow

The following diagram represents the project workflow from raw data ingestion to business reporting.

![Ride-Hailing Trip Data Platform Architecture](images/architecture.png)

### Workflow Explanation

1. **Source:** Raw CSV data is uploaded into a Unity Catalog Volume.
2. **Bronze:** Raw records are ingested into the Bronze streaming table.
3. **Silver:** Data is cleaned, standardized and validated. Rejected records are stored separately.
4. **Gold:** Five summary tables are created for business analysis and data quality monitoring.
5. **Dashboard:** Gold data is used to present business results through an interactive Databricks dashboard.

The Bronze, Silver and Gold layers were implemented using three separate Databricks ETL pipelines, each containing SQL transformation files.

## 7. Dashboard Development

An interactive dashboard was developed using **Databricks AI/BI Dashboards**.

The dashboard uses the five Gold tables and contains three main pages.

### Page 1 – Overview

- Total Trips
- Net Revenue
- Total Distance
- Platform Earnings
- Monthly Net Revenue Trend
- Net Revenue by City

### Page 2 – Vehicles & Payments

- Trips by Vehicle Type
- Revenue by Vehicle Type
- Average Rating by Vehicle Type
- Trips by Payment Method
- Pending Amount

### Page 3 – Data Quality

- Bronze Rows
- Clean Trips
- Rejected Rows
- Duplicate Rows
- Reconciliation Status
- Data Quality Problem Counts

### Dashboard Preview

![Ride-Hailing Analytics Dashboard](images/dashboard.png)

**Live Dashboard:** [Open Ride-Hailing Analytics Dashboard](https://dbc-f6c74ac1-0988.cloud.databricks.com/dashboardsv3/01f1ecd791d61d1e805444687824df60/published?o=7474656783027104)

## 8. Data Quality and Validation

Data quality was checked during the Silver and Gold transformations.

### Data Quality Results

| Metric | Result |
|---|---:|
| Bronze Records | 1,214 |
| Clean Records | 1,168 |
| Rejected Records | 22 |
| Duplicate Records | 24 |
| Missing Customer Ratings | 27 |
| Missing Fares | 18 |
| Missing Payment Methods | 14 |
| Missing City Values | 12 |
| Invalid Distances | 13 |
| Negative Rates | 9 |

### Data Quality Percentage

Clean Data Rate:

`(Clean Records / Bronze Records) × 100`

`(1,168 / 1,214) × 100 = 96.2%`

### Data Reconciliation

The project validates whether all Bronze records are accounted for.

**Formula:**

`Bronze Rows = Clean Rows + Rejected Rows + Duplicate Rows`

**Calculation:**

`1,214 = 1,168 + 22 + 24`

**Reconciliation Difference: 0**

**Validation Result: PASS**

This confirms that all 1,214 input records are accounted for in the clean, rejected and duplicate categories.

## 9. Business Insights from Results

The Gold tables helped identify important business patterns.

### A. Overall Business Performance

| Business Metric | Result |
|---|---:|
| Total Trips | 1,168 |
| Net Revenue | ₹2.37 lakh |
| Total Distance | 15,769 KM |
| Driver Payout | ₹1.85 lakh |
| Platform Earnings | ₹52,640 |
| Average Revenue per Trip | ₹203 |

**Key Insights:**

- The platform retained approximately 22.2% of net revenue as platform earnings.
- Drivers received approximately 78% of net revenue.
- July recorded the highest monthly revenue of ₹23,566.
- May recorded the lowest monthly revenue of ₹15,516.
- October recorded the highest number of trips with 116.
- The South region contributed 594 trips, approximately 51% of total trips.
- Bengaluru generated the highest city revenue at ₹43,394.

### B. Vehicle Performance

- Mini recorded the highest trip volume with 304 trips.
- Premium generated the highest average revenue per trip at approximately ₹351.
- Auto recorded the highest customer rating at 4.10.
- Bike generated the lowest revenue per kilometre at approximately ₹7.30.
- Mini covered approximately 4,717 KM, around 30% of total distance.

### C. Payment Analysis

- UPI generated approximately ₹1.04 lakh in revenue.
- UPI contributed around 44% of total revenue.
- Total pending collections were ₹18,746.
- UPI had the highest pending amount at ₹7,484.
- Card recorded the highest pending ratio at approximately 9.6%.

### D. Business Recommendations

1. Study the factors behind Bengaluru's strong revenue performance.
2. Monitor Mini vehicle availability because it has the highest trip volume.
3. Explore opportunities to grow the Premium vehicle segment.
4. Monitor pending transactions, especially Card and Wallet payments.
5. Improve upstream data collection to reduce missing ratings, fares and payment information.

## 10. Key Learnings

Through this project, I gained practical experience in:

- Working with Databricks and Unity Catalog.
- Creating and managing Unity Catalog Volumes.
- Building Lakeflow Spark Declarative Pipelines.
- Understanding and implementing Medallion Architecture.
- Writing SQL transformations for data cleaning.
- Handling duplicate, missing and invalid records.
- Creating streaming tables and materialized views.
- Building business summary tables.
- Performing data quality validation and reconciliation.
- Analysing business performance using SQL.
- Developing interactive dashboards.
- Explaining analytical results through business insights.

## 11. Project Information

| Detail | Information |
|---|---|
| Project Name | Ride-Hailing Trip Data Platform |
| Project Type | Data Engineering and Analytics |
| Platform | Databricks |
| Language | SQL |
| Pipeline Technology | Lakeflow Spark Declarative Pipelines |
| Architecture | Medallion Architecture |
| Data Storage | Unity Catalog Volume |
| Dataset | Synthetic Ride-Hailing Trips |
| Total Input Records | 1,214 |
| Final Clean Records | 1,168 |
| Dashboard | Databricks AI/BI Dashboard |

## 12. Learning Project

This project was developed as part of my hands-on learning journey in Data Engineering and Analytics.

It helped me understand how raw data moves through different data layers, how SQL is used to clean and transform data, how data quality is validated, and how business-ready data can be used to generate meaningful insights.

**The main learning outcome was understanding the complete data workflow, from raw data ingestion to business reporting, using Databricks.**

---

**Thank you for visiting my project!**
