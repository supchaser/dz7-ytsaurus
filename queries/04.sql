USE primary;
PRAGMA yt.DefaultMemoryLimit = "1G";

SELECT
    s.channel AS channel,
    COUNT(*) AS visits,
    SUM(f.buy_flag) AS orders,
    100.0 * SUM(f.buy_flag) / COUNT(*) AS conversion_pct
FROM `//home/lab/sessions` AS s
INNER JOIN `//home/lab/funnel` AS f ON s.session_id = f.session_id
GROUP BY s.channel
ORDER BY conversion_pct DESC, channel;
