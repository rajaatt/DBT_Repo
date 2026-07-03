with source_data as (
    select * from {{ source('rideshare_raw', 'raw_trips') }}
),

renamed_and_cast as (
    select
        -- primary key
        cast(trip_id as string) as trip_id,
        
        -- foreign keys
        cast(customer_id as string) as customer_id,
        cast(driver_id as string) as driver_id,
        cast(vehicle_id as string) as vehicle_id,
        cast(pickup_location_id as string) as pickup_location_id,
        cast(dropoff_location_id as string) as dropoff_location_id,
        
        -- timestamps
        cast(requested_at as timestamp) as requested_at,
        cast(started_at as timestamp) as started_at,
        cast(completed_at as timestamp) as completed_at,
        
        -- metrics & details
        cast(trip_distance_miles as numeric(16, 2)) as trip_distance_miles,
        cast(trip_duration_minutes as integer) as trip_duration_minutes,
        cast(fare_amount as numeric(16, 2)) as fare_amount,
        cast(tip_amount as numeric(16, 2)) as tip_amount,
        cast(toll_amount as numeric(16, 2)) as toll_amount,
        cast(status as string) as trip_status

    from source_data
)

select * from renamed_and_cast