USE primary;
PRAGMA yt.DefaultMemoryLimit = "1G";

SELECT
    visit_date,
    COUNT(*) AS visits,
    COUNT(DISTINCT user_id) AS visitors
FROM `//home/lab/sessions`
GROUP BY visit_date
ORDER BY visit_date;
