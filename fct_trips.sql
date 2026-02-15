week4\models\marts\fct_trips.sql

SELECT
    service_type,
    DATE_TRUNC(pickup_datetime, MONTH) AS trip_month,
    COUNT(*) AS trip_count
FROM {{ ref('int_trips_unioned') }}
GROUP BY 1,2
