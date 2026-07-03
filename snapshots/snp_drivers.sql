{% snapshot snp_drivers %}

{{
    config(
      target_database='DBT_SNOW',
      target_schema='PUBLIC',
      unique_key='driver_id',
      strategy='check',
      check_cols=['driver_rating', 'license_number'],
    )
}}

select 
    driver_id,
    first_name,
    last_name,
    license_number,
    driver_rating,
    joined_date
from {{ ref('stg_drivers') }}

{% endsnapshot %}