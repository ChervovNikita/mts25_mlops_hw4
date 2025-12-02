USE transactions_db;

SELECT
    us_state,
    ARGMAX(cat_id, amount) AS cat_id,
    MAX(amount) AS max_amount
FROM transactions
GROUP BY us_state
ORDER BY us_state;
