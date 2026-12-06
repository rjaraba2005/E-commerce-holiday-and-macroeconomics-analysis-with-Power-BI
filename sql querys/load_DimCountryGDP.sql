INSERT INTO dbo.DimCountryGDP (
    CountryName, UNRegion,
    IMF_Estimate, IMF_Year,
    WB_Estimate, WB_Year,
    UN_Estimate, UN_Year
)
SELECT
    LTRIM(RTRIM(gdp.[country/territory])) AS CountryName,
    NULLIF(LTRIM(RTRIM(gdp.[UN_region])), '') AS UNRegion,
    CASE WHEN TRY_CAST(gdp.[Estimate] AS DECIMAL(18,2)) > 0 THEN TRY_CAST(gdp.[Estimate] AS DECIMAL(18,2)) END AS IMF_Estimate,
    CASE WHEN TRY_CAST(gdp.[Year] AS INT) > 0 THEN TRY_CAST(gdp.[Year] AS INT) END AS IMF_Year,
    CASE WHEN TRY_CAST(gdp.[Estimate2] AS DECIMAL(18,2)) > 0 THEN TRY_CAST(gdp.[Estimate2] AS DECIMAL(18,2)) END AS WB_Estimate,
    CASE WHEN TRY_CAST(gdp.[Year2] AS INT) > 0 THEN TRY_CAST(gdp.[Year2] AS INT) END AS WB_Year,
    CASE WHEN TRY_CAST(gdp.[Estimate3] AS DECIMAL(18,2)) > 0 THEN TRY_CAST(gdp.[Estimate3] AS DECIMAL(18,2)) END AS UN_Estimate,
    CASE WHEN TRY_CAST(gdp.[Year3] AS INT) > 0 THEN TRY_CAST(gdp.[Year3] AS INT) END AS UN_Year
FROM BI_Staging.dbo.country_gdp gdp
WHERE gdp.[country/territory] IS NOT NULL
  AND LTRIM(RTRIM(gdp.[country/territory])) <> ''
GO

