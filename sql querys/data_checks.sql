SELECT 'holidays' AS TableName, COUNT(*) AS TotalRows FROM dbo.holidays
UNION ALL
SELECT 'customers', COUNT(*) FROM dbo.customers
UNION ALL
SELECT 'products', COUNT(*) FROM dbo.products
UNION ALL
SELECT 'orders', COUNT(*) FROM dbo.orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM dbo.order_items;




-- ID, country, or age empty or null
SELECT
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN customer_id IS NULL OR LTRIM(RTRIM(CAST(customer_id AS VARCHAR(50)))) = '' THEN 1 ELSE 0 END) AS WithoutCustomerID,
    SUM(CASE WHEN country IS NULL OR LTRIM(RTRIM(country)) = '' THEN 1 ELSE 0 END) AS WithoutCountry,
    SUM(CASE WHEN age IS NULL OR LTRIM(RTRIM(age)) = '' THEN 1 ELSE 0 END) AS WithoutAge
FROM dbo.customers;

-- ID or date empty
SELECT
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS WithoutOrderID,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS WithoutCustomerID,
    SUM(CASE WHEN order_time IS NULL OR LTRIM(RTRIM(order_time)) = '' THEN 1 ELSE 0 END) AS WithoutDate
FROM dbo.orders;

SELECT
    COUNT(*) AS TotalOrderItems,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS WithoutOrderID,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS WithoutProductID
FROM dbo.order_items;




-- Dates without transformation
SELECT COUNT(*) AS InvalidOrderDates
FROM dbo.orders
WHERE TRY_CAST(order_time AS DATETIME2) IS NULL;

SELECT COUNT(*) AS InvalidHolidayDates
FROM dbo.holidays
WHERE TRY_CAST([date] AS DATE) IS NULL;

-- Non numeric values in quantities, prices, and ages
SELECT COUNT(*) AS NonNumericQuantities
FROM dbo.order_items
WHERE TRY_CAST(quantity AS INT) IS NULL;

SELECT COUNT(*) AS NonNumericLinePrices
FROM dbo.order_items
WHERE TRY_CAST(unit_price_usd AS DECIMAL(12,2)) IS NULL
   OR TRY_CAST(line_total_usd AS DECIMAL(12,2)) IS NULL;

SELECT COUNT(*) AS NonNumericAges
FROM dbo.customers
WHERE age IS NOT NULL
  AND LTRIM(RTRIM(age)) <> ''
  AND TRY_CAST(age AS INT) IS NULL;



-- Duplicates in customer, product and orders
SELECT customer_id, COUNT(*) AS Duplicates
FROM dbo.customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT product_id, COUNT(*) AS Duplicates
FROM dbo.products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*) AS Duplicates
FROM dbo.orders
GROUP BY order_id
HAVING COUNT(*) > 1;



-- Prices not valid
SELECT
    SUM(CASE WHEN TRY_CAST(quantity AS INT) <= 0 THEN 1 ELSE 0 END) AS ZeroOrNegativeQuantities,
    SUM(CASE WHEN TRY_CAST(unit_price_usd AS DECIMAL(12,2)) <= 0 THEN 1 ELSE 0 END) AS ZeroOrNegativeUnitPrice,
    SUM(CASE WHEN TRY_CAST(line_total_usd AS DECIMAL(12,2)) < 0 THEN 1 ELSE 0 END) AS NegativeLineTotal,
    MIN(TRY_CAST(quantity AS INT)) AS MinQuantity,
    MAX(TRY_CAST(quantity AS INT)) AS MaxQuantity,
    MIN(TRY_CAST(unit_price_usd AS DECIMAL(12,2))) AS MinPrice,
    MAX(TRY_CAST(unit_price_usd AS DECIMAL(12,2))) AS MaxPrice
FROM dbo.order_items;

-- ages out of the range
SELECT
    MIN(TRY_CAST(age AS INT)) AS MinAge,
    MAX(TRY_CAST(age AS INT)) AS MaxAge,
    SUM(CASE WHEN TRY_CAST(age AS INT) < 14 OR TRY_CAST(age AS INT) > 100 THEN 1 ELSE 0 END) AS OutOfRangeAges
FROM dbo.customers;

-- Discounts
SELECT
    SUM(CASE WHEN TRY_CAST(discount_pct AS DECIMAL(6,2)) < 0 OR TRY_CAST(discount_pct AS DECIMAL(6,2)) > 100 THEN 1 ELSE 0 END) AS OutOfRangeDiscounts,
    SUM(CASE WHEN TRY_CAST(total_usd AS DECIMAL(12,2)) < 0 THEN 1 ELSE 0 END) AS NegativeOrderTotal
FROM dbo.orders;




-- Order items without parent order or product
SELECT COUNT(*) AS OrderItemsWithoutOrder
FROM dbo.order_items i
WHERE NOT EXISTS (SELECT 1 FROM dbo.orders o WHERE o.order_id = i.order_id);

SELECT COUNT(*) AS OrderItemsWithoutProduct
FROM dbo.order_items i
WHERE NOT EXISTS (SELECT 1 FROM dbo.products p WHERE p.product_id = i.product_id);

-- Orders without valid customer
SELECT COUNT(*) AS OrdersWithoutCustomer
FROM dbo.orders o
WHERE NOT EXISTS (SELECT 1 FROM dbo.customers c WHERE c.customer_id = o.customer_id);

-- Countries in orders and in holidays
SELECT DISTINCT o.country
FROM dbo.orders o
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.holidays h WHERE h.country_code = o.country
);