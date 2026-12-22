CREATE DATABASE Portfolio_Complaints;

SELECT * FROM Complaints_Cleaned;	

USE Portfolio_Complaints;
GO


-- QUESTION 1: Which products have the most complaints, and are companies responding on time?
-- Business Reason: Find which financial product causes the most customer pain 
-- and check if companies are meeting legal deadlines.


SELECT 
    product,
    COUNT(*) AS total_complaints,
    ROUND(CAST(COUNT(*) AS FLOAT) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS pct_of_all_complaints,
    SUM(CASE WHEN timely_response = 'Yes' THEN 1 ELSE 0 END) AS timely_count,
    ROUND(CAST(SUM(CASE WHEN timely_response = 'Yes' THEN 1 ELSE 0 END) AS FLOAT) * 100.0 / COUNT(*), 2) AS timely_response_rate_pct
FROM dbo.Complaints_Cleaned
GROUP BY product
ORDER BY total_complaints DESC;



-- ==============================================================================
-- QUESTION 2: How do customers submit complaints, and which channel causes the longest forwarding delay?
-- Business Reason: See if online complaints are processed faster than paper/mail.
-- ==============================================================================

SELECT 
    submitted_via,
    COUNT(*) AS complaint_count,
    AVG(days_to_forward) AS avg_days_to_forward,
    MAX(days_to_forward) AS max_delay_days
FROM dbo.Complaints_Cleaned
GROUP BY submitted_via
ORDER BY complaint_count DESC;



-- ==============================================================================
-- QUESTION 3: How do companies resolve customer complaints?
-- Business Reason: Determine how often customers get their money back vs. just receiving an explanation.
-- ==============================================================================

SELECT 
    company_response_to_consumer,
    COUNT(*) AS total_cases,
    ROUND(CAST(COUNT(*) AS FLOAT) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage_share
FROM dbo.Complaints_Cleaned
GROUP BY company_response_to_consumer
ORDER BY total_cases DESC;



-- ==============================================================================
-- QUESTION 4: Which states have the highest number of complaints?
-- Business Reason: Identify geographic hotspots that might need more regulatory oversight.
-- ==============================================================================

SELECT TOP 10
    state,
    COUNT(*) AS total_complaints,
    ROUND(CAST(COUNT(*) AS FLOAT) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS pct_of_top_10
FROM dbo.Complaints_Cleaned
WHERE state <> 'N/A'
GROUP BY state
ORDER BY total_complaints DESC;



-- ==============================================================================
-- QUESTION 5: What are the top 5 most common specific problems (issues) reported?
-- Business Reason: Pinpoint the exact recurring complaints so operations teams can fix root causes.
-- ==============================================================================

SELECT TOP 5
    issue,
    COUNT(*) AS total_occurrences
FROM dbo.Complaints_Cleaned
GROUP BY issue
ORDER BY total_occurrences DESC;