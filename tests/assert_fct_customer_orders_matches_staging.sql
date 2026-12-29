-- Returns customers that are missing from or extra in fct_customer_orders,
-- or whose count or dates differ from the orders in staging.
with expected as (
    select
        customers.customer_id,
        count(orders.order_id) as order_count,
        min(orders.order_date) as first_order_date,
        max(orders.order_date) as last_order_date
    from {{ ref('stg_customers') }} as customers
    left join {{ ref('stg_orders') }} as orders on customers.customer_id = orders.customer_id
    group by customers.customer_id
)

select
    expected.customer_id as expected_customer_id,
    actual.customer_id as actual_customer_id,
    expected.order_count as expected_order_count,
    actual.order_count as actual_order_count,
    expected.first_order_date as expected_first_order_date,
    actual.first_order_date as actual_first_order_date,
    expected.last_order_date as expected_last_order_date,
    actual.last_order_date as actual_last_order_date
from expected
full join {{ ref('fct_customer_orders') }} as actual on expected.customer_id = actual.customer_id
where
    expected.customer_id is distinct from actual.customer_id
    or expected.order_count is distinct from actual.order_count
    or expected.first_order_date is distinct from actual.first_order_date
    or expected.last_order_date is distinct from actual.last_order_date
