{{ config(store_failures = true) }}

select customer_id, sum(amount) as total_amount
from {{ ref('fct_orders') }} 
where amount < 0
group by customer_id