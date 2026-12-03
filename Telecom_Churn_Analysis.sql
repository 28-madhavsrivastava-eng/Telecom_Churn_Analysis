-- TELECOM CUSTOMER CHURN ANALYSIS (SQLite)
-- Run table setup first, then load the CSV data into customers using the
-- Python loading cell in your Colab notebook. Then run the 12 queries.
-- churn: 0 = Retained; 1 = Churned.

-- 1. CREATE TABLES
CREATE TABLE IF NOT EXISTS plans (
    plan_id INTEGER PRIMARY KEY,
    international_plan TEXT NOT NULL,
    voice_mail_plan TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    state TEXT,
    account_length INTEGER,
    area_code INTEGER,
    plan_id INTEGER,
    number_vmail_messages INTEGER,
    total_day_minutes REAL,
    total_day_calls INTEGER,
    total_day_charge REAL,
    total_eve_minutes REAL,
    total_eve_calls INTEGER,
    total_eve_charge REAL,
    total_night_minutes REAL,
    total_night_calls INTEGER,
    total_night_charge REAL,
    total_intl_minutes REAL,
    total_intl_calls INTEGER,
    total_intl_charge REAL,
    customer_service_calls INTEGER,
    churn INTEGER,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

-- 2. INSERT PLAN RECORDS (run only when plans table is empty)
INSERT OR IGNORE INTO plans VALUES (1, 'No', 'No');
INSERT OR IGNORE INTO plans VALUES (2, 'No', 'Yes');
INSERT OR IGNORE INTO plans VALUES (3, 'Yes', 'No');
INSERT OR IGNORE INTO plans VALUES (4, 'Yes', 'Yes');

-- 3. CHECK TABLE STRUCTURE
PRAGMA table_info(plans);
PRAGMA table_info(customers);

-- QUERY 1: Retrieving and Sorting Customer Records
-- Business question: Which customers have the longest account history,
-- and what is their current churn status?
SELECT customer_id, state, account_length, churn
FROM customers
ORDER BY account_length DESC
LIMIT 10;

-- QUERY 2: Filtering Customers Using WHERE, AND and IN
-- Business question: Which international-plan customers have made
-- more than three customer service calls?
SELECT c.customer_id, c.state, c.customer_service_calls, c.churn
FROM customers c
WHERE c.customer_service_calls > 3
AND c.plan_id IN (
    SELECT plan_id FROM plans
    WHERE international_plan = 'Yes'
);

-- QUERY 3: Filtering Using BETWEEN and LIKE
-- Business question: Which customers have account lengths between
-- 100 and 150 months and belong to states starting with N?
SELECT customer_id, state, account_length
FROM customers
WHERE account_length BETWEEN 100 AND 150
AND state LIKE 'N%';

-- QUERY 4: Handling Missing Values Using IS NULL and COALESCE
-- Business question: Are there customers with missing state information?
SELECT customer_id, state,
       COALESCE(state, 'Unknown') AS state_name
FROM customers
WHERE state IS NULL;

-- QUERY 5: Classifying Customers Using CASE WHEN
-- Business question: How can customers be classified by churn status?
SELECT customer_id, state, churn,
       CASE
           WHEN churn = 1 THEN 'Churned'
           WHEN churn = 0 THEN 'Retained'
       END AS customer_status
FROM customers
LIMIT 20;

-- QUERY 6: Aggregate Functions
-- Business question: What are the overall daily calling usage patterns?
SELECT COUNT(*) AS total_customers,
       SUM(total_day_minutes) AS total_day_usage,
       ROUND(AVG(total_day_minutes), 2) AS average_day_usage,
       MIN(total_day_minutes) AS minimum_day_usage,
       MAX(total_day_minutes) AS maximum_day_usage
FROM customers;

-- QUERY 7: Customer Churn Using GROUP BY
-- Business question: How many customers have left compared with those
-- who have continued using the service?
SELECT churn, COUNT(*) AS total_customers
FROM customers
GROUP BY churn;

-- QUERY 8: Service Calls and Churn Rate Using GROUP BY and HAVING
-- Business question: Which customer service-call categories have
-- higher churn rates?
SELECT customer_service_calls,
       COUNT(*) AS total_customers,
       ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM customers
GROUP BY customer_service_calls
HAVING COUNT(*) > 50
ORDER BY churn_rate DESC;

-- QUERY 9: Combining Customer and Plan Tables Using INNER JOIN
-- Business question: How do plan combinations relate to customer churn?
SELECT p.international_plan, p.voice_mail_plan,
       COUNT(c.customer_id) AS total_customers,
       SUM(c.churn) AS churned_customers,
       ROUND(AVG(c.churn) * 100, 2) AS churn_rate
FROM customers c
INNER JOIN plans p ON c.plan_id = p.plan_id
GROUP BY p.international_plan, p.voice_mail_plan;

-- QUERY 10: Combining Customer and Plan Tables Using LEFT JOIN
-- Business question: How many customers are associated with each plan?
SELECT p.plan_id, p.international_plan, p.voice_mail_plan,
       COUNT(c.customer_id) AS total_customers
FROM plans p
LEFT JOIN customers c ON p.plan_id = c.plan_id
GROUP BY p.plan_id, p.international_plan, p.voice_mail_plan;

-- QUERY 11: State-Wise Customer Churn
-- Business question: Which states have the highest customer churn rates?
SELECT state,
       COUNT(*) AS total_customers,
       SUM(churn) AS churned_customers,
       ROUND(AVG(churn) * 100, 2) AS churn_rate
FROM customers
GROUP BY state
HAVING COUNT(*) >= 10
ORDER BY churn_rate DESC
LIMIT 10;

-- QUERY 12: Comparing Usage Patterns by Churn Status
-- Business question: How do usage patterns differ between churned
-- and retained customers?
SELECT churn,
       COUNT(*) AS total_customers,
       ROUND(AVG(total_day_minutes), 2) AS avg_day_minutes,
       ROUND(AVG(total_eve_minutes), 2) AS avg_evening_minutes,
       ROUND(AVG(total_night_minutes), 2) AS avg_night_minutes,
       ROUND(AVG(total_intl_minutes), 2) AS avg_international_minutes,
       ROUND(AVG(customer_service_calls), 2) AS avg_service_calls
FROM customers
GROUP BY churn;
