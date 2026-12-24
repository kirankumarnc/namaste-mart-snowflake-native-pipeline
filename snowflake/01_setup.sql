/*
===============================================================================
Project     : namaste_mart, a snowflake native engineerig project.
Description : Establish the foundational Snowflake infrastructure for the Namaste Mart data engineering pipeline.
Purpose:
    1. Set ACCOUNTADMIN as the initial administrative execution role.
    2. Create a dedicated Data Engineering role (DE_ROLE).
    3. Configure role hierarchy and user access.
    4. Create a dedicated virtual warehouse (MART_WH).
    5. Configure warehouse auto-suspend and auto-resume settings.
    6. Create and configure a Resource Monitor (MART_RM) for cost control.
    7. Grant the required privileges to DE_ROLE.
    8. Create the NAMASTEMART database.
    9. Create the RAW, CLEAN and MARTS schemas representing the Bronze, Silver and Gold layers.

Snowflake Objects Created:
- Role              : DE_ROLE
- Virtual Warehouse : MART_WH
- Resource Monitor  : MART_RM
- Database          : NAMASTEMART
- Schemas           : RAW, CLEAN, MARTS

Execution Context:
Initial Role       : ACCOUNTADMIN
Pipeline Role      : DE_ROLE
Compute Warehouse  : MART_WH
===============================================================================
*/

--step1: set the account
USE ROLE ACCOUNTADMIN;

--step2: Create a dedicated role for the pipeline
CREATE ROLE IF NOT EXISTS DE_ROLE;
GRANT ROLE DE_ROLE TO ROLE SYSADMIN;
SET my_user = CURRENT_USER();
GRANT ROLE DE_ROLE TO USER IDENTIFIER($my_user);

--step3: create a dedicated warehouse for pipeline
CREATE WAREHOUSE IF NOT EXISTS MART_WH WITH
    WAREHOUSE_SIZE = 'XSMALL'
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    INITIALLY_SUSPENDED = TRUE;

--step3: cost guardrail: suspend the warehouse after 10 credits a month
CREATE RESOURCE MONITOR IF NOT EXISTS MART_RM
    WITH CREDIT_QUOTA = 10
    FREQUENCY = MONTHLY
    START_TIMESTAMP = IMMEDIATELY
    TRIGGERS ON 80 PERCENT DO NOTIFY
             ON 100 PERCENT DO SUSPEND;

--step4: attach the resource monitor to the warehouse. 
ALTER WAREHOUSE MART_WH SET RESOURCE_MONITOR = MART_RM;

--step5: grant privileges for the pipeline role.
GRANT USAGE, OPERATE ON WAREHOUSE MART_WH TO ROLE DE_ROLE;
GRANT CREATE DATABASE ON ACCOUNT TO ROLE DE_ROLE;
GRANT EXECUTE TASK ON ACCOUNT TO ROLE DE_ROLE;

--step5: use the pipeline role and build the required database and schemas.
USE ROLE DE_ROLE;
USE WAREHOUSE MART_WH;

--create database called namastemart
CREATE DATABASE IF NOT EXISTS NAMASTEMART;

--create three schemas one for bronze, one for silver and one for gold.
CREATE SCHEMA IF NOT EXISTS NAMASTEMART.RAW;    -- bronze: data exactly as received.
CREATE SCHEMA IF NOT EXISTS NAMASTEMART.CLEAN;  -- silver: deduplicated, typed, validated.
CREATE SCHEMA IF NOT EXISTS NAMASTEMART.MARTS;  -- gold: star schema for analytics

--step6: checks and verification points. 
SHOW SCHEMAS IN DATABASE NAMASTEMART;
SHOW ROLES LIKE 'DE_ROLE';
SHOW WAREHOUSES LIKE 'MART_WH';
SHOW RESOURCE MONITORS;
SELECT CURRENT_ROLE(), CURRENT_WAREHOUSE();