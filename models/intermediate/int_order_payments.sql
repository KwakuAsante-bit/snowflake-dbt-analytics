with orders as (
    select * from {{ ref('stg_orders') }}
),

payments as (
    select * from {{ ref('stg_payments') }}
),

payment_summary as (
    select
        order_id,
        sum(payment_amount) as total_paid,
        max(payment_date) as latest_payment_date,
        count(payment_id) as payment_count
    from payments
    where payment_status = 'paid'
    group by order_id
)

select
    orders.order_id,
    orders.customer_id,
    orders.order_date,
    orders.order_status,
    orders.order_amount,
    coalesce(payment_summary.total_paid, 0) as total_paid,
    payment_summary.latest_payment_date,
    coalesce(payment_summary.payment_count, 0) as payment_count
from orders
left join payment_summary
    on orders.order_id = payment_summary.order_id
