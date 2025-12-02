USE hotel_assignment;

-- 4. Most & least ordered item of each month (ONLY_FULL_GROUP_BY compatible)
WITH monthly_totals AS (
    SELECT 
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS month,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON i.item_id = bc.item_id
    GROUP BY DATE_FORMAT(bc.bill_date, '%Y-%m'), i.item_name
),
ranked AS (
    SELECT 
        month,
        item_name,
        total_qty,
        ROW_NUMBER() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rn_desc,
        ROW_NUMBER() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rn_asc
    FROM monthly_totals
)
SELECT month,
       MAX(CASE WHEN rn_desc = 1 THEN item_name END) AS most_ordered_item,
       MAX(CASE WHEN rn_asc = 1 THEN item_name END) AS least_ordered_item
FROM ranked
GROUP BY month
ORDER BY month;
