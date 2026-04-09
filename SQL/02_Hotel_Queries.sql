SELECT u.user_id, u.name, b.room_no AS last_booked_room, b.booking_date
FROM users u
JOIN (
    SELECT user_id, room_no, booking_date,
           ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
    FROM bookings
) b ON u.user_id = b.user_id AND b.rn = 1
ORDER BY u.user_id;

SELECT bk.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings bk
JOIN booking_commercials bc ON bk.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bk.booking_date) = 2021 AND MONTH(bk.booking_date) = 11
GROUP BY bk.booking_id
ORDER BY total_billing_amount DESC;

SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021 AND MONTH(bc.bill_date) = 10
GROUP BY bc.bill_id
HAVING bill_amount > 1000
ORDER BY bill_amount DESC;

WITH monthly_items AS (
    SELECT MONTH(bc.bill_date) AS mnth,
           i.item_name,
           SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), i.item_name
),
ranked AS (
    SELECT mnth, item_name, total_qty,
           RANK() OVER (PARTITION BY mnth ORDER BY total_qty DESC) AS most_rank,
           RANK() OVER (PARTITION BY mnth ORDER BY total_qty ASC) AS least_rank
    FROM monthly_items
)
SELECT mnth AS month_number,
       MAX(CASE WHEN most_rank = 1 THEN item_name END) AS most_ordered_item,
       MAX(CASE WHEN least_rank = 1 THEN item_name END) AS least_ordered_item
FROM ranked
WHERE most_rank = 1 OR least_rank = 1
GROUP BY mnth
ORDER BY mnth;

WITH bill_totals AS (
    SELECT bc.bill_id,
           bk.user_id,
           MONTH(bc.bill_date) AS mnth,
           SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    JOIN bookings bk ON bc.booking_id = bk.booking_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY bc.bill_id, bk.user_id, MONTH(bc.bill_date)
),
ranked AS (
    SELECT mnth, user_id, bill_id, bill_amount,
           DENSE_RANK() OVER (PARTITION BY mnth ORDER BY bill_amount DESC) AS rnk
    FROM bill_totals
)
SELECT r.mnth AS month_number,
       r.bill_id,
       u.user_id,
       u.name AS customer_name,
       r.bill_amount
FROM ranked r
JOIN users u ON r.user_id = u.user_id
WHERE r.rnk = 2
ORDER BY r.mnth;
