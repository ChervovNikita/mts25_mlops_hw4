{{
    config(
        materialized='table'
    )
}}

with transactions as (
    select * from {{ ref('stg_transactions') }}
),

fraud_by_category as (
    select
        category,
        count(*) as total_transactions,
        sum(is_fraud) as fraud_count,
        round(sum(is_fraud) * 100.0 / count(*), 2) as fraud_rate,
        sum(amount) as total_amount,
        sumIf(amount, is_fraud = 1) as fraud_amount,
        avg(amount) as avg_transaction_amount,
        avgIf(amount, is_fraud = 1) as avg_fraud_amount,
        count(distinct merchant) as unique_merchants,
        count(distinct customer_name) as unique_customers
    from transactions
    group by category
    order by fraud_rate desc
)

select * from fraud_by_category
