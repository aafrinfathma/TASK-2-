USE indian_unicorns_analytics;

select * from industries;

-- INSERT QUERIES
INSERT INTO INDUSTRIES (industry_name,sub_industry)
VALUES ("Agri-tech","Farm Automation");

-- Insert a new Funding Round
INSERT INTO funding_rounds (startup_id, round_type, raised_amount_usd, currency, announced_date, post_money_valuation_usd, lead_investor_id, notes)
VALUES (1, 'Series A', 25000000, 'USD', '2021-08-10', 150000000, 1, 'Strong participation from global VCs');

-- Insert values using SELECT
-- Insert new funding round records for startups that had exits
INSERT INTO funding_rounds (startup_id, round_type, raised_amount_usd, currency, announced_date)
SELECT startup_id, 'IPO', exit_value_usd, 'USD', exit_date
FROM exits
WHERE exit_type = 'IPO';
/* 📌 Here:

Data comes directly from the exits table.

Only IPO exits are inserted into funding_rounds. */

-- Update Multiple Rows
-- Use CASE to update multiple rows in one query.
-- Update exit_value_usd for multiple exits
UPDATE exits
SET exit_value_usd = CASE 
    WHEN exit_id = 1 THEN 1800000000
    WHEN exit_id = 2 THEN 0
    WHEN exit_id = 3 THEN 2500000000
    ELSE exit_value_usd
END
WHERE exit_id IN (1,2,3);
-- THIS UPDATES 3 ROWS IN ONE QUERY

-- A startup where employees are not yet known (NULL)
-- Handling missing data with NULL
INSERT INTO startups (name, short_desc, founded_date, industry_id, headquarters_location_id, stage, current_status, website, employees)
VALUES ('StealthAI', 'Early-stage AI startup', '2023-11-01', 1, 1, 'seed', 'active', 'https://stealthai.in', NULL);

-- Insert a startup without specifying created_at (DEFAULT will apply)
-- Handling missing data with DEFAULT
-- Here, no value is provided fot the column Time_stamp in this table
-- It gets filled automatically with the current_timestamp due to the DEFAULT CURRENT_TIMESTAMP constarint added in the source code of this table.
INSERT INTO startups (name, short_desc, founded_date, industry_id, headquarters_location_id, stage, current_status, website, employees)
VALUES ('GreenPay', 'Eco-friendly payments app', '2022-06-15', 2, 2, 'growth', 'active', 'https://greenpay.in', 150);


-- Update Queries
-- Update Startup Stage
UPDATE startups
SET stage = 'unicorn', employees = 1200
WHERE startup_id = 1;

-- Update Investor Website
UPDATE investors
SET website = 'https://accelindia.com'
WHERE investor_id = 1;

-- Using Math Operators in update queries
-- Update Monthly Metrics (Revenue Growth)
UPDATE monthly_metrics
SET revenue_usd = revenue_usd + 100000, active_users = active_users + 5000
WHERE startup_id = 1 AND metric_month = '2023-06-01';


-- Delete Queries
-- Delete a Funding Round
DELETE FROM funding_rounds
WHERE round_id = 1;

-- Using Logical Operators
-- Delete a Patent
DELETE FROM patents
WHERE patent_id = 1 AND startup_id = 1;

-- Using Cascade on Delete Queries
-- Delete a Startup (will cascade delete in all dependent tables)
DELETE FROM startups
WHERE startup_id = 1;

/* Tables that directly reference startups (with ON DELETE CASCADE)

funding_rounds

FK: startup_id → startups(startup_id)

✅ All funding rounds of that startup will be deleted.

founders

FK: startup_id → startups(startup_id)

✅ All founders linked to the startup will be deleted.

startup_tags

FK: startup_id → startups(startup_id)

✅ All tags associated with the startup will be deleted.

patents

FK: startup_id → startups(startup_id)

✅ All patents will be deleted.

exits

FK: startup_id → startups(startup_id)

✅ Any exit record will be deleted.

regulatory_events

FK: startup_id → startups(startup_id)

✅ All regulatory events will be deleted.

monthly_metrics

FK: startup_id → startups(startup_id)

✅ All metrics will be deleted.

🔹 Tables that are indirectly affected

round_participants

FK: round_id → funding_rounds(round_id) (ON DELETE CASCADE)

✅ When funding rounds are deleted, all their participants are also deleted

*/



