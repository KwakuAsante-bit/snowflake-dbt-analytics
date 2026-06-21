select
    order_id,
    order_status,
    payment_state,
    total_paid
from {{ ref('fct_orders') }}
where order_status = 'completed'
  and payment_state != 'paid'
