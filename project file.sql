-- CREATE DATABASE
SELECT * FROM customer_personality_analysis.`marketing_campaign_cleaned (1)`;
USE customer_personality_analysis;

-- SELECT CLAUSE
SELECT * FROM `marketing_campaign_cleaned (1)`;  

SELECT (SELECT COUNT(*) FROM `marketing_campaign_cleaned (1)`)AS TOTAL_ROWS,  # total rows and columns in table
(SELECT COUNT(*) FROM information_schema.columns
WHERE table_name='marketing_campaign_cleaned (1)'AND table_schema=database())AS TOTAL_COLUMNS; 

SELECT * FROM `marketing_campaign_cleaned (1)` WHERE ID IS NULL OR    ## Nulls checks in the table 
Year_Birth IS NULL OR
Education IS NULL OR
Marital_Status IS NULL OR
Income IS NULL OR 
Kidhome IS NULL OR
Teenhome IS NULL OR
Dt_Customer IS NULL OR
Recency IS NULL OR
MntWines IS NULL OR 
MntFruits IS NULL OR
MntMeatProducts IS NULL OR
MntFishProducts IS NULL OR 
MntSweetProducts IS NULL OR
MntGoldProds IS NULL OR
NumDealsPurchases IS NULL OR
NumWebPurchases IS  NULL OR
NumCatalogPurchases IS  NULL OR
NumStorePurchases IS NULL OR
NumWebVisitsMonth IS NULL OR
AcceptedCmp1 IS NULL OR
AcceptedCmp2 IS NULL OR
AcceptedCmp3 IS NULL OR
AcceptedCmp4 IS NULL OR
AcceptedCmp5 IS NULL OR
Complain IS NULL OR
Z_CostContact IS NULL OR
Z_Revenue IS NULL OR
Response IS NULL;

SELECT * FROM `marketing_campaign_cleaned (1)` LIMIT 10;

-- WHERE CLAUSE
SELECT ID, Income, Education    # Find customers with high income
FROM `marketing_campaign_cleaned (1)` 
WHERE Income > 50000;

SELECT ID, Income, Education, Response   # Find customers who responded to the campaign
FROM `marketing_campaign_cleaned (1)` 
WHERE Response = 1;

-- ORDER BY CLAUSE
SELECT ID, Income                # Sort customers by income (Highest first)
FROM `marketing_campaign_cleaned (1)`
ORDER BY Income DESC;

-- AGGREGATE FUNCTIONS
SELECT AVG(Income) AS average_income   # Average income
FROM `marketing_campaign_cleaned (1)`;

SELECT
SUM(MntWines + MntFruits + MntMeatProducts +     # Total customer spending
MntFishProducts + MntSweetProducts + MntGoldProds)
AS total_spending
FROM `marketing_campaign_cleaned (1)`;

-- GROUB BY CLAUSE
SELECT Marital_Status,    # Marital status-wise customer count
COUNT(*) AS total_customers
FROM `marketing_campaign_cleaned (1)`
GROUP BY Marital_Status;

SELECT Education,       # Education-wise total spending
SUM(MntWines + MntFruits + MntMeatProducts +
MntFishProducts + MntSweetProducts + MntGoldProds)
AS total_spending
FROM `marketing_campaign_cleaned (1)`
GROUP BY Education;

-- HAVING CLAUSE
SELECT Education,    # Education-wise average income greater than 50000.
AVG(Income) AS average_income
FROM `marketing_campaign_cleaned (1)`
GROUP BY Education
HAVING AVG(Income) > 50000;

-- JOINS
CREATE TABLE customers AS
SELECT
ID,Year_Birth,Education,Marital_Status,Income
FROM `marketing_campaign_cleaned (1)`;

CREATE TABLE customer_spending AS
SELECT
ID,MntWines,MntFruits,MntMeatProducts,MntFishProducts,MntSweetProducts,MntGoldProds
FROM `marketing_campaign_cleaned (1)`;

SELECT               # Inner join
c.ID,c.Education,c.Income,s.MntWines,s.MntMeatProducts
FROM customers c
INNER JOIN customer_spending s
ON c.ID = s.ID;

SELECT           # Right join
c.ID,c.Education,s.MntWines
FROM customers c
RIGHT JOIN customer_spending s
ON c.ID = s.ID;

SELECT
c.ID,c.Education,c.Income,s.MntWines,s.MntMeatProducts    # left join
FROM customers c
INNER JOIN customer_spending s
ON c.ID = s.ID;

-- SUBQUERIES
SELECT ID, Income, Education     # Customers whose income is greater than average income
FROM `marketing_campaign_cleaned (1)`
WHERE Income >
(
    SELECT AVG(Income)
    FROM `marketing_campaign_cleaned (1)`
);

SELECT ID,                     # Customers who spend more than average spending
(MntWines + MntFruits + MntMeatProducts +
 MntFishProducts + MntSweetProducts + MntGoldProds)
AS total_spending
FROM `marketing_campaign_cleaned (1)`
WHERE
(MntWines + MntFruits + MntMeatProducts +
 MntFishProducts + MntSweetProducts + MntGoldProds)
>
(
    SELECT AVG(MntWines + MntFruits + MntMeatProducts +
    MntFishProducts + MntSweetProducts + MntGoldProds)
    FROM `marketing_campaign_cleaned (1)`
);

 -- VIEW 
CREATE VIEW customer_overview AS
SELECT
ID,Education,Marital_Status,Income,Response
FROM `marketing_campaign_cleaned (1)`;

SELECT * FROM customer_overview;

-- INDEX
CREATE INDEX idx_customer_income
ON `marketing_campaign_cleaned (1)`(Income);

SHOW INDEX
FROM `marketing_campaign_cleaned (1)`;