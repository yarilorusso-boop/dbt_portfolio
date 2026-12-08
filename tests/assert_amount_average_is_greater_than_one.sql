{{ config(enabled = false) }}
select
    customer_id, count(customer_id)
from {{ ref('customer_orders') }}
group by 1
having count(customer_id) > 1 