with order_payments as (
    select * from {{ ref('int_order_payments') }}
)

select
    order_id,
    customer_id,
    order_date,
    order_status,
    order_amount,
    total_paid,
    payment_count,
    case
        when total_paid >= order_amount then 'paid'
        when total_paid = 0 then 'unpaid'
        else 'partially_paid'
    end as payment_state
from order_payments
