with orders as (

    select
        order_id,
        order_date

    from {{ ref('stg_jaffle_shop__orders') }}

),

order_payments as (

    select
        order_id,
        amount

    from {{ ref('fct_orders') }}

),

daily_orders as (

    select
        orders.order_date,
        count(distinct orders.order_id) as order_count,
        count(distinct order_payments.order_id) as paid_order_count,
        coalesce(sum(order_payments.amount), 0) as total_revenue,
        avg(order_payments.amount) as average_paid_order_value

    from orders
    left join order_payments using (order_id)

    group by orders.order_date

)

select *

from daily_orders

order by order_date