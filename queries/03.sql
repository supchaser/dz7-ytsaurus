USE primary;
PRAGMA yt.DefaultMemoryLimit = "1G";

INSERT INTO `//home/lab/funnel` WITH TRUNCATE
SELECT
    session_id,
    MAX(CASE WHEN event_type = 'add_to_cart' THEN 1 ELSE 0 END) AS cart_flag,
    MAX(CASE WHEN event_type = 'purchase' THEN 1 ELSE 0 END) AS buy_flag
FROM `//home/lab/events`
GROUP BY session_id;

COMMIT;

SELECT
    COUNT(*) AS visits,
    SUM(cart_flag) AS carts,
    SUM(buy_flag) AS orders
FROM `//home/lab/funnel`;
