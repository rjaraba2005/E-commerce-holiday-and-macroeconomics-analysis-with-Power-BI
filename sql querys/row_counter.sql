SELECT 'DimDate' AS Tabla, COUNT(*) AS Filas FROM dbo.DimDate
UNION ALL
SELECT 'DimProduct', COUNT(*) FROM dbo.DimProduct
UNION ALL
SELECT 'DimCustomer', COUNT(*) FROM dbo.DimCustomer
UNION ALL
SELECT 'FactOrderItems', COUNT(*) FROM dbo.FactOrderItems
UNION ALL
SELECT 'DimCountryGDP', COUNT(*) FROM dbo.DimCountryGDP;
GO