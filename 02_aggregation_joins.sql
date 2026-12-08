-- 2a: overall compliance, rule delivery_minutes <= 10
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS overall_compliance_pct FROM orders;

-- 2a (strict): overall if the rule were delivery_minutes < 10
SELECT ROUND(COUNT(*) * 100.0 / (SELECT COUNT(delivery_minutes) FROM orders), 2) AS strict_under_10_pct FROM orders WHERE delivery_minutes < 10;

-- 2b: compliance by city
SELECT s.city, COUNT(*) AS delivered_orders, ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct FROM orders o INNER JOIN dark_stores s ON o.store_id = s.store_id WHERE o.status = 'Delivered' GROUP BY s.city ORDER BY compliance_pct ASC;

-- 2b: compliance by cluster
SELECT s.cluster, COUNT(*) AS delivered_orders, ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct FROM orders o INNER JOIN dark_stores s ON o.store_id = s.store_id WHERE o.status = 'Delivered' GROUP BY s.cluster ORDER BY compliance_pct ASC;

-- 2c: compliance by hour band
SELECT h.band, COUNT(*) AS delivered_orders, ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct FROM orders o INNER JOIN hour_bands h ON STRFTIME('%H', o.order_ts) = h.hour_text WHERE o.status = 'Delivered' GROUP BY h.band ORDER BY compliance_pct ASC;

-- 2d: compliance by category, only categories with more than 1000 delivered orders
SELECT category, COUNT(*) AS delivered_orders, ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct FROM orders WHERE status = 'Delivered' GROUP BY category HAVING COUNT(*) > 1000 ORDER BY compliance_pct ASC;

-- 2e: orders handled per store, fewest first (LEFT JOIN keeps stores with no orders)
SELECT s.store_name, COUNT(o.order_id) AS orders_handled FROM dark_stores s LEFT JOIN orders o ON s.store_id = o.store_id GROUP BY s.store_id, s.store_name ORDER BY orders_handled ASC, s.store_name ASC;

