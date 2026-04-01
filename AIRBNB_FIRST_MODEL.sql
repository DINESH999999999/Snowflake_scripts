WITH RAW_LISTINGS AS 
(
SELECT * FROM AIRBNB.RAW.RAW_LISTINGS
)
SELECT
    id AS listing_id,
    name AS listing_name,
    listing_url,
    room_type,
    minimum_nights,
    host_id,
    price AS price_str,
    created_at,
    updated_at
FROM
    RAW_LISTINGS;
    


SELECT * FROM AIRBNB.DEV.DIM_HOSTS_CLEANSED;

SELECT * FROM AIRBNB.DEV.FCT_REVIEWS
MINUS
SELECT * FROM AIRBNB.DEV.SRC_REVIEWS
MINUS
SELECT * FROM AIRBNB.RAW.RAW_REVIEWS ORDER BY DATE DESC;
MINUS
;

SELECT * FROM AIRBNB.RAW.RAW_REVIEWS WHERE COMMENTS IS NOT NULL ORDER BY DATE DESC;

SELECT * FROM AIRBNB.DEV.SRC_REVIEWS WHERE REVIEW_TEXT IS NOT NULL ORDER BY REVIEW_DATE DESC;        ;

SELECT * FROM AIRBNB.DEV.FCT_REVIEWS ORDER BY REVIEW_DATE DESC;



INSERT INTO "AIRBNB"."RAW"."RAW_REVIEWS"
VALUES (2111678, CURRENT_TIMESTAMP(), 'jyujewedcsdv', 'Awesome!', 'positive');

 
UPDATE AIRBNB.RAW.RAW_LISTINGS SET MINIMUM_NIGHTS=30,
    updated_at=CURRENT_TIMESTAMP() WHERE ID=3176;;


UPDATE AIRBNB.RAW.RAW_LISTINGS SET 
MINIMUM_NIGHTS = 20
WHERE ID = 5220557;

SELECT * FROM  AIRBNB.DEV.SCD_RAW_LISTINGS
;
SELECT * FROM AIRBNB.RAW.RAW_LISTINGS   
;

SELECT * FROM  AIRBNB.DEV.SCD_RAW_LISTINGS_CHECK;

SELECT * FROM AIRBNB.DEV.SCD_RAW_LISTINGSCOPY;

SELECT * FROM  AIRBNB.DEV.SCD_RAW_LISTINGS; 


WITH src_reviews AS (
  SELECT * FROM AIRBNB.DEV.src_reviews
)
SELECT
  md5(cast(coalesce(cast(LISTING_ID as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(REVIEW_DATE as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(REVIEWER_NAME as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(REVIEW_TEXT as TEXT), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(REVIEW_SENTIMENT as TEXT), '_dbt_utils_surrogate_key_null_') as TEXT))
    AS review_id,
  *
  FROM src_reviews
WHERE review_text is not null

    
;
