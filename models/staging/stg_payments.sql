select 
    cast(payment_id as string) as payment_id,
    cast(trip_id as string) as trip_id,
    cast(payment_method as string) as payment_method,
    cast(amount as numeric(16,2)) as payment_amount,
    cast(status as string) as payment_status,
    cast(processed_at as timestamp) as processed_at
from {{ source('rideshare_raw', 'raw_payments') }}