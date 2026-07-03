select 
    cast(customer_id as string) as customer_id,
    cast(first_name as string) as first_name,
    cast(last_name as string) as last_name,
    cast(email as string) as email,
    cast(phone as string) as phone,
    cast(signup_date as date) as signup_date
from {{ source('rideshare_raw', 'raw_customers') }}