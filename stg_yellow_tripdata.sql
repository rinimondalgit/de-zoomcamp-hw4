week4\models\staging\stg_yellow_tripdata.sql

SELECT
    *,
    'Yellow' AS service_type
FROM {{ source('staging', 'yellow_tripdata') }}
