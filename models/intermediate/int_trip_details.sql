with trips as (
    select * from {{ ref('stg_trips') }}
),

customers as (
    select customer_id, first_name, last_name, email from {{ ref('stg_customers') }}
),

drivers as (
    -- Fetching the driver details from our SCD Type 2 snapshot
    select driver_id, first_name, last_name, driver_rating 
    from {{ ref('snp_drivers') }}
    where dbt_valid_to is null -- strictly pulls the currently active state
),

pickup_loc as (
    select location_id, zone_name as pickup_zone, borough as pickup_borough from {{ ref('stg_locations') }}
),

dropoff_loc as (
    select location_id, zone_name as dropoff_zone, borough as dropoff_borough from {{ ref('stg_locations') }}
)

select
    -- Core Trip Dimensions
    t.trip_id,
    t.trip_status,
    t.requested_at,
    t.started_at,
    t.completed_at,
    
    -- Customer Details
    t.customer_id,
    c.first_name as customer_first_name,
    c.last_name as customer_last_name,
    c.email as customer_email,
    
    -- Driver Details
    t.driver_id,
    d.first_name as driver_first_name,
    d.last_name as driver_last_name,
    d.driver_rating,
    
    -- Spatial Details
    t.pickup_location_id,
    p.pickup_zone,
    p.pickup_borough,
    t.dropoff_location_id,
    dr.dropoff_zone,
    dr.dropoff_borough,
    
    -- Metrics
    t.trip_distance_miles,
    t.trip_duration_minutes,
    t.fare_amount,
    t.tip_amount,
    t.toll_amount,
    (t.fare_amount + t.tip_amount + t.toll_amount) as total_amount_charged

from trips t
left join customers c on t.customer_id = c.customer_id
left join drivers d on t.driver_id = d.driver_id
left join pickup_loc p on t.pickup_location_id = p.location_id
left join dropoff_loc dr on t.dropoff_location_id = dr.location_id