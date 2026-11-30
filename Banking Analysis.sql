select * from branches;
-- TEXT: For IDs, names, cities and contact numbers.
-- INTEGER: For age, stock and reorder level.
-- DATE: For dates.
-- NUMERIC(12,2): For prices and monetary calculations.
-- NUMERIC(12,3): For quantities that may contain decimal values.


---1. Correct data types using SQL
--- branches table 
Select * From branches; No required change 

--accounts table
select * from accounts;
ALTER TABLE accounts
ALTER COLUMN current_balance_inr TYPE Numeric(15,2)
USING current_balance_inr::numeric(15,2);

---customers table 
SELECT * FROM customers
ALTER TABLE customers
ALTER COLUMN age TYPE INT
USING age::INT;

ALTER TABLE customers
ALTER COLUMN annual_income_inr TYPE Numeric(15,2)
USING annual_income_inr::Numeric(15,2);

--merchants table Not requied to change 
SELECT * FROM merchants;

-- transactions table 
SELECT * FROM transactions
ALTER TABLE transactions
ALTER COLUMN amount_inr TYPE Numeric(15,2)
USING amount_inr::Numeric(15,2);

ALTER TABLE transactions
ALTER COLUMN balance_after_inr TYPE Numeric(15,2)
USING balance_after_inr :: Numeric(15,2);


---Step 1. Understand the relationships
---First, understand these two concepts:
--- PRIMARY KEY (PK): Uniquely identifies every row in a table. It cannot contain duplicate or NULL values.
--- FOREIGN KEY (FK): Connects one table with another table using a related column.


---Step 2. Check duplicate and Nulls Values

--branches table

SELECT * FROM branches;
SELECT branch_id,COUNT(*)
FROM branches
GROUP BY branch_id
HAVING COUNT(*)>1;

SELECT *
FROM branches
WHERE branch_id IS NULL;

--Customers table 

SELECT customer_id,COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*)>1;

SELECT *
FROM customers
WHERE customer_id IS NULL;

--accounts table 


SELECT account_id,
COUNT(*)
FROM accounts
GROUP BY account_id 
HAVING COUNT(*)>1;

SELECT *
FROM accounts
WHERE account_id IS NULL;

--merchants table 

SELECT merchant_id,COUNT(*)
FROM merchants
GROUP BY merchant_id
HAVING COUNT(*)>1;

SELECT *
FROM merchants
WHERE merchant_id IS NULL;

--transactions Table 
SELECT transaction_id,COUNT(*)
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*)>1;

SELECT *
FROM transactions
WHERE transaction_id IS NULL;

----Step 3. Create PRIMARY KEYS
ALTER TABLE branches
ADD PRIMARY KEY (branch_id);

ALTER TABLE accounts
ADD PRIMARY KEY (account_id);

ALTER TABLE customers
ADD PRIMARY KEY (customer_id);

ALTER TABLE merchants
ADD PRIMARY KEY (merchant_id);

ALTER TABLE transactions
ADD PRIMARY KEY (transaction_id);
SElect * from transactions;


-- For inventory , use a composite primary key; Because one product might be stored in multiple warehouses.
-- Here, Product_ID alone cannot uniquely identify each row. The combination of Product_ID and Warehouse can.

select * from accounts

---Step 4. Create FOREIGN KEYS

--1. accounts → branches
ALTER TABLE accounts
ADD CONSTRAINT fk_accounts_branches
FOREIGN KEY (branch_id)
REFERENCES branches(branch_id);

--2.transactins → accounts
ALTER TABLE transactions
ADD CONSTRAINT fk_transactions_accounts
FOREIGN KEY (account_id)
REFERENCES accounts(account_id);

--3.transactions → customers
ALTER TABLE transactions
ADD CONSTRAINT fk_transactions_customers
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);

--4.transactions → merchants

ALTER TABLE transactions
ADD CONSTRAINT fk_transactions_merchants
FOREIGN KEY (merchant_id)
REFERENCES merchants(merchant_id);



SELECT
    tc.table_name,
    tc.constraint_name,
    tc.constraint_type
FROM information_schema.table_constraints tc
WHERE tc.table_schema = 'public'
AND tc.constraint_type IN ('PRIMARY KEY', 'FOREIGN KEY')
ORDER BY tc.table_name; 





--Question 1. What are the details of all customers registered with the bank?
---Business objective: Understand the bank's customer database and customer profiles.

SELECT * FROM customers;

