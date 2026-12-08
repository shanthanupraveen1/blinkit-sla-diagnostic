-- 4a: daily compliance, delivered orders only
SELECT order_date, COUNT(*) AS delivered_orders, ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct FROM orders WHERE status = 'Delivered' GROUP BY order_date ORDER BY order_date;

-- 4b: first 7 days
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS first_7_days_pct FROM orders WHERE order_date BETWEEN '2026-10-05' AND '2026-10-11';

-- 4b: last 7 days
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS last_7_days_pct FROM orders WHERE order_date BETWEEN '2026-10-26' AND '2026-11-01';
