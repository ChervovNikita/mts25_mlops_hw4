{{
    config(
        materialized='table'
    )
}}

with transactions as (
    select * from {{ ref('stg_transactions') }}
),

customer_stats as (
    select
        customer_name,
        first_name,
        last_name,
        gender,
        state,
        count(*) as total_transactions,
        sum(is_fraud) as fraud_count,
        round(sum(is_fraud) * 100.0 / count(*), 2) as fraud_rate,
        sum(amount) as total_amount,
        avg(amount) as avg_amount,
        min(transaction_date) as first_transaction_date,
        max(transaction_date) as last_transaction_date,
        datediff('day', min(transaction_date), max(transaction_date)) as customer_tenure_days,
        count(distinct category) as unique_categories,
        count(distinct merchant) as unique_merchants
    from transactions
    group by customer_name, first_name, last_name, gender, state
),

risk_profile as (
    select
        *,
        {{ risk_level('fraud_rate') }} as risk_level
    from customer_stats
)

select * from risk_profile
order by fraud_rate desc, total_transactions desc