---Question 2. Find customers whose KYC status is Verified

SELECT * FROM customers
WHERE kyc_status='Verified';

--Additional business analysis
--Count verified customers:
SELECT 
    COUNT(*) AS Verified_customer
	FROM customers
	WHERE kyc_status='Verified';

--Find customers whose KYC is not verified:
SELECT
    customer_id,
    full_name,
    kyc_status
FROM customers
WHERE kyc_status != 'Verified';	

---Question 3. Display the top 10 highest-value successful transactions.

SELECT *
FROM transactions
WHERE status ='Success'
ORDER BY amount_inr desc limit 10;

---Question 4. How many total customers are registered in the bank?
SELECT
    COUNT(*) AS total_customers
FROM customers;

--Question 5. What different transaction channels are used by customers?

SELECT DISTINCT channel
FROM transactions 
ORDER BY channel;

--Question 6. Calculate the total transaction amount for each transaction channel.(only i have check Success transaction)
--Find out which banking channel processes the highest transaction value.

SELECT channel,
SUM(amount_inr) AS total_transaction_amount
FROM transactions
WHERE status='Success'
GROUP BY channel
ORDER BY total_transaction_amount DESC;

---Question 7. Find the total number of transactions by transaction status.
SELECT status,
SUM(amount_inr) AS total_transaction_amount
FROM transactions
GROUP BY status
ORDER BY total_transaction_amount DESC;

--Question 8. Calculate the average transaction amount for each transaction type (Debit and Credit).
SELECT * FROM transactions;

SELECT transaction_type,
ROUND(Avg(amount_inr),2) AS avg_transaction_amount
FROM transactions
GROUP BY transaction_type
ORDER BY avg_transaction_amount DESC;

--Question 9. Identify the top 10 customers based on total transaction value.

SELECT c.customer_id,
       c.full_name,
	   c.city,
COUNT(t.transaction_id) AS total_transaction,
ROUND(SUM(amount_inr),2) AS total_transaction_value
FROM transactions AS t
INNER JOIN customers AS c
ON c.customer_id=t.customer_id
GROUP BY c.customer_id,c.full_name,c.city
ORDER BY total_transaction_value DESC LIMIT 10;

--Question 10. Find the total number of accounts for each account type./calculate the total balance by account type.
SELECT * FROM accounts;
SELECT account_type,
COUNT(account_id) AS total_accounts,
SUM(current_balance_inr) AS total_balance
FROM accounts
GROUP BY account_type 
ORDER BY total_accounts,total_balance;

--Question 11. Which branches have more than 20 accounts?

SELECT b.branch_id,
       b.branch_name,
	   b.city,
COUNT(a.account_id) AS total_accounts
FROM accounts AS a
INNER JOIN branches AS b
ON b.branch_id=a.branch_id
GROUP BY b.branch_id,b.branch_name, b.city
HAVING COUNT(a.account_id)>20
ORDER BY total_accounts DESC;	         	   		      
	  	   
--Question 12. Calculate the total successful transaction amount for each month.

SELECT * FROM transactions;

SELECT
DATE_TRUNC('month',transaction_timestamp)::DATE AS transaction_month,
COUNT(*) AS  total_transactions,
ROUND(SUM(amount_inr),2) As total_transaction_amount
FROM transactions
WHERE status='Success'
GROUP BY DATE_TRUNC('month',transaction_timestamp)
ORDER BY transaction_month DESC;

---Question 13. Find customers who have more than 5 transactions.
SELECT c.customer_id,
       c.full_name,
	   c.city,
COUNT(t.transaction_id) AS total_transaction_id
FROM transactions AS t 
INNER JOIN customers AS c
ON c.customer_id=t.customer_id
GROUP BY c.customer_id,
       c.full_name,c.city
HAVING COUNT(t.transaction_id) >5

ORDER BY total_transaction_id DESC;

--Question 14. Calculate the total debit and credit amount separately for each customer.


SELECT c.customer_id,
       c.full_name,
	   c.city,
SUM(
    CASE
	    WHEN t.transaction_type='Debit'
		THEN t.amount_inr
		ELSE 0

	END
   )As total_debit_amount,
SUM(
    CASE 
	    WHEN t.transaction_type='Credit'
		THEN t.amount_inr
		ELSE 0

	END
	) As total_credit_amount
	
FROM customers AS c

INNER JOIN transactions As t

ON c.customer_id=t.customer_id

