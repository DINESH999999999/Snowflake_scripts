CREATE OR REPLACE STORAGE INTEGRATION AZURE_CONTAINER
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = AZURE
  ENABLED = TRUE
  AZURE_TENANT_ID = '71dbb522-5704-4537-9f25-6ad2dcd4278d'
  STORAGE_ALLOWED_LOCATIONS =('azure://tasnowflake.blob.core.windows.net/snowflakecontainer/exports/');
;

DESC STORAGE INTEGRATION AZURE_CONTAINER
;

s3://snowflakebucketta/exports/
;

https://tasnowflake.blob.core.windows.net/snowflakecontainer/exports/people-100000.csv


CREATE STORAGE INTEGRATION AZURE_CONTAINER
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = AZURE
  ENABLED = TRUE
  AZURE_TENANT_ID = '71dbb522-5704-4537-9f25-6ad2dcd4278d'
  STORAGE_ALLOWED_LOCATIONS = ('azure://snowflakecontainer.blob.core.windows.net/exports/');


DESC STORAGE integration AZURE_CONTAINER;


DESC STORAGE integration s3_bucket;

DESC STAGE S3_STAGE;

s3://snowflakebucketta/exports/
s3://snowflakebucketta/exports/
fekyfusnowflakepacint;
fekyfusnowflakepacint;

CREATE OR REPLACE STAGE AZURE_STAGE
STORAGE_INTEGRATION = AZURE_CONTAINER
URL = 'azure://tasnowflake.blob.core.windows.net/snowflakecontainer/exports/';



list @AZURE_STAGE;

