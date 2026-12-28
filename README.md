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
- Implemented idempotent batch replay.
- Designed versioned Parquet partition publication.
- Simulated failure after raw file landing.
- Implemented recovery from retained raw files.
- Demonstrated historical partition updates for late-arriving orders.
- Recorded pipeline execution metrics.

### Recovery Working Flow

```mermaid
flowchart TD
    A[New Batch] --> B[Raw Landing]
    B --> C[Checksum Check]

    C -->|Already Processed| D[Skip Duplicate]
    C -->|New Batch| E[Validation and Transformation]

    E --> F[Temporary Parquet Snapshot]
    F --> G{Validation Successful?}

    G -->|Yes| H[Publish Active Partitions]
    H --> I[Update Processing Ledger]

    G -->|No| J[Record Failure]
    J --> K[Retain Previous Valid Snapshot]
    K --> L[Restart from Raw Data]
    L --> E
```

### Key Concepts

- Incremental processing.
- Idempotency.
- Checkpointing.
- Watermark management.
- Historical backfill.
- Failure recovery.
- Safe publication.

### Deliverables

- Incremental test datasets.
- Versioned Parquet snapshots.
- Processing state database.
- Active partition manifest.
- Pipeline execution history.
- Operational metrics.
- Replay and recovery test evidence.

---

## 11. Mission E – Security and Governance

### Objective

Protect sensitive information and implement least-privilege access principles.

### Implementation

- Designed separate ingestion, ETL and analyst roles.
- Created AWS-style IAM policy JSON files.
- Implemented local role-based permission checks.
- Simulated unauthorised raw data access.
- Excluded synthetic customer emails from curated analytics.
- Implemented catalog access checking.
- Documented AWS KMS encryption and key rotation.
- Created security audit logs.
- Prepared a security risk register.

### Role-Based Access Control

| Permission | Ingestion Role | ETL Role | Analyst Role |
|---|---|---|---|
| Write raw data | Allowed | Denied | Denied |
| Read raw data | Denied | Allowed | Denied |
| Read curated data | Denied | Allowed | Allowed |
| Write curated data | Denied | Allowed | Denied |
| Access quarantine | Denied | Allowed | Denied |
| Execute business queries | Denied | Denied | Allowed |

### Security Principles

- Least privilege.
- Separation of duties.
- Sensitive-data protection.
- Encryption design.
- Public-access restrictions.
- Credential security.
- Audit logging.

The security controls are application-level simulations and proposed AWS configurations. Actual AWS IAM and KMS enforcement requires deployment to an active AWS account.

### Deliverables

- Ingestion role policy.
- ETL role policy.
- Analyst role policy.
- KMS configuration design.
- Catalog governance configuration.
- Security audit report.
- Security validation report.

---

## 12. Mission F – Analytics and Operations

### Objective

Generate business insights and operational reports from curated datasets using DuckDB as the local equivalent of Amazon Athena.

### SQL Business Analysis

1. Daily net sales by channel and city.
2. Top 10 products by net sales.
3. Top 10 products by quantity sold.
4. Channel-wise sales performance.
5. City-wise sales performance.
6. Unmatched payments.
7. Unpaid completed orders.
8. Payment amount mismatches.
9. Inventory movement by product and location.
10. Delivery status distribution.
11. Delivery status ageing.
12. Orders without delivery events.
13. Data freshness by source.
14. Data quality and rejection-rate analysis.
15. Pipeline execution performance.

### Sample SQL Query

```sql
SELECT
    o.order_date,
    o.channel,
    c.city,
    COUNT(*) AS total_orders,
    SUM(o.net_sales) AS total_revenue
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'COMPLETED'
GROUP BY
    o.order_date,
    o.channel,
    c.city
ORDER BY o.order_date;
```

### Business KPIs

- Total revenue.
- Total orders.
- Completed orders.
- Total customers.
- Average order value.
- Total discounts.
- Delivery success rate.
- Payment reconciliation exceptions.

### Operational KPIs

- Ingestion latency.
- Rejected-record rate.
- Duplicate-record rate.
- Data freshness.
- Pipeline success rate.
- Failed execution count.
- Late-arriving events.

### Tableau Dashboard

The dashboard design presents sales performance, product rankings, city-wise revenue, payment reconciliation, inventory movement, delivery performance and pipeline quality metrics.

The analytics results are exported as CSV files for Tableau Public.

---

## 13. Mandatory Failure-Injection Testing

The project includes the following failure-testing scenarios.

| Test | Scenario | Expected Behaviour |
|---|---|---|
| TEST_01 | Duplicate file delivery | Prevent duplicate business records |
| TEST_02 | Late-arriving event | Update affected historical partitions |
| TEST_03 | Schema drift | Detect unexpected source schema |
| TEST_04 | Partial pipeline failure | Recover from retained raw data |
| TEST_05 | Permission denial | Prevent unauthorised raw access |
| TEST_06 | Invalid business records | Route records to quarantine with reasons |

