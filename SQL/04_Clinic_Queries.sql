USE clinic_assignment;

-- 1. Revenue from each sales channel in a given year
SELECT 
    sales_channel,
    SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- 2. Top 10 most valuable customers for a given year
SELECT 
    c.uid,
    c.name,
    SUM(s.amount) AS total_spent
FROM clinic_sales s
JOIN customer c ON c.uid = s.uid
WHERE YEAR(s.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;

-- 3. Month-wise revenue, expense, profit and status
WITH rev AS (
    SELECT 
        DATE_FORMAT(datetime, '%Y-%m') AS month_key,
        SUM(amount) AS revenue
    FROM clinic_sales
    GROUP BY DATE_FORMAT(datetime, '%Y-%m')
),
exp AS (
    SELECT 
        DATE_FORMAT(datetime, '%Y-%m') AS month_key,
        SUM(amount) AS expense
    FROM expenses
    GROUP BY DATE_FORMAT(datetime, '%Y-%m')
)
SELECT 
    r.month_key AS month,
    r.revenue,
    COALESCE(e.expense, 0) AS expense,
    r.revenue - COALESCE(e.expense, 0) AS profit,
    CASE 
        WHEN r.revenue - COALESCE(e.expense, 0) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM rev r
LEFT JOIN exp e ON r.month_key = e.month_key
ORDER BY r.month_key;

-- 4. Most profitable clinic per city per month
WITH clinic_rev AS (
    SELECT
        cl.city,
        cs.cid,
        DATE_FORMAT(cs.datetime, '%Y-%m') AS month_key,
        SUM(cs.amount) AS revenue
    FROM clinic_sales cs
    JOIN clinics cl ON cl.cid = cs.cid
    GROUP BY cl.city, cs.cid, DATE_FORMAT(cs.datetime, '%Y-%m')
),
clinic_exp AS (
    SELECT
        cid,
        DATE_FORMAT(datetime, '%Y-%m') AS month_key,
        SUM(amount) AS expense
    FROM expenses
    GROUP BY cid, DATE_FORMAT(datetime, '%Y-%m')
),
profit_table AS (
    SELECT
        r.city,
        r.cid,
        r.month_key,
        r.revenue - COALESCE(e.expense, 0) AS profit
    FROM clinic_rev r
    LEFT JOIN clinic_exp e
        ON r.cid = e.cid AND r.month_key = e.month_key
),
ranked AS (
    SELECT
        city,
        month_key,
        cid,
        profit,
        ROW_NUMBER() OVER (PARTITION BY city, month_key ORDER BY profit DESC) AS rn
    FROM profit_table
)
SELECT city, month_key, cid, profit
FROM ranked
WHERE rn = 1
ORDER BY month_key, city;

-- 5. Second least profitable clinic per state per month
WITH clinic_rev AS (
    SELECT
        cl.state,
        cs.cid,
        DATE_FORMAT(cs.datetime, '%Y-%m') AS month_key,
        SUM(cs.amount) AS revenue
    FROM clinic_sales cs
    JOIN clinics cl ON cl.cid = cs.cid
    GROUP BY cl.state, cs.cid, DATE_FORMAT(cs.datetime, '%Y-%m')
),
clinic_exp AS (
    SELECT
        cid,
        DATE_FORMAT(datetime, '%Y-%m') AS month_key,
        SUM(amount) AS expense
    FROM expenses
    GROUP BY cid, DATE_FORMAT(datetime, '%Y-%m')
),
profit_table AS (
    SELECT
        r.state,
        r.cid,
        r.month_key,
        r.revenue - COALESCE(e.expense, 0) AS profit
    FROM clinic_rev r
    LEFT JOIN clinic_exp e
        ON r.cid = e.cid AND r.month_key = e.month_key
),
ranked_state AS (
    SELECT
        state,
        month_key,
        cid,
        profit,
        ROW_NUMBER() OVER (PARTITION BY state, month_key ORDER BY profit ASC) AS rn
    FROM profit_table
)
SELECT state, month_key, cid, profit
FROM ranked_state
WHERE rn = 2
ORDER BY month_key, state;
