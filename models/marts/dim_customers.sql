select
    customer_id,
    region,
    created_on
from {{ ref('stg_customers') }}
