select 
    cast(location_id as string) as location_id,
    cast(zone_name as string) as zone_name,
    cast(borough as string) as borough,
    cast(latitude as numeric(9,6)) as latitude,
    cast(longitude as numeric(9,6)) as longitude
from {{ source('rideshare_raw', 'raw_locations') }}