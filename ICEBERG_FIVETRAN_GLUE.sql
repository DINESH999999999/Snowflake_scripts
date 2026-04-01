CREATE OR REPLACE EXTERNAL VOLUME FIVETRAN_GLUE_ICEBERG_EXTERNAL_VOLUME
  STORAGE_LOCATIONS =
    (
      (
        NAME = 'FIVETRAN_GLUE_ICEBERG_EXTERNAL_VOLUME'
        STORAGE_PROVIDER = 'S3'
        STORAGE_BASE_URL = 's3://s3-datalake-ta-poc/fivetran_test/'
        STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::380536267471:role/snowflake_glue_role'
      
        )
    )
  ALLOW_WRITES = TRUE;

DESC EXTERNAL VOLUME FIVETRAN_GLUE_ICEBERG_EXTERNAL_VOLUME

CREATE OR REPLACE CATALOG INTEGRATION SNOWFLAKE_GLUE_CATALOG
  CATALOG_SOURCE = ICEBERG_REST
  TABLE_FORMAT = ICEBERG
  REST_CONFIG = (
    CATALOG_URI = 'https://glue.ap-south-1.amazonaws.com/iceberg'
    CATALOG_API_TYPE = AWS_GLUE
    CATALOG_NAME = '380536267471'
  )
  REST_AUTHENTICATION = (
    TYPE = SIGV4
    SIGV4_IAM_ROLE = 'arn:aws:iam::380536267471:role/snowflake_glue_role'
    SIGV4_SIGNING_REGION = 'ap-south-1'
  )
  ENABLED = TRUE;

  DESC CATALOG INTEGRATION SNOWFLAKE_GLUE_CATALOG;

SELECT SYSTEM$VERIFY_EXTERNAL_VOLUME('FIVETRAN_GLUE_ICEBERG_EXTERNAL_VOLUME');

SELECT SYSTEM$CATALOG_LINK_STATUS('SNOWFLAKE_GLUE_CATALOG');

CREATE DATABASE FIVETRAN_GLUE_DB
  LINKED_CATALOG = (
    CATALOG = 'SNOWFLAKE_GLUE_CATALOG'  
  )
  EXTERNAL_VOLUME = 'FIVETRAN_GLUE_ICEBERG_EXTERNAL_VOLUME';


SELECT 'GOVINDA',* FROM FIVETRAN_GLUE_DB.GOV.SALES 
WHERE 
C_CUSTOMER_SK = 28437730;

UPDATE FIVETRAN_GLUE_DB.GOV.SALES
SET C_BIRTH_YEAR = 2004
WHERE  C_CUSTOMER_SK = 28437730

UPDATE FIVETRAN_GLUE_DB.GOV.SALES 
SET add_column = 'ADDING COLUMN'

ALTER ICEBERG TABLE FIVETRAN_GLUE_DB.GOV.SALES 
DROP COLUMN "c_last_review_date";

ALTER ICEBERG TABLE FIVETRAN_GLUE_DB.GOV.SALES
ADD COLUMN "add_column" varchar




FIVETRAN_GLUE_DB."gov"."sales"FIVETRAN_GLUE_DB."gov"."sales"








;

CREATE OR REPLACE ICEBERG TABLE "FIVETRAN_GLUE_DB"."gov"."account" (
    "account_id" bigint,
    "account_name" VARCHAR,
    "account_status" VARCHAR
);

INSERT INTO ICEBERG TABLE (account_id,
account_name,
account_status)

select 
    c_customer_id,c_customer_sk, "c_first_name"

from "FIVETRAN_GLUE_DB"."gov"."sales"

select * from  "FIVETRAN_GLUE_DB"."gov"."sales"
select * from  "FIVETRAN_GLUE_DB"."gov"."account"

ALTER ICEBERG TABLE "FIVETRAN_GLUE_DB"."gov"."account" 
ALTER COLUMN "account_id" SET DATA TYPE NUMBER 

DROP TABLE "FIVETRAN_GLUE_DB"."gov"."account"

SELECT * FROM "FIVETRAN_GLUE_DB"."gov".SALES



insert into "FIVETRAN_GLUE_DB"."gov"."account" 
select c_customer_sk,c_customer_id,c_first_name from "FIVETRAN_GLUE_DB"."gov"."sales" where "c_birth_country" = 'HAITI'


SELECT 'h',count(*) FROM FIVETRAN_GLUE_DB.GOV.account

SELECT 'GOVINDA',*,'AARAVAMUDHA' FROM FIVETRAN_GLUE_DB.GOV.account ORDER BY account_id DESC

SELECT SYSTEM$AUTO_REFRESH_STATUS('FIVETRAN_GLUE_DB.GOV.sales');


    ALTER ICEBERG TABLE FIVETRAN_GLUE_DB."gov"."account" REFRESH;

    
CREATE OR REPLACE ICEBERG TABLE "FIVETRAN_GLUE_DB"."gov"."account" (
    "account_id" bigint,
    "account_name" VARCHAR,
    "account_status" VARCHAR
)
    AUTO_REFRESH = TRUE;


SELECT * FROM "FIVETRAN_GLUE_DB"."gov"."account" 
;
INSERT INTO FIVETRAN_GLUE_DB."gov"."sales" 
VALUES (
    'MANUAL_OVERRIDE',           -- _file
    -1,                                           -- _line
    CURRENT_TIMESTAMP(),             -- _modified
    CURRENT_TIMESTAMP(),             -- _fivetran_synced
    99999999,                                    -- c_customer_sk
    'AAAAAAAAEOMOBLBA',                          -- c_customer_id
    1465719,                                     -- c_current_cdemo_sk
    6324,                                        -- c_current_hdemo_sk
    1609217,                                     -- c_current_addr_sk
    6244960,                                     -- c_first_shipto_date_sk
    22449572,                                    -- c_first_sales_date_sk
    'Mr.',                                       -- c_salutation
    'Robert',                                    -- c_first_name
    'Sullivan',                                  -- c_last_name
    'Y',                                         -- c_preferred_cust_flag
    22,                                          -- c_birth_day
    10,                                          -- c_birth_month
    1965,                                        -- c_birth_year
    'VANUATU',                                   -- c_birth_country
    'Robert.Sullivan@v8uQNvOR9P7TZ.com',         -- c_email_address
    99999999,                                         -- c_last_review_date (assuming string, remove quotes if NUMBER)
    2452336
);


select * from FIVETRAN_GLUE_DB."gov"."sales" 

update FIVETRAN_GLUE_DB."gov"."sales"
set "#_file" = 'NAN' , _line = 2000,
"_modified"= '9999-09-09 06:53:53.000 -0800', 
"_fivetran_synced" = '9999-09-09 06:53:53.000 -0800'
where c_customer_sk=99999999
;

SELECT * FROM SNOWFLAKE_SAMPLE_DATA.TPCDS_SF10TCL.CUSTOMER WHERE C_CUSTOMER_SK NOT IN (SELECT "c_customer_sk" FROM FIVETRAN_GLUE_DB."gov"."sales") LIMIT 100 

;
SELECT * FROM FIVETRAN_GLUE_DB."gov"."sales" 
;
SELECT * FROM FIVETRAN_GLUE_DB."gov"."customer" 
;

