-- Ensure all risk levels are valid
select *
from {{ ref('mart_customer_risk_profile') }}
where risk_level not in ('HIGH', 'MEDIUM', 'LOW')
