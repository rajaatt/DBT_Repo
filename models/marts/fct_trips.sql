{{
    config(
        materialized='incremental',
        unique_key='trip_id',
        on_schema_change='sync_all_columns',
        post_hook="GRANT SELECT ON {{ this }} TO ROLE PUBLIC;"
    )
}}

with intermediate_trips as (
    select * from {{ ref('int_trip_details') }}
)

select
    trip_id,
    customer_id,
    driver_id,
    pickup_location_id,
    dropoff_location_id,
    trip_status,
    requested_at,
    started_at,
    completed_at,
    trip_distance_miles,
    trip_duration_minutes,
    fare_amount,
    tip_amount,
    toll_amount,
    total_amount_charged
from intermediate_trips

{% if is_incremental() %}
    -- This filter ensures we only process new records when running incrementally
    where requested_at > (select max(requested_at) from {{ this }})
{% endif %}