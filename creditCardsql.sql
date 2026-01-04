-- SQL Query to create and import data from csv files:

-- 0. Create a database 
CREATE DATABASE ccdb;

-- 1. Create cc_detail table

CREATE TABLE cc_detail (
    Client_Num INT,
    Card_Category VARCHAR(20),
    Annual_Fees INT,
    Activation_30_Days INT,
    Customer_Acq_Cost INT,
    Week_Start_Date DATE,
    Week_Num VARCHAR(20),
    Qtr VARCHAR(10),
    current_year INT,
    Credit_Limit DECIMAL(10,2),
    Total_Revolving_Bal INT,
    Total_Trans_Amt INT,
    Total_Trans_Ct INT,
    Avg_Utilization_Ratio DECIMAL(10,3),
    Use_Chip VARCHAR(10),
    Exp_Type VARCHAR(50),
    Interest_Earned DECIMAL(10,3),
    Delinquent_Acc VARCHAR(5)
);


-- 2. Create cc_detail table

CREATE TABLE cust_detail (
    Client_Num INT,
    Customer_Age INT,
    Gender VARCHAR(5),
    Dependent_Count INT,
    Education_Level VARCHAR(50),
    Marital_Status VARCHAR(20),
    State_cd VARCHAR(50),
    Zipcode VARCHAR(20),
    Car_Owner VARCHAR(5),
    House_Owner VARCHAR(5),
    Personal_Loan VARCHAR(5),
    Contact VARCHAR(50),
    Customer_Job VARCHAR(50),
    Income INT,
    Cust_Satisfaction_Score INT
);


-- Q1. State-wise customer distribution
SELECT State_cd,
       COUNT(Client_Num) AS total_customers
FROM cust_detail
GROUP BY State_cd
ORDER BY total_customers DESC;


-- Q2. Gender-wise customer count
SELECT Gender,
       COUNT(Client_Num) AS total_customers
FROM cust_detail
GROUP BY Gender;


-- Q3. Age-group-wise customer segmentation
SELECT 
  CASE 
    WHEN Customer_Age < 25 THEN 'Below 25'
    WHEN Customer_Age BETWEEN 25 AND 35 THEN '25-35'
    WHEN Customer_Age BETWEEN 36 AND 50 THEN '36-50'
    ELSE '50+'
  END AS age_group,
  COUNT(Client_Num) AS customer_count
FROM cust_detail
GROUP BY age_group
ORDER BY customer_count DESC;

-- Q4. Customer age-wise count
SELECT Customer_Age,
       COUNT(Client_Num) AS total_customers
FROM cust_detail
GROUP BY Customer_Age
ORDER BY Customer_Age;


-- Q5. Customer satisfaction score distribution
SELECT Cust_Satisfaction_Score,
       COUNT(Client_Num) AS total_customers
FROM cust_detail
GROUP BY Cust_Satisfaction_Score
ORDER BY Cust_Satisfaction_Score;

-- Q6. Card category wise total transaction amount
SELECT Card_Category,
       SUM(Total_Trans_Amt) AS total_transaction_amount
FROM cc_detail
GROUP BY Card_Category
ORDER BY total_transaction_amount DESC;


-- Q7. Credit limit vs total transaction amount by card category
SELECT Card_Category,
       AVG(Credit_Limit) AS avg_credit_limit,
       AVG(Total_Trans_Amt) AS avg_transaction_amount
FROM cc_detail
GROUP BY Card_Category;


-- Q8. Low utilization (risk) customers identification
SELECT Client_Num,
       Card_Category,
       Credit_Limit,
       Total_Trans_Amt,
       ROUND(Avg_Utilization_Ratio * 100, 2) AS utilization_percentage
FROM cc_detail
ORDER BY utilization_percentage ASC;


-- Q9. Card category-wise  interest earned analysis
SELECT Card_Category,
       SUM(Interest_Earned) AS total_interest_earned
FROM cc_detail
GROUP BY Card_Category
ORDER BY total_interest_earned DESC;

-- Q10. Delinquent vs Non-Delinquent Account Analysis
SELECT Delinquent_Acc,
       COUNT(Client_Num) AS total_accounts,
       SUM(Credit_Limit) AS total_credit_limit
FROM cc_detail
GROUP BY Delinquent_Acc;

---------------------------------------------------------------------------------------------------------
								    	---	END OF PROJECT
---------------------------------------------------------------------------------------------------------





