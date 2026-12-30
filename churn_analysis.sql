-- Telco Customer Churn Analysis (MySQL)
-- Table: churn_data

USE churn_analysis;

-- 1. Total customers, churned customers and churn rate %

SELECT COUNT(DISTINCT customerID) AS total_customer,
SUM( CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churn_customer,
round(sum(case when Churn = 'Yes' then 1 else 0 end)*100/count(*),2) as churn_ratio
FROM churn_data;

-- 2. Customer count by contract type

SELECT Contract, COUNT(*) as count FROM churn_data 
GROUP BY Contract
ORDER BY count DESC;

-- 3. Average monthly charges and tenure: churned vs retained

SELECT Churn, round(AVG(MonthlyCharges),2) as avg_mc, round(AVG(tenure),2) as avg_tenure
FROM churn_data
GROUP BY Churn;

-- 4. Monthly revenue lost to churn and its % of total
SELECT 
    ROUND(SUM(MonthlyCharges), 2) AS total_mr,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) AS lost_mr,
    ROUND(
        (SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END) * 100.0) / SUM(MonthlyCharges), 
    2) AS lost_mr_percentage
FROM churn_data;

-- 5. Churn rate by contract, highest to lowest

SELECT Contract,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS Churn_rate
FROM churn_data
GROUP BY Contract
ORDER BY Churn_rate DESC;

-- 6. Payment methods with churn rate above the overall rate (subquery)

SELECT PaymentMethod, ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS churn_rate FROM churn_data
GROUP BY PaymentMethod
HAVING ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) > 
	(SELECT ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) FROM churn_data);
    

-- 7. Churn rate by tenure group (CASE + CTE)

with tg AS
( SELECT
	Churn,
	CASE WHEN tenure BETWEEN 0 AND 12 THEN '0-12'
    WHEN tenure BETWEEN 13 AND 24 THEN '13-24'
    WHEN tenure BETWEEN 25 AND 48 THEN '25-48'
    WHEN tenure BETWEEN 49 AND 72 THEN '49-72'
    ELSE 'OTHER'
    END AS tenure_group 
from churn_data)

select tenure_group, ROUND(SUM(CASE WHEN Churn ='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS rate
FROM tg
GROUP BY tenure_group
ORDER BY tenure_group;

-- 8. Churn rate by internet service and contract, groups of 100+ (HAVING)

SELECT InternetService, Contract,
COUNT(*) AS total_c,
ROUND(SUM(CASE WHEN Churn ='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS c_rate
FROM churn_data
GROUP BY InternetService, Contract
HAVING COUNT(*) >= 100
ORDER BY c_rate DESC;

-- 9. Churn rate by tech support and online security

SELECT TechSupport, OnlineSecurity,
COUNT(*) AS total_c,
ROUND(SUM(CASE WHEN Churn ='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),2) AS c_rate
FROM churn_data
GROUP BY TechSupport, OnlineSecurity
ORDER BY c_rate DESC;

-- 10. Top 3 churned customers by monthly charges in each contract (window function)
WITH ranked AS (
	SELECT customerID, Contract, MonthlyCharges,
		ROW_NUMBER() OVER(PARTITION BY Contract ORDER BY MonthlyCharges DESC) as rn
	FROM churn_data
    WHERE Churn = 'Yes'
)

SELECT * FROM ranked where rn <= 3;

-- 11. Each payment method's share of lost revenue (window function)

SELECT PaymentMethod,
	ROUND(SUM(MonthlyCharges)*100.0/sum(sum(MonthlyCharges)) over(), 2) AS lost_share
FROM churn_data
WHERE Churn = 'Yes'
GROUP BY PaymentMethod;

-- 12. High-risk active customers (CTE)
with high_risk_customers as(
	select * from churn_data 
	where contract = 'Month-to-month'
    AND PaymentMethod = 'Electronic check'
    AND tenure <= 12 
    and Churn = 'No')

select * from high_risk_customers;
