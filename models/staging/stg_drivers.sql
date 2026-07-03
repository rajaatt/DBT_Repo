select 
    cast(driver_id as string) as driver_id,
    cast(first_name as string) as first_name,
    cast(last_name as string) as last_name,
    cast(license_number as string) as license_number,
    cast(rating as numeric(3,2)) as driver_rating,
    cast(joined_date as date) as joined_date
from {{ source('rideshare_raw', 'raw_drivers') }}