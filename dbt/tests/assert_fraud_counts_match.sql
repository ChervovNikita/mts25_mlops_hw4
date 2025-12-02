-- Ensure fraud count never exceeds total transaction count
select *
from {{ ref('mart_fraud_by_state') }}
where fraud_count > total_transactions
