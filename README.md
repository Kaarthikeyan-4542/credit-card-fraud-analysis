📊 Credit Card Fraud Analysis

SQL • Python • Power BI • PostgreSQL
Analyzed 284,807 transactions to detect fraud patterns and build a full end-to-end analytics solution.

🚀 Project Overview

This project explores fraud behavior in credit card transactions using:

PostgreSQL for data import, cleansing, and aggregation

Python (Pandas, Seaborn, Matplotlib) for EDA

Power BI for an interactive dashboard

The goal is to identify fraud patterns, understand risk segments, and present insights in a business-ready format.

🧰 Tools & Technologies

PostgreSQL – SQL queries, views, aggregations

Python – Pandas, Matplotlib, Seaborn

Power BI – Dashboard visualizations

GitHub – Project documentation & versioning

📂 Dataset

Kaggle Credit Card Fraud Detection Dataset

Total Rows: 284,807

Fraud Cases: 492

Fraud Rate: 0.17%

Columns: Time, V1–V28 (PCA components), Amount, Class (target)

🛠️ Project Workflow
1️⃣ Data Import & SQL Analysis (PostgreSQL)

Loaded CSV into PostgreSQL

Ran SQL queries to analyze:

Fraud percentage

Fraud vs amount ranges

Fraud vs time intervals

Created SQL views:

fraud_by_amount_range

fraud_by_timeblock

2️⃣ Python EDA

Connected PostgreSQL → Python using SQLAlchemy

Explored:

Fraud distribution

Amount patterns

Time block trends

Created bar charts, line graphs, and distribution visuals

Exported cleaned CSVs for Power BI

3️⃣ Power BI Dashboard

Built an interactive dashboard including:

KPI Cards: Total Txns, Total Frauds, Fraud %

Bar Chart: Fraud % by amount range

Line Chart: Fraud trend by time blocks

Pie Chart: Fraud vs Non-Fraud

Line Clustered Column Chart : Transaction Amount
Distribution by Fraud Status

📈 Key Insights

Fraud rate is extremely low (0.17%) → severe class imbalance

High-value transactions show higher fraud probability

Certain time windows have slightly increased fraud activity

Fraud transactions often involve larger, inconsistent amounts
