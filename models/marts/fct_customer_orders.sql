select
    customers.customer_id,
    count(orders.order_id) as order_count,
    min(orders.order_date) as first_order_date,
    max(orders.order_date) as last_order_date
from {{ ref('dim_customers') }} as customers
left join {{ ref('fct_orders') }} as orders on customers.customer_id = orders.customer_id
group by customers.customer_id
