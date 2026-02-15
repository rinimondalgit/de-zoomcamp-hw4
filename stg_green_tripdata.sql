week4\models\staging\stg_green_tripdata.sql
SELECT
    *,
    'Green' AS service_type
FROM {{ source('staging', 'green_tripdata') }}
