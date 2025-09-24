# 🦄 Indian Unicorn Startups – SQL Queries Practice  

This project demonstrates various **SQL query operations** on an Indian Unicorn Startup dataset.  
The focus is on **data manipulation, referential integrity, default values, handling `NULL` and `0`, and advanced functions like `COALESCE()`.**  

---

## 1. 🔹 DML Queries (INSERT, UPDATE, DELETE)  
```sql
-- Insert a new startup exit
INSERT INTO exits (exit_id, startup_id, exit_type, exit_date, exit_value_usd, acquirer, notes)
VALUES (1, 1, 'Acquisition', '2023-04-10', 1500000000, 'TechGlobal Ltd', 'Successful exit');

-- Update exit value
UPDATE exits
SET exit_value_usd = 2000000000
WHERE exit_id = 1;

-- Delete exit record
DELETE FROM exits
WHERE exit_id = 1;
```

---

## 2. 🔹 ON DELETE CASCADE  
Foreign key constraints are set with **`ON DELETE CASCADE`**, ensuring child records are automatically removed when a parent is deleted.  

```sql
-- Funding rounds linked to startups
CREATE TABLE funding_rounds (
    round_id INT AUTO_INCREMENT PRIMARY KEY,
    startup_id INT NOT NULL,
    ...
    FOREIGN KEY (startup_id) REFERENCES startups(startup_id) ON DELETE CASCADE
);
```

📌 If a startup is deleted, all its funding rounds are deleted automatically.  

---

## 3. 🔹 Default Constraint  
Default values ensure fields are populated even when data is missing.  

```sql
-- Default status for startups is 'active'
ALTER TABLE startups
MODIFY current_status ENUM('active','inactive','acquired') DEFAULT 'active';

-- Default created_at timestamp
CREATE TABLE startups (
    ...
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

## 4. 🔹 Handling NULL and 0  
- **`NULL`** = missing or unknown value  
- **`0`** = known value, explicitly zero  

```sql
-- Exit value not disclosed (NULL)
INSERT INTO exits (exit_id, startup_id, exit_type, exit_date, exit_value_usd, acquirer, notes)
VALUES (2, 3, 'IPO', '2023-05-01', NULL, 'Public', 'Value not disclosed');

-- Exit with zero value
INSERT INTO exits (exit_id, startup_id, exit_type, exit_date, exit_value_usd, acquirer, notes)
VALUES (3, 4, 'Merger', '2022-12-20', 0, 'AgriCo', 'Merged without payout');
```

---

## 5. 🔹 COALESCE Function  
`COALESCE()` returns the first non-NULL value in a list.  

```sql
-- Replace NULL exit values with 0
SELECT exit_id, COALESCE(exit_value_usd, 0) AS safe_exit_value
FROM exits;

-- Replace NULL acquirer with 'Unknown Buyer'
SELECT exit_id, COALESCE(acquirer, 'Unknown Buyer') AS acquirer_name
FROM exits;
```

---

## 6. 🔹 IS NULL  
Used to test if a column has `NULL` values.  

```sql
-- Find startups with missing exit values
SELECT * FROM exits
WHERE exit_value_usd IS NULL;

-- Count number of NULL exit values
SELECT COUNT(*) AS missing_values
FROM exits
WHERE exit_value_usd IS NULL;
```

---

## 📌 Key Takeaways
- **DML** → Perform basic insert, update, delete operations.  
- **ON DELETE CASCADE** → Maintain referential integrity.  
- **Default constraints** → Auto-fill missing values.  
- **NULL vs 0** → Differentiate missing data from zero values.  
- **COALESCE()** → Replace NULL with safe defaults.  
- **IS NULL** → Detect missing values easily.  

---

✨ This project provides a strong foundation for **SQL competitions, database management, and data analysis tasks.**


---

## 7. 🔹 Insert Using SELECT  
Insert rows into a table by selecting data from another table.  

```sql
-- Insert new funding round records for startups that had exits
INSERT INTO funding_rounds (startup_id, round_type, raised_amount_usd, currency, announced_date)
SELECT startup_id, 'IPO', exit_value_usd, 'USD', exit_date
FROM exits
WHERE exit_type = 'IPO';
```

---

## 8. 🔹 Update Multiple Rows  
Update several rows in one query using `CASE`.  

```sql
-- Update exit_value_usd for multiple exits
UPDATE exits
SET exit_value_usd = CASE 
    WHEN exit_id = 1 THEN 1800000000
    WHEN exit_id = 2 THEN 0
    WHEN exit_id = 3 THEN 2500000000
    ELSE exit_value_usd
END
WHERE exit_id IN (1,2,3);
```

---

## 9. 🔹 Insert Partial Values  
Insert records without specifying all columns (using defaults).  

```sql
-- Insert startup with only mandatory fields, rest use defaults
INSERT INTO startups (name, industry_id, headquarters_location_id)
VALUES ('NextGen AI', 1, 3);
```

📌 Non-specified fields (like `stage`, `current_status`, `created_at`) are filled with defaults or NULLs.