WHERE t.Status='Success'

GROUP BY c.customer_id,c.full_name,c.city

ORDER BY total_debit_amount DESC;       
	   

---Question 15. Identify merchants with the highest transaction volume.
SELECT
    m.merchant_id,
    m.merchant_name,
    m.merchant_category,
    m.city,

    COUNT(t.transaction_id) AS total_transactions,

    ROUND(
        SUM(t.amount_inr),
        2
    ) AS total_transaction_value

FROM merchants m

INNER JOIN transactions t
    ON m.merchant_id = t.merchant_id

WHERE t.status = 'Success'

GROUP BY
    m.merchant_id,
    m.merchant_name,
    m.merchant_category,
    m.city

ORDER BY total_transactions DESC

LIMIT 10;

--Question 16. Find the top 5 customers with the highest transaction amount in each city.
WITH customer_sales AS 
(
SELECT c.customer_id,
       c.full_name,
	   c.city,
	   SUM(t.amount_inr) AS total_transaction_value
	   FROM transactions AS t
	   INNER JOIN customers AS c
	   ON c.customer_id=t.customer_id
	   GROUP BY c.customer_id,
       c.full_name,
	   c.city
),

customer_ranking AS (

       SELECT customer_id,
	          full_name,
			  city,
			  DENSE_RANK() OVER( PARTITION BY city ORDER BY total_transaction_value) AS customer_rank
			  FROM customer_sales
)
SELECT * 
FROM customer_ranking
WHERE customer_rank<=5
ORDER BY city, customer_rank;
			  
---Question 17. Identify customers whose total transaction amount is greater than the average customer transaction amount.
WITH customer_totals AS
(
SELECT customer_id,
       SUM(amount_inr) As total_transaction_amount
	   FROM transactions 
	   WHERE status='Success'
	   GROUP BY customer_id
),

avg_customer AS (

              SELECT 
	             AVG(total_transaction_amount) AS average_amount
			  FROM customer_totals
			
)

SELECT 
     c.customer_id,
	 c.full_name,
	 ct.total_transaction_amount
FROM customer_totals As ct
INNER JOIN customers As c
ON ct.customer_id=c.customer_id
CROSS JOIN avg_customer a 
WHERE ct.total_transaction_amount>a.average_amount

ORDER BY ct.total_transaction_amount DESC;


---Question 18. Find customers who have never performed a successful transaction.

SELECT 
     c.customer_id,
	 c.full_name,
	 c.city,
	 c.state
FROM customers AS c 

WHERE NOT EXISTS(
    SELECT 1
	FROM transactions As t
	WHERE t.customer_id=c.customer_id
	AND t.status='Success'
);

--Question 19. Calculate month-over-month growth in successful transaction value.

WITH monthly_sales As (

SELECT 
    DATE_TRUNC('month',transaction_timestamp)::DATE AS transaction_month,
	SUM(amount_inr) AS total_amount
    FROM transactions
	WHERE status='Success'
	GROUP BY  DATE_TRUNC('month',transaction_timestamp)
	),
monthly_growth AS(
SELECT transaction_month,
       total_amount,
	   LAG(total_amount) OVER(ORDER BY transaction_month)as previous_month_amount
	   FROM monthly_sales
)
SELECT 
     transaction_month,
	 ROUND(total_amount,2) As current_month_amount,
	 ROUND(previous_month_amount,2) AS previous_month_amount,
	 ROUND((total_amount-previous_month_amount)*100/NULLIF(previous_month_amount,0),2) AS growth_percentage
	 FROM monthly_growth
	 ORDER BY transaction_month;
	 
--Question 20. Find the highest transaction amount for each transaction channel

SELECT 
     channel,
	 MAX(amount_inr) AS highest_transaction_amount
	 FROM transactions
	 WHERE status='Success'
	 GROUP BY channel
	 ORDER BY highest_transaction_amount DESC;


--Question 21. Identify accounts with no transactions during the last 90 days of the dataset.

WITH dataset_period As (
SELECT 
     MAX(transaction_timestamp) AS latest_date
	 FROM transactions 
)

SELECT 
     a.account_id,
	 a.customer_id,
	 a.account_type,
	 a.account_status
FROM accounts AS a 
CROSS JOIN dataset_period As d
LEFT JOIN transactions As t 
ON a.account_id=t.account_id
AND t.transaction_timestamp > d.latest_date - Interval '90 days'
WHERE t.transaction_id IS NULL 
ORDER BY  a.account_id;

