select 
    cast(promo_code as string) as promo_code,
    cast(discount_percentage as numeric(5,2)) as discount_percentage,
    cast(active_from as date) as active_from,
    cast(active_to as date) as active_to
from {{ source('rideshare_raw', 'raw_promotions') }}