Actual test outcomes are recorded in the generated failure-injection and validation reports.

## 14. Project Directory Structure

```text
AWS-Serverless-Data-Lake-Streaming-Ingestion-Governance-Challenge/
│
├── data/
│   ├── source/
│   ├── raw/
│   ├── quarantine/
│   ├── staging/
│   ├── curated/
│   ├── incremental/
│   └── snapshots/
│
├── notebooks/
│   └── Day07_MetroMart_Data_Engineering.ipynb
│
├── analytics/
├── scripts/
├── sql/
│
├── security/
│   ├── iam_policies/
│   ├── audit_logs/
│   ├── kms_configuration.json
│   └── catalog_governance.json
│
├── checkpoints/
├── manifests/
├── logs/
├── tests/
├── orchestration/
├── architecture/
├── dashboard/
├── documentation/
│
├── requirements.txt
├── .gitignore
└── README.md
```

## 15. Installation and Execution

### Clone the Repository

```bash
git clone https://github.com/Nandasai2004/AWS-Serverless-Data-Lake-Streaming-Ingestion-Governance-Challenge.git
```

### Navigate to the Project

```bash
cd AWS-Serverless-Data-Lake-Streaming-Ingestion-Governance-Challenge
```

### Install Dependencies

```bash
pip install -r requirements.txt
```

### Verify Java Installation

PySpark requires a compatible Java installation.

```bash
java -version
```

### Launch Jupyter Notebook

```bash
jupyter notebook
```

Open the project notebook inside the notebooks directory.

Update the dataset and project paths according to your local system before executing the notebook.

For example:

```python
from pathlib import Path

BASE_PATH = Path.cwd()

SOURCE_PATH = BASE_PATH / "data/source"
RAW_PATH = BASE_PATH / "data/raw"
CURATED_PATH = BASE_PATH / "data/curated"
QUARANTINE_PATH = BASE_PATH / "data/quarantine"
```

Run this path configuration from the project root or set BASE_PATH explicitly to the repository's absolute path if the notebook runs from the notebooks directory.

Execute Missions A to F sequentially. Use a fresh simulation workspace for repeatable end-to-end tests because the SQLite checkpoints retain previous processing state.

## 16. Key Project Features

- End-to-end data lake architecture.
- Batch and simulated streaming ingestion.
- SHA-256 file integrity verification.
- Durable streaming checkpoints.
- PySpark data transformation.
- Compressed and partitioned Parquet storage.
- Business-key deduplication.
- Incremental order processing.
- Idempotent batch replay.
- Failure recovery.
- Historical backfill.
- Security and governance simulation.
- Analytical SQL queries.
- Business and operational dashboards.
- AWS deployment architecture documentation.

## 17. Future Enhancements

- Deploy the architecture using actual AWS services.
- Implement live Amazon Kinesis streaming.
- Automate ETL orchestration using AWS Step Functions.
- Integrate Amazon CloudWatch alarms.
- Implement AWS Lake Formation for fine-grained governance.
- Provision infrastructure using Terraform.
- Implement automated schema evolution.
- Extend incremental processing to all business datasets.
- Optimise Parquet file compaction and Athena query costs.
- Implement CI/CD pipelines for automated validation and deployment.

## 18. Team Members

**HCLTech – Day 07 Cloud Data Engineering Hackathon**

| Name | HCL ID | College ID | Department |
|---|---|---|---|
| Kannaiahgari Tharun | HCLTFP2264194 | 23BTRCO043 | CSE-IOT |
| Gorlamandala Nanda Sai | HCLTFP2262836 | 23BTRCL042 | CSE-AIML |
| Mareddy Sainath Reddy | HCLTFP2265832 | 23BTRCL213 | CSE-AIML |
| Pavan Yadav C | HCLTFP2302002 | 23BTRCB027 | CSE-CSBS |

### Team Responsibilities

| Team Member | Responsibility |
|---|---|
| Tharun | Data lake architecture, IAM and security design |
| Nanda Sai | Batch and streaming ingestion, event handling and ingestion ledger |
| Sainath Reddy | PySpark transformations, data quality and Parquet storage |
| Pavan Yadav | Data catalog, SQL analytics, visualisation and monitoring |

Institution: Jain (Deemed-to-be University), Bengaluru.

## 19. Learning Outcomes

Through this project, the team gained practical experience in cloud data engineering, data lake architecture, batch and streaming ingestion, PySpark processing, data quality management, incremental loading, failure recovery, data governance and business intelligence.

The project also demonstrates how AWS cloud architecture principles can be implemented and evaluated using local open-source technologies.

## 20. Conclusion

The MetroMart Data Lake project provides an end-to-end prototype for processing retail data through ingestion, validation, transformation, secure access, incremental processing and analytical reporting.

The proposed architecture combines AWS services with a reproducible local implementation to demonstrate reliable, governed and recovery-oriented data engineering workflows.

---

Developed as part of the HCLTech Day 07 Cloud Data Engineering Hackathon.
