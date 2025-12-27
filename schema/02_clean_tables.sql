DROP TABLE IF EXISTS clean_transactions;

CREATE TABLE clean_transactions AS
SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    UnitPrice,
    CustomerID,
    Country,

    -- Parse full timestamp
    STR_TO_DATE(InvoiceDate, '%m/%d/%Y %H:%i') AS invoice_datetime,

    -- Extract pure date for analytics
    DATE(STR_TO_DATE(InvoiceDate, '%m/%d/%Y %H:%i')) AS invoice_date

FROM raw_sales_transactions
WHERE
    CustomerID IS NOT NULL
    AND CustomerID <> ''
    AND Quantity > 0;
