select
    id as customer_id,
    first_name,
    email,
    region,
    cast(created_at as date) as created_on
from {{ source('raw', 'customers') }}
