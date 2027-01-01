/*
===============================================================================
Project     : Namaste Mart
Description : Create file formats and an internal landing stage.

Purpose:
    1. Set the execution role, warehouse and target schema.
    2. Create CSV and JSON file formats.
    3. Create an internal named stage for source file landing.
    4. Enable directory table metadata for the stage.
    5. Inspect staged CSV and JSON files before ingestion.
    6. Explore file metadata and perform basic source profiling.

Snowflake Objects:
    - Database     : NAMASTEMART
    - Schema       : RAW
    - CSV Format   : CSV_FF
    - JSON Format  : JSON_FF
    - Internal Stage: LANDING
===============================================================================
*/

--step1: set the account with the obejects created.
USE ROLE DE_ROLE;
USE WAREHOUSE MART_WH;
USE SCHEMA NAMASTEMART.RAW;

--step2: create the file formats, this will show how to read the files. 
CREATE OR REPLACE FILE FORMAT CSV_FF
    TYPE = CSV
    SKIP_HEADER = 1
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    NULL_IF = ('', 'NULL')
    EMPTY_FIELD_AS_NULL = TRUE;

-- JSON file format
CREATE OR REPLACE FILE FORMAT JSON_FF
    TYPE = JSON;

--step3: create the landing zone for source files. 
CREATE OR REPLACE STAGE LANDING
    DIRECTORY = (ENABLE = TRUE)
    COMMENT = 'Daily file drops from the namastemart source systems';

-- check what is landed
LIST @LANDING;

--step4: query a file directory, before loading
SELECT $1, $2, $3, $4, $5, $6, $7
FROM @LANDING/orders_20261101.csv (FILE_FORMAT => 'CSV_FF')
LIMIT 10;

--step5: file metadata: this tells which file and line each row came from.
SELECT 
    METADATA$FILENAME AS file_name,
    METADATA$FILE_ROW_NUMBER AS line_no,
    $1 AS order_id, $3 AS order_ts, $4 AS status
FROM @LANDING (FILE_FORMAT => 'CSV_FF', PATTERN => '.*orders_.*[.]csv')
LIMIT 10;

--step6: profile a file before loading, rows per status
SELECT 
    $4 AS status,
    COUNT(*) AS row_count
FROM @LANDING/orders_20261101.csv (FILE_FORMAT => 'CSV_FF')
GROUP BY $4
ORDER BY row_count DESC;

--step7: Each parsed JSON document is returned as a VARIANT value.
SELECT
    $1
FROM @LANDING/events_20261101.json (FILE_FORMAT => 'JSON_FF')
LIMIT 5;

--step8: verification steps
-- Verify file formats
SHOW FILE FORMATS IN SCHEMA NAMASTEMART.RAW;

-- Verify stage
SHOW STAGES IN SCHEMA NAMASTEMART.RAW;

-- Check staged files
LIST @LANDING;