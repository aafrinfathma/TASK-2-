-- What is COALESCE()?
-- COALESCE(expr1, expr2, …) returns the first non-NULL value in the list.
-- It is commonly used to handle missing values (NULL) by replacing them with a default.

-- example 1
-- Replace NULL exit values with 0 for reporting
SELECT exit_id, startup_id, exit_type,
       COALESCE(exit_value_usd, 0) AS safe_exit_value
FROM exits;
/*📌 Explanation:

If exit_value_usd is NULL → it will be replaced with 0.

If exit_value_usd has a number (including 0), it keeps that number.*/

-- example 2
-- Replace NULL acquirer name
-- Show acquirer name, replace NULL with 'Unknown Buyer'
SELECT exit_id, startup_id, exit_type,
       COALESCE(acquirer, 'Unknown Buyer') AS acquirer_name
FROM exits;
/*📌 Explanation:

If the acquirer field is missing (NULL), the query will display "Unknown Buyer".*/