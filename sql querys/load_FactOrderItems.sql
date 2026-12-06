INSERT INTO dbo.FactOrderItems (
    OrderID, DateKey, ProductKey, CustomerKey, CountryCode,
    PaymentMethod, Device, ChannelSource, Quantity, UnitPriceUSD,
    DiscountPct, LineTotalUSD, OrderTotalUSD
)
SELECT
    TRY_CAST(oi.order_id AS INT), -- OrderID
    dd.DateKey, -- DateKey
    dp.ProductKey, -- ProductKey
    dc.CustomerKey, -- CustomerKey
    UPPER(LTRIM(RTRIM(o.country))), -- CountryCode
    LTRIM(RTRIM(o.payment_method)), --  PaymentMethod
    LTRIM(RTRIM(o.device)), -- Device
    LTRIM(RTRIM(o.[source])), -- ChannelSource
    TRY_CAST(oi.quantity AS INT), -- Quantity
    TRY_CAST(oi.unit_price_usd AS DECIMAL(12,2)), -- UnitPriceUSD
    TRY_CAST(o.discount_pct AS DECIMAL(6,2)), -- DiscountPct
    TRY_CAST(oi.line_total_usd AS DECIMAL(12,2)), -- LineTotalUSD
    TRY_CAST(o.total_usd AS DECIMAL(12,2)) -- OrderTotalUSD
FROM BI_Staging.dbo.order_items oi
INNER JOIN BI_Staging.dbo.orders o
    ON TRY_CAST(o.order_id AS INT) = TRY_CAST(oi.order_id AS INT)
INNER JOIN dbo.DimDate dd
    ON dd.FullDate = TRY_CAST(o.order_time AS DATE)
INNER JOIN dbo.DimProduct dp
    ON dp.ProductID = TRY_CAST(oi.product_id AS INT)
INNER JOIN dbo.DimCustomer dc
    ON dc.CustomerID = TRY_CAST(o.customer_id AS INT)
WHERE TRY_CAST(oi.quantity AS INT) > 0
  AND TRY_CAST(oi.line_total_usd AS DECIMAL(12,2)) IS NOT NULL;