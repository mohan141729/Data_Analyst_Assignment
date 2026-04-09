SET @target_year = 2021;
SET @target_month = 11;

SELECT sales_channel,
       SUM(amount) AS total_revenue,
       COUNT(oid) AS total_orders
FROM clinic_sales
WHERE YEAR(datetime) = @target_year
GROUP BY sales_channel
ORDER BY total_revenue DESC;

SELECT c.uid, c.name, c.mobile,
       SUM(cs.amount) AS total_spend,
       COUNT(cs.oid) AS total_orders
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = @target_year
GROUP BY c.uid, c.name, c.mobile
ORDER BY total_spend DESC
LIMIT 10;

WITH monthly_revenue AS (
    SELECT MONTH(datetime) AS mnth, SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = @target_year
    GROUP BY MONTH(datetime)
),
monthly_expense AS (
    SELECT MONTH(datetime) AS mnth, SUM(amount) AS total_expense
    FROM expenses
    WHERE YEAR(datetime) = @target_year
    GROUP BY MONTH(datetime)
)
SELECT r.mnth AS month_number,
       r.total_revenue,
       COALESCE(e.total_expense, 0) AS total_expense,
       r.total_revenue - COALESCE(e.total_expense, 0) AS profit,
       CASE
           WHEN r.total_revenue - COALESCE(e.total_expense, 0) >= 0 THEN 'Profitable'
           ELSE 'Not-Profitable'
       END AS status
FROM monthly_revenue r
LEFT JOIN monthly_expense e ON r.mnth = e.mnth
ORDER BY r.mnth;

WITH clinic_rev AS (
    SELECT cid, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = @target_year AND MONTH(datetime) = @target_month
    GROUP BY cid
),
clinic_exp AS (
    SELECT cid, SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = @target_year AND MONTH(datetime) = @target_month
    GROUP BY cid
),
clinic_profit AS (
    SELECT cl.cid, cl.clinic_name, cl.city, cl.state,
           COALESCE(cr.revenue, 0) AS revenue,
           COALESCE(ce.expense, 0) AS expense,
           COALESCE(cr.revenue, 0) - COALESCE(ce.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_rev cr ON cl.cid = cr.cid
    LEFT JOIN clinic_exp ce ON cl.cid = ce.cid
),
ranked AS (
    SELECT *, RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM clinic_profit
)
SELECT city, cid, clinic_name, revenue, expense, profit
FROM ranked
WHERE rnk = 1
ORDER BY city;

WITH clinic_rev AS (
    SELECT cid, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = @target_year AND MONTH(datetime) = @target_month
    GROUP BY cid
),
clinic_exp AS (
    SELECT cid, SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = @target_year AND MONTH(datetime) = @target_month
    GROUP BY cid
),
clinic_profit AS (
    SELECT cl.cid, cl.clinic_name, cl.city, cl.state,
           COALESCE(cr.revenue, 0) AS revenue,
           COALESCE(ce.expense, 0) AS expense,
           COALESCE(cr.revenue, 0) - COALESCE(ce.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_rev cr ON cl.cid = cr.cid
    LEFT JOIN clinic_exp ce ON cl.cid = ce.cid
),
ranked AS (
    SELECT *, DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM clinic_profit
)
SELECT state, cid, clinic_name, city, revenue, expense, profit
FROM ranked
WHERE rnk = 2
ORDER BY state;
