CREATE TABLE transactions(
Time FLOAT,
v1 FLOAT,v2 FLOAT,v3 FLOAT,v4 FLOAT,v5 FLOAT,v6 FLOAT,v7 FLOAT,v8 FLOAT,v9 FLOAT,v10 FLOAT,v11 FLOAT,v12 FLOAT,v13 FLOAT,v14 FLOAT,v15 FLOAT,v16 FLOAT,
v17 FLOAT,v18 FLOAT,v19 FLOAT,v20 FLOAT,v21 FLOAT,v22 FLOAT,v23 FLOAT,v24 FLOAT,v25 FLOAT,v26 FLOAT,v27 FLOAT,v28 FLOAT,
Amount FLOAT,
Class INT
);


COPY transactions(
Time,
v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12,v13,v14,v15,v16,
v17,v18,v19,v20,v21,v22,v23,v24,v25,v26,v27,v28,
Amount,
Class 
)
FROM 'D:/Credit Card Analysis/creditcard.csv'
DELIMITER ','
CSV HEADER;


SELECT 
COUNT(*) AS total_transactions,
SUM(Class) AS total_fraud_transactions,
ROUND(SUM(Class)::NUMERIC / COUNT(*) * 100, 4) AS fraud_percentage
FROM transactions;


--- virtual table creation and identifying fraud amount range---

CREATE VIEW fraud_by_amount_range AS
SELECT 
    CASE 
	     WHEN amount < 10 THEN '0-10'
		 WHEN amount BETWEEN 10 AND 100 THEN '10-100'
		 WHEN amount BETWEEN 100 AND 500 THEN '100-500'
		 WHEN amount BETWEEN 500 AND 1000 THEN '500-1000'
		 ELSE '1000+'
    END AS amount_range,
	COUNT(*) AS total_transactions,
	SUM(Class) AS total_fraud_transactions.
	ROUND(SUM(Class)::NUMERIC / COUNT(*) * 100, 4) AS fraud_percentage
	FROM transactions
	GROUP BY amount_range
	ORDER BY amount_range;

SELECT * FROM fraud_by_amount_range;

--- identifying frauds in six hours time interval---

CREATE VIEW fraud_time_block AS
SELECT 
      FLOOR(Time / (3600*6)) AS six_hours_block,
      COUNT(*) AS total_transactions,
      SUM(Class) AS total_fraud_transactions,
      ROUND(SUM(Class)::NUMERIC / COUNT(*) * 100, 4) AS fraud_percentage
FROM transactions
GROUP BY six_hours_block
ORDER BY six_hours_block;

SELECT * FROM fraud_time_block;

