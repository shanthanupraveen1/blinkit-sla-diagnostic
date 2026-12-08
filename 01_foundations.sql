-- (a) WHERE: stores in Mumbai
SELECT * FROM dark_stores WHERE city = 'Mumbai';

-- (b) DISTINCT: the list of clusters
SELECT DISTINCT cluster FROM dark_stores;

-- (c) LIKE: stores whose name starts with Powai (3 rows)
SELECT * FROM dark_stores WHERE store_name LIKE 'Powai%';

-- (d) ORDER BY + LIMIT: 5 slowest orders, ties by order_id ascending
SELECT order_id, delivery_minutes FROM orders ORDER BY delivery_minutes DESC, order_id ASC LIMIT 5;

-- (e) BETWEEN: orders delivered in 11 to 15 minutes inclusive (1079 rows)
SELECT order_id, delivery_minutes FROM orders WHERE delivery_minutes BETWEEN 11 AND 15;

-- (f) IS NULL: orders with no delivery time (384 rows)
SELECT order_id, status FROM orders WHERE delivery_minutes IS NULL;

-- (g) temporary column with an alias: minutes over the 10 minute rule, delivered orders
SELECT order_id, delivery_minutes, delivery_minutes - 10 AS minutes_over_sla FROM orders WHERE status = 'Delivered';
