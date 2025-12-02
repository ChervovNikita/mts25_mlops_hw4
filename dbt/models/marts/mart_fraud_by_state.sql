{{
    config(
        materialized='table'
    )
}}

with transactions as (
    select * from {{ ref('stg_transactions') }}
),

fraud_by_state as (
    select
        state,
        count(*) as total_transactions,
        sum(is_fraud) as fraud_count,
        round(sum(is_fraud) * 100.0 / count(*), 2) as fraud_rate,
        sum(amount) as total_amount,
        sumIf(amount, is_fraud = 1) as fraud_amount,
        count(distinct customer_name) as unique_customers,
        count(distinct merchant) as unique_merchants,
        avg(amount) as avg_amount,
        {{ risk_level('round(sum(is_fraud) * 100.0 / count(*), 2)') }} as risk_level
    from transactions
    group by state
    order by fraud_rate desc
)

select * from fraud_by_state
