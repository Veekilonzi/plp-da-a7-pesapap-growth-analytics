
-- VALIDATION: How many transactions happened before user signup?
SELECT COUNT(*) AS invalid_signup_transactions
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE DATE(t.txn_date) < DATE(u.signup_date);


-- A: How many users signed up in each county?
SELECT
    county,
    COUNT(*) AS total_users
FROM users
GROUP BY county
ORDER BY total_users DESC;


-- B: How many users came from each acquisition channel?
SELECT
    acquisition_channel,
    COUNT(*) AS total_users
FROM users
GROUP BY acquisition_channel
ORDER BY total_users DESC;


-- C: What is the total transaction value by product?
SELECT
    product,
    SUM(amount) AS total_transaction_value
FROM transactions
GROUP BY product
ORDER BY total_transaction_value DESC;


-- D: Which users made the most transactions?
SELECT
    user_id,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY user_id
ORDER BY transaction_count DESC
LIMIT 10;


-- E: What is the average transaction amount by product?
SELECT
    product,
    ROUND(AVG(amount), 2) AS average_amount
FROM transactions
GROUP BY product;


-- F: Which counties generate the highest transaction value?
SELECT
    u.county,
    SUM(t.amount) AS total_value
FROM users u
JOIN transactions t
    ON u.user_id = t.user_id
GROUP BY u.county
ORDER BY total_value DESC;


-- G: How does monthly transaction value change?
WITH monthly_revenue AS (
    SELECT
        strftime('%Y-%m', txn_date) AS month,
        SUM(amount) AS revenue
    FROM transactions
    GROUP BY strftime('%Y-%m', txn_date)
),
monthly_comparison AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (ORDER BY month) AS previous_revenue
    FROM monthly_revenue
)
SELECT
    month,
    revenue,
    previous_revenue,
    CASE
        WHEN previous_revenue IS NULL THEN 'No previous month'
        WHEN revenue > previous_revenue THEN 'Growth'
        WHEN revenue < previous_revenue THEN 'Decline'
        ELSE 'No change'
    END AS revenue_trend
FROM monthly_comparison;


-- H: How does monthly active user count change?
WITH monthly_users AS (
    SELECT
        strftime('%Y-%m', txn_date) AS month,
        COUNT(DISTINCT user_id) AS active_users
    FROM transactions
    GROUP BY strftime('%Y-%m', txn_date)
),
user_comparison AS (
    SELECT
        month,
        active_users,
        LAG(active_users) OVER (ORDER BY month) AS previous_active_users
    FROM monthly_users
)
SELECT
    month,
    active_users,
    previous_active_users,
    CASE
        WHEN previous_active_users IS NULL THEN 'No previous month'
        WHEN active_users > previous_active_users THEN 'Growth'
        WHEN active_users < previous_active_users THEN 'Decline'
        ELSE 'No change'
    END AS user_trend
FROM user_comparison;
