select 
    cast(event_id as string) as event_id,
    cast(trip_id as string) as trip_id,
    cast(event_type as string) as event_type,
    cast(occurred_at as timestamp) as occurred_at
from {{ source('rideshare_raw', 'raw_trip_events') }}