--Question 22. Find customers who performed both debit and credit transactions.

SELECT c.customer_id,
       c.full_name,
	   COUNT(*) As total_transactions,

	   COUNT(DISTINCT t.transaction_type) As transaction_type
FROM customers AS c 
INNER JOIN transactions AS t
ON c.customer_id=t.customer_id
WHERE t.status='Success'
GROUP BY 
     c.customer_id,
	 c.full_name
HAVING 
     COUNT(DISTINCT t.transaction_type) = 2
ORDER BY total_transactions DESC;
	   
--Question 23. Calculate the percentage of successful, failed and pending transactions.

SELECT  
     
	 COUNT(*) AS total_transactions,
	 
	 COUNT(*) FILTER (
     WHERE status ='Success'
	 ) AS successful_transactions,

	 COUNT (*) FILTER (
     WHERE status = 'Failed'
	 ) As failed_transactions,

	 COUNT (*) FILTER (
     WHERE status ='Pending'
	 ) As pending_transactions,

	 ROUND(
          COUNT(*) FILTER(
          WHERE status ='Success'
		  )*100/NULLIF(COUNT(*),0),2) AS success_percentage,
	 ROUND(
           COUNT(*) FILTER(
		   WHERE status = 'Failed'
		   ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS failure_percentage,
	 ROUND(
          COUNT(*) FILTER(
		  WHERE status='Pending'
		  )*100/NULLIF(COUNT(*),0),2) AS pending_percentage

     FROM transactions;
	 
--Question 24. Identify customers whose transaction amount is higher than their own average transaction amount.	 
WITH customer_transaction_avg As(

SELECT transaction_id,
       customer_id,
	   transaction_type,
	   amount_inr,
	   transaction_timestamp,

	   AVG(amount_inr) over(PARTITION BY customer_id ) AS customer_avg_amount
FROM transactions 
WHERE status ='Success'

)

SELECT 
     transaction_id,
       customer_id,
	   transaction_type,
	   amount_inr,
	   ROUND(Customer_avg_amount,2) AS avg_amount
FROM customer_transaction_avg
WHERE amount_inr>customer_avg_amount
ORDER BY customer_id, amount_inr DESC;

--Question 25. Find the top 3 merchants by successful transaction value in each merchant category.
WITH merchant_sales As (

SELECT 
     m.merchant_id,
	 m.merchant_name,
	 m.merchant_category,
	 COUNT(t.transaction_id) AS total_transaction,
	 SUM(t.amount_inr) As total_transaction_value
FROM merchants AS m 
INNER JOIN transactions As t 
on m.merchant_id=t.merchant_id
WHERE status='Success'

GROUP BY 
       m.merchant_id,
	   m.merchant_name,
	   m.merchant_category
),
merchant_ranking AS (

       SELECT *,
	   DENSE_RANK() OVER(PARTITION BY merchant_category ORDER BY total_transaction_value DESC) AS merchant_rank
	   FROM merchant_sales
)

SELECT * FROM merchant_ranking 
WHERE merchant_rank<=3
ORDER BY merchant_rank,merchant_category;

--Question 26. Identify potentially suspicious customers who perform more than 5 transactions within a 10-minute period.

WITH transaction_frequency AS (

  SELECT 
       transaction_id,
	   customer_id,
	   transaction_timestamp,
	   amount_inr,
	   channel,
	   COUNT(*) OVER(PARTITION BY customer_id ORDER BY transaction_timestamp RANGE BETWEEN INTERVAL '10 minutes' PRECEDING AND CURRENT ROW)
       AS transactions_in_10_minutes
 FROM transactions
 WHERE status='Success'
)

SELECT 
     transaction_id,
	   customer_id,
	   transaction_timestamp,
	   amount_inr,
	   channel,
	   transactions_in_10_minutes
FROM transaction_frequency 
WHERE transactions_in_10_minutes >5
ORDER BY customer_id,transaction_timestamp;

--Question 27. Find customers whose debit transactions exceed their credit transactions over the analysis period.
WITH customer_financial_summary AS (

SELECT customer_id,
SUM(
    CASE
       WHEN transaction_type = 'Debit'
       THEN amount_inr
       ELSE 0
        END
        ) AS total_debit,

SUM(
    CASE
       WHEN transaction_type = 'Credit'
       THEN amount_inr
       ELSE 0
       END
        ) AS total_credit

FROM transactions
WHERE status = 'Success'
GROUP BY customer_id
)

SELECT
    c.customer_id,
    c.full_name,

ROUND(s.total_debit, 2) AS total_debit,
ROUND(s.total_credit, 2) AS total_credit,
ROUND(s.total_debit - s.total_credit,2) AS debit_credit_difference
FROM customer_financial_summary s
INNER JOIN customers c
ON s.customer_id = c.customer_id
WHERE s.total_debit > s.total_credit
ORDER BY debit_credit_difference DESC;


--Question 28. Identify unusually high-value transactions compared with each customer's average transaction amount.

WITH customer_statistics AS (

    SELECT
        customer_id,

        AVG(amount_inr) AS average_amount,

        STDDEV_POP(amount_inr) AS standard_deviation

    FROM transactions

    WHERE status = 'Success'

    GROUP BY customer_id
)

SELECT
    t.transaction_id,
    t.customer_id,
    t.transaction_timestamp,
    t.amount_inr,

    ROUND(s.average_amount, 2) AS average_amount,

    ROUND(s.standard_deviation, 2) AS standard_deviation

FROM transactions t

INNER JOIN customer_statistics s

ON t.customer_id = s.customer_id

WHERE t.status = 'Success'

AND t.amount_inr >
    s.average_amount + (3 * s.standard_deviation)

ORDER BY t.amount_inr DESC;


--Question 29. Segment customers into High, Medium and Low transaction-value groups based on their total successful transaction value.

WITH customer_totals AS (

    SELECT
        customer_id,

        SUM(amount_inr) AS total_transaction_value

    FROM transactions

    WHERE status = 'Success'

    GROUP BY customer_id
),

customer_segments AS (

    SELECT
        customer_id,
        total_transaction_value,

        NTILE(3) OVER (

            ORDER BY total_transaction_value DESC

        ) AS segment_number

    FROM customer_totals
)

SELECT
    c.customer_id,
    c.full_name,

    ROUND(
        cs.total_transaction_value,
        2
    ) AS total_transaction_value,

    CASE

        WHEN cs.segment_number = 1
            THEN 'High Value'

        WHEN cs.segment_number = 2
            THEN 'Medium Value'

        WHEN cs.segment_number = 3
            THEN 'Low Value'

    END AS customer_category

FROM customer_segments cs

INNER JOIN customers c

    ON cs.customer_id = c.customer_id

ORDER BY cs.total_transaction_value DESC;



---Question 30. Identify customers with declining monthly transaction activity over three consecutive months.
WITH dataset_period AS (

    SELECT
        DATE_TRUNC(
            'month',
            MIN(transaction_timestamp)
        )::DATE AS first_month,

        DATE_TRUNC(
            'month',
            MAX(transaction_timestamp)
        )::DATE AS last_month

    FROM transactions
),

calendar_months AS (

    SELECT
        GENERATE_SERIES(
            first_month,
            last_month,
            INTERVAL '1 month'
        )::DATE AS transaction_month

    FROM dataset_period
),

customer_monthly_activity AS (

    SELECT
        c.customer_id,
        c.full_name,
        cm.transaction_month,

        COUNT(t.transaction_id) AS transaction_count

    FROM customers c

    CROSS JOIN calendar_months cm

    LEFT JOIN transactions t

        ON c.customer_id = t.customer_id

       AND t.status = 'Success'

       AND DATE_TRUNC(
           'month',
           t.transaction_timestamp
       ) = cm.transaction_month

    GROUP BY
        c.customer_id,
        c.full_name,
        cm.transaction_month
),

monthly_trends AS (

    SELECT
        customer_id,
        full_name,
        transaction_month,
        transaction_count,

        LAG(transaction_count, 1) OVER (

            PARTITION BY customer_id

            ORDER BY transaction_month

        ) AS previous_month_count,

        LAG(transaction_count, 2) OVER (

            PARTITION BY customer_id

            ORDER BY transaction_month

        ) AS two_months_ago_count

    FROM customer_monthly_activity
)

SELECT
    customer_id,
    full_name,
    transaction_month,

    two_months_ago_count,
    previous_month_count,
    transaction_count

FROM monthly_trends

WHERE two_months_ago_count IS NOT NULL

  AND previous_month_count IS NOT NULL

  AND two_months_ago_count >
      previous_month_count

  AND previous_month_count >
      transaction_count

ORDER BY customer_id, transaction_month;

