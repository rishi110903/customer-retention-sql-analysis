DROP TABLE IF EXISTS raw_sales_transactions;

CREATE TABLE raw_sales_transactions (
    InvoiceNo     VARCHAR(20),
    StockCode     VARCHAR(20),
    Description   TEXT,
    Quantity      INT,
    InvoiceDate   VARCHAR(50),
    UnitPrice     DECIMAL(10,2),
    CustomerID    VARCHAR(50),
    Country       VARCHAR(100)
);
