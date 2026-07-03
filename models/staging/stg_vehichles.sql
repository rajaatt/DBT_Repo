select 
    cast(vehicle_id as string) as vehicle_id,
    cast(model as string) as vehicle_model,
    cast(make as string) as vehicle_make,
    cast(year as integer) as vehicle_year,
    cast(license_plate as string) as license_plate
from {{ source('rideshare_raw', 'raw_vehicles') }}