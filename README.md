# Namaste Mart – Snowflake Native Data Engineering Project

## 1. Project Overview

Namaste Mart is an e-commerce company building a scalable, end-to-end data engineering pipeline using Snowflake-native capabilities.

The project focuses on transforming raw business data into clean, structured and business-ready datasets using Snowflake for data ingestion, storage, transformation, orchestration and governance.

The entire data engineering workflow will be implemented using Snowflake-native features without relying on external data engineering or orchestration tools.

> **Project Disclaimer**
>
> Namaste Mart is a self-driven learning and demonstration project designed to simulate a real-world e-commerce data engineering environment using Snowflake-native capabilities.
>
> The business scenario, requirements, architecture, and implementation are created for educational and practical demonstration purposes. They do not represent requirements from an actual business client or production organization.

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
| Git | Version control |
| GitHub | Source code management, documentation and project tracking |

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

### Warehouse Configuration

- Warehouse Size: XSMALL
- Auto Suspend: 60 seconds
- Auto Resume: Enabled
- Initially Suspended: Enabled
- Monthly Resource Monitor Quota: 10 credits
- Notification Threshold: 80%
- Suspension Threshold: 100%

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

## 8. Project Management & Development Workflow

Project development and task tracking are managed using GitHub Issues and GitHub Projects.

Each major implementation activity is tracked through an individual GitHub Issue to maintain visibility into development progress, technical requirements and validation activities.

### 8.1 Development Workflow

The project follows a structured development lifecycle:

**1. Create GitHub Issue**

- Define the implementation objective.
- Document the scope of work.
- Define acceptance criteria and validation requirements.

**2. Develop SQL Scripts**

- Understand the Snowflake concepts involved.
- Develop and execute SQL scripts in Snowflake.
- Save the corresponding SQL scripts in the local project repository.

**3. Validate and Document**

- Execute and validate the implementation in Snowflake.
- Verify the created objects and expected results.
- Document technical decisions, configurations and validation results.
- Update the README or supporting documentation when required.

**4. Commit and Push**

- Commit the validated SQL scripts and documentation.
- Push changes to the GitHub repository.
- Reference the corresponding GitHub Issue in the commit message.

**5. Update and Close GitHub Issue**

- Update the implementation details.
- Complete the acceptance criteria.
- Record validation results.
- Close the issue after successful implementation and validation.

### 8.2 GitHub Project Board

A GitHub Project board is used to track the status of implementation activities.

**Project Board:** [Namaste Mart – Snowflake Native Pipeline](https://github.com/users/kirankumarnc/projects/4/views/1)

| Status | Description |
|---|---|
| Backlog | Identified activities planned for future implementation |
| Todo | Activities ready for development |
| In Progress | Activities currently being implemented |
| Done | Activities implemented, validated and committed to GitHub |

### 8.3 Issue Tracking

Each major project component is tracked independently through GitHub Issues.

Issues include:

- Implementation objectives
- Technical scope
- Acceptance criteria
- Validation checklist
- Related SQL scripts
- Implementation and testing updates

This approach provides traceability between project requirements, implementation, validation and source code changes.

## 9. Architecture & Technical Documentation

The project will maintain separate architecture diagrams and technical documents to explain the solution design and implementation.

### Architecture Diagrams

- High-Level Solution Architecture
- Snowflake Platform Architecture
- Data Ingestion Architecture
- Medallion Architecture
- Incremental Processing Architecture
- Dimensional Data Model

### Technical Documentation

- Project Scope and Business Requirements
- Source-to-Target Mapping
- Data Dictionary
- Data Quality Rules
- Data Model Design
- Pipeline Execution Guide
- Data Governance Design
- Troubleshooting Guide

These documents will be added and updated as the project progresses.

## 10. Project Objectives

- Build an end-to-end Snowflake-native data pipeline.
- Understand Snowflake storage and compute architecture.
- Implement batch and incremental data ingestion.
- Develop Bronze, Silver and Gold data layers.
- Explore Snowflake Streams and Tasks.
- Understand Task DAG orchestration.
- Implement Dynamic Tables.
- Implement data quality and validation checks.
- Apply security and governance principles.
- Build analytical data models for business reporting.
- Practise Git version control and GitHub-based project management.

## 11. Project Status

**Current Status: In Progress**

The initial Snowflake infrastructure has been implemented. Final validation of pipeline role permissions is pending.

The project will be developed incrementally, with SQL scripts, architecture diagrams, technical documentation and implementation progress maintained in GitHub.

---

**Project:** Namaste Mart  
**Repository:** namaste-mart-snowflake-native-pipeline  
**Primary Platform:** Snowflake  
**Version Control:** Git & GitHub  
**Development Approach:** Incremental, documented and validated implementation
