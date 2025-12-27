DROP TABLE IF EXISTS customer_first_purchase;
USE customer_retention;
CREATE TABLE customer_first_purchase AS
SELECT 
    CustomerID,
    MIN(invoice_date) AS first_purchase_date
FROM clean_transactions
GROUP BY CustomerID;
SELECT
    COUNT(*) AS customers,
    MIN(first_purchase_date) AS earliest_customer,
    MAX(first_purchase_date) AS latest_customer
FROM customer_first_purchase;
