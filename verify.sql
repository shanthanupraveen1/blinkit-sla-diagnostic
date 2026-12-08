-- verify.sql: row counts and status split
SELECT COUNT(*) FROM dark_stores;
-- result: 13
SELECT COUNT(*) FROM hour_bands;
-- result: 17
SELECT COUNT(*) FROM orders;
-- result: 6000
SELECT status, COUNT(*) FROM orders GROUP BY status;
-- result: Cancelled 384, Delivered 5616
