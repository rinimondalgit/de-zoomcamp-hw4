week4\models\marts\fct_monthly_zone_revenue.sql

SELECT
    service_type,
    DATE_TRUNC(pickup_datetime, MONTH) AS revenue_month,
    SUM(total_amount) AS total_revenue
FROM {{ ref('int_trips_unioned') }}
GROUP BY 1,2

