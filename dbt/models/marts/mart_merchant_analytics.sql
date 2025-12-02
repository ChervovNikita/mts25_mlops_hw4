{{
    config(
        materialized='table'
    )
}}

with transactions as (
    select * from {{ ref('stg_transactions') }}
),

merchant_stats as (
    select
        merchant,
        count(*) as total_transactions,
        sum(is_fraud) as fraud_count,
        round(sum(is_fraud) * 100.0 / count(*), 2) as fraud_rate,
        sum(amount) as total_revenue,
        avg(amount) as avg_transaction_amount,
        count(distinct customer_name) as unique_customers,
        count(distinct category) as categories_served,
        count(distinct state) as states_served,
        min(transaction_date) as first_transaction_date,
        max(transaction_date) as last_transaction_date,
        any(merchant_lat) as merchant_lat,
        any(merchant_lon) as merchant_lon
    from transactions
    group by merchant
),

merchant_analytics as (
    select
        *,
        {{ risk_level('fraud_rate') }} as risk_level,
        case
            when fraud_rate >= 15 or fraud_count >= 10 then 1
            else 0
        end as is_suspicious
    from merchant_stats
)

select * from merchant_analytics
order by total_revenue desc
