week4\models\intermediate\int_trips_unioned.sql


SELECT * FROM {{ ref('stg_green_tripdata') }}

UNION ALL

SELECT * FROM {{ ref('stg_yellow_tripdata') }}
