week4\models\staging\stg_fhv_tripdata.sql

SELECT *
FROM {{ source('staging', 'fhv_tripdata') }}
