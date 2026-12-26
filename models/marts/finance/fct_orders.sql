with orders as (

    select * from {{ ref('stg_jaffle_shop__orders') }}

),

payments as (

    select * from {{ ref('stg_stripe__payments') }}

),

successful_payments as (

    select
        order_id,
        sum(amount) as amount

    from payments
    where status = 'success'
    group by order_id

),

final as (

    select
        orders.order_id,
        orders.customer_id,
        successful_payments.amount

    from orders
    inner join successful_payments using (order_id)

)

select * from final