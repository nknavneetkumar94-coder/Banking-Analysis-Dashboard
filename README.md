# Indian Banking Transaction Analysis – Customer Behaviour & Financial Insights

## 📌 Project Overview

This is an end-to-end Data Analytics project focused on analyzing Indian banking transactions, customer behaviour, account performance, merchant activities, and branch operations.

The project uses Python for data cleaning and preprocessing, PostgreSQL for database management, SQL for solving 30 business-related analytical questions, and Microsoft Power BI for developing an interactive four-page banking analytics dashboard.

The primary objective is to transform raw banking data into meaningful business insights that can help understand financial performance, customer behaviour, transaction patterns, and banking operations.

## 🎯 Project Objectives

- Analyze overall banking transaction performance.
- Understand customer demographics and financial behaviour.
- Evaluate transaction types, channels, and statuses.
- Analyze credit and debit transaction activities.
- Identify high-value customers.
- Evaluate merchant transaction performance.
- Analyze account balances and account types.
- Compare branch-wise transaction performance.
- Identify top-performing branches and merchants.
- Develop interactive dashboards for business reporting.

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Jupyter Notebook | Data cleaning workflow |
| PostgreSQL | Relational database management |
| SQL | Business analysis and querying |
| Power BI | Interactive dashboard development |
| DAX | Measures and analytical calculations |
| Power Query | Data transformation |

## 📂 Dataset Overview

The project contains five interconnected CSV datasets.

| Dataset | Description |
|---|---|
| branches.csv | Banking branch information, city, IFSC code, branch type and manager details |
| merchants.csv | Merchant information, category, city, MCC code and verification status |
| customers.csv | Customer demographics, age, income, location and customer segments |
| accounts.csv | Account information, account type, opening date, status and current balance |
| transactions.csv | Transaction details, timestamp, amount, account, customer, merchant, channel and status |

### Database Relationships

The project uses a relational database structure.

- branches → accounts
- customers → accounts
- accounts → transactions
- merchants → transactions

**Primary Keys:**
- branches: branch_id
- merchants: merchant_id
- customers: customer_id
- accounts: account_id
- transactions: transaction_id

**Foreign Key Relationships:**
- accounts.branch_id → branches.branch_id
- accounts.customer_id → customers.customer_id
- transactions.account_id → accounts.account_id
- transactions.merchant_id → merchants.merchant_id

## 🔄 Project Workflow

### 1. Data Cleaning & Preprocessing Using Python

Raw CSV datasets were imported into Jupyter Notebook using Pandas.

The following data cleaning and validation steps were performed:

**Data Exploration**
- Loaded all five CSV datasets.
- Checked dataset dimensions and column names.
- Inspected the first five records.
- Reviewed data types.
- Generated statistical summaries.
- Checked missing values and missing-value percentages.
- Identified duplicate records.

**Data Cleaning**
- Removed unwanted spaces from column values.
- Standardized text values and capitalization.
- Converted date columns into datetime format.
- Converted numerical columns into appropriate data types.
- Checked invalid and missing dates.
- Validated negative and zero financial values.
- Checked customer age and annual income.
- Validated transaction amounts.
- Checked account balance values.

**Data Integrity Validation**
- Validated primary keys.
- Identified missing primary keys.
- Checked duplicate primary key values.
- Validated foreign key relationships.
- Checked branch and customer references in accounts.
- Validated account references in transactions.
- Checked merchant references in transactions.
- Verified customer and account ownership consistency.

**Final Data Quality Report**

Generated a data quality report containing:
- Total rows.
- Total columns.
- Missing values.
- Duplicate records.
- Duplicate primary keys.
- Missing primary keys.

**Final Output**

Exported all five cleaned datasets into separate CSV files for PostgreSQL and Power BI.

### 2. Database Management Using PostgreSQL

After cleaning and validating the datasets, all five CSV files were uploaded into PostgreSQL.

**Database Name:** Banking_Transactions_Analysis

**Tables Created:**
1. branches
2. customers
3. accounts
4. merchants
5. transactions

The database was organized using primary keys and foreign key relationships to maintain relational data integrity.

### 3. SQL Business Analysis – 30 Questions & Solutions

Completed 30 business-related SQL questions using PostgreSQL on the cleaned banking datasets.

The questions were divided into four difficulty levels.

#### Beginner Level – 5 Questions

1. Retrieve all records from the transactions table.
2. Find all successful transactions.
3. Find transactions above a specified amount.
4. Count the total number of customers.
5. Display the unique transaction types.

#### Intermediate Level – 10 Questions

