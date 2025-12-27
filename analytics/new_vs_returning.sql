DROP TABLE IF EXISTS new_vs_returning_customers;

CREATE TABLE new_vs_returning_customers AS
SELECT
    DATE_FORMAT(ct.invoice_date, '%Y-%m') AS year_month,

    COUNT(DISTINCT ct.CustomerID) AS total_customers,

    COUNT(DISTINCT CASE
        WHEN DATE_FORMAT(cfp.first_purchase_date, '%Y-%m')
             = DATE_FORMAT(ct.invoice_date, '%Y-%m')
        THEN ct.CustomerID
    END) AS new_customers,

    COUNT(DISTINCT CASE
        WHEN DATE_FORMAT(cfp.first_purchase_date, '%Y-%m')
             < DATE_FORMAT(ct.invoice_date, '%Y-%m')
        THEN ct.CustomerID
    END) AS returning_customers

FROM clean_transactions ct
JOIN customer_first_purchase cfp
    ON ct.CustomerID = cfp.CustomerID

GROUP BY year_month
ORDER BY year_month;

SELECT * FROM new_vs_returning_customers;
