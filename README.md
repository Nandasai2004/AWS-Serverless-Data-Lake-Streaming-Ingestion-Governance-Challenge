# AWS Serverless Data Lake, Streaming Ingestion & Governance Challenge

## MetroMart – Day 07 Cloud Data Engineering Hackathon

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![PySpark](https://img.shields.io/badge/PySpark-E25A1C?logo=apachespark&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-232F3E?logo=amazonwebservices&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-FFF000?logo=duckdb&logoColor=black)
![Tableau](https://img.shields.io/badge/Tableau-E97627?logo=tableau&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?logo=jupyter&logoColor=white)

## 1. Project Overview

MetroMart is a multi-city retail organisation that generates large volumes of customer, sales, payment, inventory and delivery data through its e-commerce website, mobile application, physical stores and delivery partners.

The objective of this project is to develop a secure, scalable, observable and recoverable data lake prototype that supports batch ingestion, simulated streaming ingestion, data transformation, incremental processing, data governance and business analytics.

Due to AWS account unavailability, the project uses a local simulation of the proposed AWS architecture with Python, PySpark, SQLite, DuckDB and Tableau. Equivalent AWS service configurations and deployment designs are documented.

## 2. Problem Statement

MetroMart faces several data engineering and business challenges:

- Inconsistent data formats across multiple source systems.
- Duplicate transactions and repeated file deliveries.
- Missing values and invalid business records.
- Late-arriving streaming events.
- Pipeline failures and incomplete data processing.
- Sensitive customer information exposure.
- Delayed business reporting.
- Lack of pipeline monitoring and operational visibility.

This project addresses these challenges by implementing an end-to-end data engineering pipeline.

## 3. Project Objectives

- Build a structured data lake with raw, quarantine and curated zones.
- Implement batch and simulated streaming ingestion.
- Preserve original source data.
- Perform data cleaning, transformation and validation.
- Prevent duplicate business records using deterministic deduplication.
- Implement incremental data processing.
- Demonstrate pipeline failure recovery and replay protection.
- Handle late-arriving events and historical backfill.
- Apply security and data governance principles.
- Generate analytical SQL reports and business visualisations.

## 4. System Architecture

### Proposed AWS Architecture

```mermaid
flowchart TD
    A[MetroMart Data Sources] --> B[Batch CSV Ingestion]
    A --> C[Amazon Kinesis Data Streams]

    B --> D[Amazon S3 Raw Zone]
    C --> D

    D --> E[AWS Glue PySpark ETL]

    E --> F[S3 Quarantine Zone]
    E --> G[S3 Curated Parquet Zone]

    G --> H[AWS Glue Data Catalog]
    H --> I[Amazon Athena]
    G --> I
    I --> J[Tableau Dashboard]

    K[AWS Step Functions] -. Orchestration .-> E
    L[Amazon CloudWatch] -. Monitoring .-> E
    M[AWS IAM and KMS] -. Security .-> D
    M -. Security .-> G
```

### Local Implementation Architecture

```mermaid
flowchart TD
    A[CSV and JSON Datasets] --> B[Python Batch Ingestion]
    A --> C[Python Streaming Simulator]

    B --> D[Local Raw Data Lake]
    C --> D

    D --> E[PySpark ETL Processing]

    E --> F[Quarantine Records]
    E --> G[Curated Parquet Files]

    G --> H[Spark SQL Catalog]
    H --> I[DuckDB SQL Analytics]
    I --> J[Tableau Public]

    K[SQLite Checkpoints] --> C
    K --> E
    L[Python Monitoring Logs] --- E
    M[IAM Policy Simulation] --- G
```

## 5. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data ingestion, validation and pipeline implementation |
| Pandas | Dataset exploration and profiling |
| PySpark | ETL and distributed data transformations |
| SQLite | Durable checkpoints and processing state |
| Apache Parquet | Compressed column-oriented data storage |
| DuckDB | Analytical SQL processing |
| Spark SQL | Local data catalog and SQL validation |
| Tableau Public | Business intelligence and visualisation |
| Jupyter Notebook | Development and experimentation |
| Git and GitHub | Version control and collaboration |

### AWS Services and Local Equivalents

| AWS Service | Local Implementation |
|---|---|
| Amazon S3 | Local data lake storage |
| Amazon Kinesis | Python event simulator |
| AWS Glue | PySpark ETL |
| AWS Glue Data Catalog | Spark SQL Catalog and JSON metadata |
| Amazon Athena | DuckDB |
| AWS Step Functions | Python pipeline coordination and recovery logic |
| Amazon CloudWatch | Python logging and operational metrics |
| AWS IAM | Role-based permission simulation |
| AWS KMS | Encryption and key management design |

## 6. Dataset Description

The project uses synthetic retail datasets containing 90,000 initial records.

| Dataset | Records | Description |
|---|---:|---|
| orders_batch.csv | 25,000 | Sales and order transactions |
| payments_batch.csv | 24,000 | Customer payment transactions |
| inventory_events.csv | 10,000 | Inventory movement events |
| delivery_events.csv | 20,000 | Delivery and shipment events |
| customer_master.csv | 5,000 | Synthetic customer information |
| stream_events.json | 6,000 | Simulated streaming events |
| **Total** | **90,000** | **Initial source records** |

The datasets contain intentional data quality issues, including duplicate records, missing identifiers, invalid timestamps, negative quantities, inconsistent channel values, unmatched payments and late-arriving events.

All source customer information is synthetic.

---

## 7. Mission A – Design and Build the Data Lake

### Objective

Create a structured data lake architecture based on Amazon S3 principles.

### Implementation

- Created separate raw, quarantine and curated data zones.
- Preserved original source files.
- Generated SHA-256 file checksums.
- Implemented unique delivery identifiers.
- Organised raw data using source and ingestion-date partitions.
- Created an ingestion ledger.
- Designed S3 versioning, encryption, lifecycle and public-access blocking configurations.
- Verified raw file integrity.

### Data Lake Zones

| Zone | Purpose |
|---|---|
| Raw | Stores original and unchanged source data |
| Quarantine | Stores invalid and rejected records with reasons |
| Curated | Stores cleaned, validated and analytics-ready data |
| Staging | Stores accepted streaming events before transformation |

### Deliverables

- Raw datasets.
- Data lake folder structure.
- Ingestion ledger.
- Partition strategy.
- SHA-256 validation report.
- Proposed S3 configuration.

---

## 8. Mission B – Batch and Streaming Ingestion

### Objective

Implement reliable ingestion of batch CSV files and continuously arriving events.

### Implementation

- Loaded original batch datasets from the raw zone.
- Implemented a Python-based Kinesis event simulator.
- Preserved event time and ingestion time.
- Calculated ingestion latency.
- Validated event identifiers, timestamps, event types and payloads.
- Detected duplicate streaming events.
- Identified late-arriving events using a watermark.
- Routed invalid events to quarantine.
- Implemented durable checkpoints using SQLite.

### Streaming Working Flow

```mermaid
flowchart TD
    A[JSON Events] --> B[Event Simulator]
    B --> C[Event Validation]

    C -->|Invalid| D[Quarantine]
    C -->|Valid| E[Duplicate Check]

    E -->|Duplicate| F[Duplicate Log]
    E -->|Unique| G[Watermark Check]

    G --> H[Accepted Events]
    G --> I[Late Event Report]

    H --> J[SQLite Checkpoint]
    H --> K[ETL Processing]
```

### Deliverables

- Batch ingestion report.
- Streaming ingestion summary.
- Accepted streaming events.
- Rejected event records.
- Duplicate event report.
- Late-event report.
- SQLite checkpoint database.

---

## 9. Mission C – PySpark Transformation and Data Quality

### Objective

Convert raw data into clean, standardised and analytics-ready datasets.

### Implementation

- Loaded raw datasets into PySpark DataFrames.
- Standardised column names and data types.
- Standardised timestamps, channels and business statuses.
- Validated mandatory fields and business identifiers.
- Identified invalid quantities, prices and discounts.
- Validated customer references.
- Prepared batch and streaming data integration.
- Applied deterministic business-key deduplication.
- Calculated gross and net sales.
- Excluded sensitive customer email fields.
- Generated data quality and reconciliation reports.
- Stored curated data in Snappy-compressed Parquet.
- Registered table metadata in the local data catalog.

### Business Calculations

```
Gross Sales = Quantity × Unit Price

Net Sales = Gross Sales − Discount
```

### Data Quality Rules

| Rule | Validation |
|---|---|
| Order ID | Must exist |
| Customer ID | Must reference a valid customer |
| Quantity | Must be positive |
| Unit Price | Must be non-negative |
| Discount | Must not exceed gross sales |
| Timestamp | Must be valid |
| Business Key | Must be unique in curated data |
| Sensitive Fields | Must be excluded from general analytics |

### Deliverables

- Cleaned Parquet datasets.
- Quarantined records.
- Duplicate business records.
- Data quality reports.
- Spark SQL catalog metadata.
- Curated data validation report.

---

## 10. Mission D – Incremental Processing and Recovery

### Objective

Develop a pipeline that processes new arrivals, prevents duplicate counting and recovers safely from failures.

### Implementation

- Created a durable processing ledger using SQLite.
- Implemented incremental order processing.
- Maintained processing watermarks.
- Detected previously processed files using checksums.
- Implemented idempotent batch replay
