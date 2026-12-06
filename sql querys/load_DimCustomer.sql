INSERT INTO dbo.DimCustomer (CustomerID, CustomerName, CountryCode, Age, AgeGroup, SignupDate, MarketingOptIn)
SELECT DISTINCT
    TRY_CAST(customer_id AS INT), -- CustomerID
    LTRIM(RTRIM([name])),  -- CustomerName
    UPPER(LTRIM(RTRIM(country))),  -- CountryCode
    TRY_CAST(age AS INT), -- Age
    CASE   -- AgeGroup
        WHEN TRY_CAST(age AS INT) IS NULL THEN 'Unknown'
        WHEN TRY_CAST(age AS INT) < 25 THEN 'Under 25'
        WHEN TRY_CAST(age AS INT) BETWEEN 25 AND 40 THEN '25-40'
        WHEN TRY_CAST(age AS INT) BETWEEN 41 AND 60 THEN '41-60'
        ELSE '60+'
    END AS AgeGroup,
    TRY_CAST(signup_date AS DATE), -- SignupDate
    TRY_CAST(Marketing_opt_in AS BIT) -- MarketingOptIn
FROM BI_Staging.dbo.customers
WHERE TRY_CAST(customer_id AS INT) IS NOT NULL;
GO