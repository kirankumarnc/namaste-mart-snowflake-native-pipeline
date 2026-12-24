# Namaste Mart – Snowflake Native Data Engineering Project

## 1. Project Overview

Namaste Mart is an e-commerce company building a scalable, end-to-end data engineering pipeline using Snowflake-native capabilities.

The project focuses on transforming raw business data into clean, structured and business-ready datasets using Snowflake for data ingestion, storage, transformation, orchestration and governance.

The entire data engineering workflow will be implemented using Snowflake-native features without relying on external data engineering or orchestration tools.

## 2. Business Scenario

Namaste Mart receives data from multiple business domains:

- Customers
- Products
- Orders
- Order Items
- Customer Events

The incoming data requires ingestion, validation, cleansing, deduplication and transformation before it can be used for business analytics.

The objective is to build a reliable data pipeline that converts these raw files into analytical datasets.

## 3. Project Architecture

The project follows the Medallion Architecture:

| Layer | Schema | Responsibility |
|---|---|---|
| Bronze | RAW | Store source data as received, along with ingestion metadata |
| Silver | CLEAN | Cleanse, standardize, deduplicate and validate data |
| Gold | MARTS | Build business-ready fact and dimension tables |

A detailed architecture diagram will be added as the implementation progresses.

## 4. Technology Stack

| Technology | Purpose |
|---|---|
| Snowflake | Data storage and processing |
| Snowflake SQL | Data ingestion and transformation |
| Snowflake Stages | File landing and management |
| Snowflake Streams | Change Data Capture |
| Snowflake Tasks | Pipeline orchestration |
| Dynamic Tables | Managed data transformations |
| Git & GitHub | Version control and documentation |

## 5. Snowflake Infrastructure

The initial infrastructure includes:

| Object | Name | Purpose |
|---|---|---|
| Database | NAMASTEMART | Project database |
| Role | DE_ROLE | Dedicated pipeline role |
| Warehouse | MART_WH | Compute for pipeline operations |
| Resource Monitor | MART_RM | Warehouse credit usage guardrail |
| Schema | RAW | Bronze layer |
| Schema | CLEAN | Silver layer |
| Schema | MARTS | Gold layer |

Warehouse configuration:
- Size: XSMALL
- Auto Suspend: 60 seconds
- Auto Resume: Enabled
- Monthly Resource Monitor Quota: 10 credits

## 6. Repository Structure

```text
namaste-mart-snowflake-native-pipeline/
│
├── data/
│   └── raw/
│
├── snowflake/
│   ├── 01_setup/
│   ├── 02_file_formats/
│   ├── 03_stages/
│   ├── 04_data_ingestion/
│   ├── 05_bronze_layer/
│   ├── 06_silver_layer/
│   ├── 07_gold_layer/
│   ├── 08_streams_and_tasks/
│   ├── 09_dynamic_tables/
│   ├── 10_data_quality/
│   ├── 11_data_governance/
│   └── 12_business_queries/
│
├── architecture/
├── docs/
├── README.md
└── .gitignore
```

## 7. Implementation Progress

| Module | Description | Status |
|---|---|---|
| 01 | Snowflake Infrastructure Setup | Completed |
| 02 | File Format Configuration | Planned |
| 03 | Stage Creation | Planned |
| 04 | Data Ingestion | Planned |
| 05 | Bronze Layer | Planned |
| 06 | Silver Layer | Planned |
| 07 | Gold Layer | Planned |
| 08 | Streams and Tasks | Planned |
| 09 | Dynamic Tables | Planned |
| 10 | Data Quality | Planned |
| 11 | Data Governance | Planned |
| 12 | Business Analytics | Planned |

## 8. Project Objectives

- Build an end-to-end Snowflake-native data pipeline.
- Understand Snowflake storage and compute architecture.
- Implement batch and incremental data ingestion.
- Develop Bronze, Silver and Gold data layers.
- Explore Snowflake Streams and Tasks.
- Implement data quality and validation checks.
- Apply security and governance principles.
- Build analytical data models for business reporting.

## 9. Project Status

**Current Status: In Progress**

The initial Snowflake infrastructure has been configured. Development will continue incrementally, with SQL scripts, architecture diagrams and technical documentation maintained in this repository.