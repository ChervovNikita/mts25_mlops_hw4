{{
    config(
        materialized='table'
    )
}}

with transactions as (
    select * from {{ ref('stg_transactions') }}
),

daily_state_agg as (
    select
        transaction_date,
        state,
        count(*) as transaction_count,
        sum(amount) as total_amount,
        avg(amount) as avg_amount,
        quantile(0.95)(amount) as p95_amount,
        countIf(amount_bucket in ('large', 'xlarge')) as large_transaction_count,
        round(countIf(amount_bucket in ('large', 'xlarge')) * 100.0 / count(*), 2) as large_transaction_pct,
        sum(is_fraud) as fraud_count,
        round(sum(is_fraud) * 100.0 / count(*), 2) as fraud_rate
    from transactions
    group by transaction_date, state
)

select * from daily_state_agg