6. Calculate the total transaction amount by transaction type.
7. Find the number of transactions performed by each customer.
8. Calculate the average transaction amount for each transaction channel.
9. Identify customers having more than a specified number of transactions.
10. Find the total transaction amount by transaction status.
11. Join customers and accounts to display customer account information.
12. Find the top 10 merchants based on transaction volume.
13. Calculate the total account balance by branch.
14. Analyze monthly transaction counts.
15. Identify customers who have multiple accounts.

#### Advanced Level – 10 Questions

16. Rank customers based on their total transaction amount using RANK().
17. Find the top three customers in each branch using window functions.
18. Calculate running transaction totals using SUM() OVER().
19. Identify customers whose transaction amounts are above the overall average.
20. Find the month-over-month transaction growth.
21. Calculate each merchant's percentage contribution to total transaction value.
22. Identify customers with no transactions using LEFT JOIN.
23. Find the highest-value transaction for each customer using window functions.
24. Calculate the cumulative transaction amount by transaction date.
25. Segment customers based on their total transaction value using CASE WHEN.

#### Expert Level – 5 Questions

26. Identify customers with consecutive transaction activity using date functions and window functions.
27. Find customers whose transaction value increased compared with the previous month.
28. Calculate the percentage contribution of each branch to overall transaction value using CTEs.
29. Identify high-value customers based on transaction frequency and total transaction amount.
30. Create a comprehensive customer transaction ranking using multiple analytical metrics and window functions.

#### SQL Concepts Covered

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Aggregate functions
- CASE WHEN
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- RANK(), DENSE_RANK() and ROW_NUMBER()
- LAG() and running totals
- Date and time functions
- Business-oriented analytical queries

## 📊 4. Power BI Dashboard – Banking Analysis

Developed an interactive four-page Power BI dashboard using the cleaned banking datasets.

The dashboard provides insights into overall banking performance, transaction activities, merchant performance, customer segmentation, account balances, and branch-level operations.
<img width="2468" height="1417" alt="image" src="https://github.com/user-attachments/assets/c9bb2143-63a4-48f1-9bb2-35c779b51399" />




### Page 1 – Executive Overview

Provides a high-level overview of overall banking performance.

**Key Performance Indicators (KPIs)**

| KPI | Dashboard Value |
|---|---:|
| Total Transaction Value | 124.01M |
| Total Transactions | 5.50K |
| Average Transaction Value | 22.39K |
| Total Customers | 800 |
| Active Accounts | 996 |
| Active Merchants | 121 |
| Total Branches | 50 |

**Visualizations**
- Month-wise Total Transactions – Line Chart
- Credit vs Debit Transaction Count – Donut Chart
- Total Transactions and Accounts by City – Map
- Branch-wise Total Transaction Value – Bar Chart
- Total Balance by Account Type – Pie Chart

**Business Insights**
- Monitor overall transaction performance.
- Understand monthly transaction trends.
- Compare credit and debit activities.
- Identify cities with banking activities.
- Compare branch transaction values.
- Analyze account balance distribution.

<img width="2465" height="1409" alt="image" src="https://github.com/user-attachments/assets/78e66f30-79c9-429e-8124-bb17c929c037" />



### Page 2 – Transaction and Merchants Analysis

Focuses on transaction activities and merchant performance.

**Key Performance Indicators (KPIs)**

| KPI | Dashboard Value |
|---|---:|
| Total Transaction Value | 124.01M |
| Merchant Transaction Value | 89.91M |
| Active Merchants | 121 |
| Total Transactions | 6K |
| High-Value Transactions | 1K |
| Top Merchant Share | 23% |

**Visualizations**
- Merchant Transaction Value by Month – Column Chart
- Merchant Transaction Value by Merchant Category – Treemap
- Merchant Transaction Value by Merchant Name – Bar Chart
- Merchant Category-wise Transaction Summary – Table
- Total Merchant Count
- Average Merchant Transaction Value

**Business Insights**
- Identify top-performing merchants.
- Analyze merchant category contributions.
- Understand monthly merchant transaction trends.
- Compare transaction values across merchants.
- Evaluate average merchant transaction performance.

<img width="2450" height="1397" alt="image" src="https://github.com/user-attachments/assets/ae345225-ab15-4747-80a1-bd6bc7f41ae1" />



### Page 3 – Customer & Accounts Insights

Focuses on customer behaviour, account distribution, customer segmentation, and financial performance.

**Key Performance Indicators (KPIs)**

| KPI | Dashboard Value |
|---|---:|
| Total Customers | 800 |
| Total Accounts | 1K |
| Active Transacting Customers | 797 |
| High-Value Customers | 172 |

