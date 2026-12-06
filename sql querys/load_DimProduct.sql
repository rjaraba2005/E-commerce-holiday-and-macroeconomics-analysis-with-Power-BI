INSERT INTO dbo.DimProduct (ProductID, Category, ProductName, PriceUSD, CostUSD, MarginUSD)
SELECT DISTINCT
    TRY_CAST(product_id AS INT), -- ProductID
    LTRIM(RTRIM(category)),  -- Category
    LTRIM(RTRIM([name])),  -- ProductName
    TRY_CAST(price_usd AS DECIMAL(12,2)),  -- PriceUSD
    TRY_CAST(cost_usd AS DECIMAL(12,2)),  -- CostUSD
    TRY_CAST(margin_usd AS DECIMAL(12,2))  -- MarginUSD
FROM BI_Staging.dbo.products
WHERE TRY_CAST(product_id AS INT) IS NOT NULL;

