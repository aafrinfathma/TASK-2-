-- Assuming exit_id is PK and startups already exist in startups table
SET SQL_SAFE_UPDATES=0;
DELETE FROM exits;
INSERT INTO exits (exit_id, startup_id, exit_type, exit_date, exit_value_usd, acquirer, notes)
VALUES
-- 1. Acquisition with undisclosed value
(1, 1, 'Acquisition', '2023-04-10', NULL, 'TechGlobal Ltd', 'Value not disclosed'),

-- 2. Merger with zero payout
(2, 2, 'Merger', '2022-12-20', 0, 'AgriCo', 'Merger with no cash'),

-- 3. IPO with real value
(3, 3, 'IPO', '2021-08-05', 3500000000, NULL, 'IPO on NSE/BSE'),

-- 4. Acquisition with disclosed value
(4, 4, 'Acquisition', '2020-11-15', 150000000, 'GlobalMart', 'Cash acquisition'),

-- 5. Failed exit, no acquirer, zero value
(5, 5, 'Bankruptcy', '2022-03-01', 0, NULL, 'Liquidation without recovery'),

-- 6. Acquisition, value undisclosed
(6, 6, 'Acquisition', '2023-01-25', NULL, 'SoftAsia Holdings', 'Confidential deal'),

-- 7. Merger with symbolic token value
(7, 7, 'Merger', '2021-06-12', 1, 'EduHub Ltd', 'Token value merger'),

-- 8. IPO with massive success
(8, 8, 'IPO', '2022-10-10', 6000000000, NULL, 'Oversubscribed IPO'),

-- 9. Acquisition, disclosed
(9, 9, 'Acquisition', '2019-09-30', 45000000, 'FinTechCorp', 'Cash + Stock deal'),

-- 10. Acquisition but value undisclosed
(10, 10, 'Acquisition', '2023-07-19', NULL, 'GreenEnergy Inc', 'Confidential deal');

-- Example 1 : To check the exit status 
-- Returns "unknown value" if NULL
-- Returns "zero exit value" if 0
-- Returns "value:$ + amount" if amount is provided
-- Distinguish between NULL, 0, and real values
SELECT exit_id, startup_id,
       CASE
           WHEN exit_value_usd IS NULL THEN 'Unknown Value'
           WHEN exit_value_usd = 0 THEN 'Zero Value Exit'
           ELSE CONCAT('Value: $', FORMAT(exit_value_usd, 0))
       END AS exit_status
FROM exits;

-- example 2
-- Count exit types by value category
-- groups the exit_types based on their exit amount
SELECT exit_type,
       SUM(CASE WHEN exit_value_usd IS NULL THEN 1 ELSE 0 END) AS unknown_value,
       SUM(CASE WHEN exit_value_usd = 0 THEN 1 ELSE 0 END) AS zero_value,
       SUM(CASE WHEN exit_value_usd > 0 THEN 1 ELSE 0 END) AS positive_value
FROM exits
GROUP BY exit_type;

-- example 3
-- Average exit values (ignoring NULL)
SELECT exit_type, AVG(exit_value_usd) AS avg_exit_value
FROM exits
WHERE exit_value_usd IS NOT NULL
GROUP BY exit_type;

-- example 4
-- Average exit values (treating NULL as 0)
SELECT exit_type, AVG(COALESCE(exit_value_usd, 0)) AS avg_exit_value_incl_unknown
FROM exits
GROUP BY exit_type;

-- example 3 and 4 emphasises the importance of including NULL while performing aggregate functions like AVG
-- Both scenarios have differnt outputs

-- example 5
-- Find top 3 exits by value
SELECT exit_id, startup_id, exit_type, exit_value_usd
FROM exits
WHERE exit_value_usd IS NOT NULL
ORDER BY exit_value_usd DESC
LIMIT 3;



