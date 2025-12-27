DROP TABLE IF EXISTS monthly_metrics;

CREATE TABLE monthly_metrics AS
SELECT
    DATE_FORMAT(invoice_date, '%Y-%m') AS year_month,
    COUNT(DISTINCT CustomerID) AS active_customers,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    ROUND(SUM(Quantity * UnitPrice), 2) AS revenue
FROM clean_transactions
GROUP BY year_month
ORDER BY year_month;

SELECT * from montly_metrics;