**Visualizations**
- Total Balance by Account Type – Column Chart
- Account-wise Customer Segment and Total Account – Stacked Bar Chart
- Year-wise Number of Accounts – Area Chart
- Customer-wise Account and Balance Analysis – Table

**Customer Segments**
- Mass
- Affluent
- Student
- HNI

**Business Insights**
- Understand customer segmentation.
- Compare account balances by account type.
- Analyze yearly account growth.
- Identify high-value customers.
- Evaluate customer account distribution and financial activity.

<img width="2451" height="1388" alt="image" src="https://github.com/user-attachments/assets/9f930f4c-dad2-4767-8c38-6f54aaa1e949" />


### Page 4 – Branch Performance

Focuses on branch-level performance, transaction contribution, and account distribution.

**Key Performance Indicators (KPIs)**

| KPI | Dashboard Value |
|---|---:|
| Total Branches | 50 |
| Total Transaction Value | 124.01M |
| Total Transactions | 6K |
| Average Volume per Branch | 2.48M |
| Top Performing Branch | Mumbai MG Road Branch |
| Active Accounts | 996 |

**Visualizations**
- Total Accounts by Branch Name and Account Type – Stacked Column Chart
- Total Transaction Value by Branch Name – Bar Chart
- Total Accounts, Transaction Value and Customers by Branch – Scatter Chart
- Monthly Branch Performance – Table

**Business Insights**
- Compare branch-wise transaction performance.
- Identify the highest-performing branches.
- Analyze account distribution by branch.
- Compare transaction value and customer activity.
- Monitor monthly branch performance.

### Interactive Dashboard Features

- Transaction Status slicer
- Transaction Type slicer
- Branch Name slicer
- Manager Name slicer
- Month slicer
- Interactive cross-filtering
- KPI cards
- Geographical map visualization
- Merchant and customer analysis
- Branch-level performance comparison
- Detailed analytical tables

## 📈 Key Project Highlights

- Cleaned and validated five banking datasets using Python.
- Performed data quality checks and relational integrity validation.
- Created a relational PostgreSQL database with five tables.
- Completed 30 SQL business analysis questions.
- Practiced beginner, intermediate, advanced, and expert SQL concepts.
- Developed a four-page interactive Power BI dashboard.
- Analyzed customer behaviour, merchant performance, account distribution, and branch operations.
- Applied an end-to-end data analytics workflow.

## 📁 Repository Structure

```text
Indian-Banking-Transaction-Analysis/
│
├── Python/
│   └── Banking_Transactions_Analysis.ipynb
│
├── Data/
│   ├── branches.csv
│   ├── merchants.csv
│   ├── customers.csv
│   ├── accounts.csv
│   └── transactions.csv
│
├── SQL/
│   └── Banking_Business_Questions_30.sql
│
├── PowerBI/
│   └── Banking_Analysis_Dashboard.pbix
│
├── Dashboard_Screenshots/
│   ├── Executive_Overview.png
│   ├── Transaction_Merchants_Analysis.png
│   ├── Customer_Accounts_Insights.png
│   └── Branch_Performance.png
│
└── README.md
```

## 💡 Business Value

This project demonstrates how banking data can be transformed into meaningful business insights through data cleaning, database management, SQL analysis, and interactive reporting.

It helps demonstrate analytical approaches to:

- Understanding customer financial behaviour.
- Monitoring transaction performance.
- Identifying high-value customers and merchants.
- Evaluating account distribution.
- Comparing branch performance.
- Supporting data-driven banking decisions.

## 🏁 Conclusion

The Indian Banking Transaction Analysis project provided practical experience in an end-to-end Data Analytics workflow.

By combining Python, PostgreSQL, SQL, and Power BI, this project demonstrates the ability to clean and validate raw datasets, manage relational databases, solve business-related analytical questions, and develop interactive dashboards.

It showcases practical skills in data analysis, SQL querying, data visualization, and business intelligence.

## 👨‍💻 Author

**Navneet Kumar**

B.Tech – Mechanical Engineering

**Career Focus:** Data Analyst

**Technical Skills:** Python | SQL | PostgreSQL | Excel | Power BI | Data Analytics

**GitHub:** [nknavneetkumar94-coder](https://github.com/nknavneetkumar94-coder)

**LinkedIn:** [Navneet Kumar](https://www.linkedin.com/in/navneet-kumar-a4ba01212/)

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

**Project Category:** Banking Analytics | Data Analytics | Business Intelligence

**Project Status:** Completed
