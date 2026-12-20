USE primary;
PRAGMA yt.DefaultMemoryLimit = "1G";

SELECT
    s.device AS device,
    COUNT(*) AS carts,
    SUM(1 - f.buy_flag) AS abandoned,
    100.0 * SUM(1 - f.buy_flag) / COUNT(*) AS abandon_pct
FROM `//home/lab/sessions` AS s
INNER JOIN `//home/lab/funnel` AS f ON s.session_id = f.session_id
WHERE f.cart_flag = 1
GROUP BY s.device
ORDER BY abandon_pct DESC, device;
