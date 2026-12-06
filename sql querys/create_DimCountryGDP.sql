CREATE TABLE dbo.DimCountryGDP (
    CountryGDPKey INT IDENTITY(1,1) PRIMARY KEY,
    CountryName NVARCHAR(150) NOT NULL,
    UNRegion NVARCHAR(100) NULL,
    IMF_Estimate DECIMAL(18,2) NULL,
    IMF_Year INT NULL,
    WB_Estimate DECIMAL(18,2) NULL,
    WB_Year INT NULL,
    UN_Estimate DECIMAL(18,2) NULL,
    UN_Year INT NULL
);
GO