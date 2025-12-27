DROP TABLE IF EXISTS customer_cohorts;

CREATE TABLE customer_cohorts AS
SELECT
    ct.CustomerID,

    DATE_FORMAT(ct.invoice_date, '%Y-%m') AS purchase_month,

    DATE_FORMAT(cfp.first_purchase_date, '%Y-%m') AS cohort_month,

    TIMESTAMPDIFF(
        MONTH,
        cfp.first_purchase_date,
        ct.invoice_date
    ) AS cohort_index

FROM clean_transactions ct
JOIN customer_first_purchase cfp
    ON ct.CustomerID = cfp.CustomerID;

SELECT *
FROM customer_cohorts
LIMIT 10;
