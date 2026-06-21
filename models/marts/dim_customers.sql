with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('fct_orders') }}
),

customer_orders as (
    select
        customer_id,
        count(order_id) as total_orders,
        sum(order_amount) as lifetime_order_value,
        sum(total_paid) as lifetime_paid_value,
        min(order_date) as first_order_date,
        max(order_date) as most_recent_order_date
    from orders
    group by customer_id
)

select
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    customers.email,
    customers.customer_created_at,
    coalesce(customer_orders.total_orders, 0) as total_orders,
    coalesce(customer_orders.lifetime_order_value, 0) as lifetime_order_value,
    coalesce(customer_orders.lifetime_paid_value, 0) as lifetime_paid_value,
    customer_orders.first_order_date,
    customer_orders.most_recent_order_date
from customers
left join customer_orders
    on customers.customer_id = customer_orders.customer_id
