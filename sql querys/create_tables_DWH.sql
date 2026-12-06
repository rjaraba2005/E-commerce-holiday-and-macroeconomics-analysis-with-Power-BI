CREATE TABLE dbo.DimDate (
    DateKey       INT PRIMARY KEY, -- format YYYYMMDD
    FullDate      DATE NOT NULL UNIQUE,
    [Year]        INT NOT NULL,
    [Quarter]     INT NOT NULL,
    [Month]       INT NOT NULL,
    MonthName     VARCHAR(20) NOT NULL,
    [Day]         INT NOT NULL,
    DayOfWeekName VARCHAR(20) NOT NULL,
    IsWeekend     BIT NOT NULL,
    IsHoliday     BIT NOT NULL DEFAULT 0,
    HolidayName   VARCHAR(200) NULL,
    HolidayType   VARCHAR(50) NULL
);

CREATE TABLE dbo.DimProduct (
    ProductKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductID  INT NOT NULL UNIQUE,
    Category   VARCHAR(100) NOT NULL,
    ProductName VARCHAR(200) NOT NULL,
    PriceUSD   DECIMAL(12,2) NOT NULL,
    CostUSD    DECIMAL(12,2) NOT NULL,
    MarginUSD  DECIMAL(12,2) NOT NULL
);

CREATE TABLE dbo.DimCustomer (
    CustomerKey    INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID     INT NOT NULL UNIQUE,
    CustomerName   VARCHAR(150) NOT NULL,
    CountryCode    VARCHAR(10) NOT NULL,
    Age            INT NULL,
    AgeGroup       VARCHAR(30) NULL, -- ejemplo de discretización: continuo -> categórico
    SignupDate     DATE NULL,
    MarketingOptIn BIT NULL
);

CREATE TABLE dbo.FactOrderItems (
    OrderItemKey    BIGINT IDENTITY(1,1) PRIMARY KEY,
    OrderID         INT NOT NULL,
    DateKey         INT NOT NULL REFERENCES dbo.DimDate(DateKey),
    ProductKey      INT NOT NULL REFERENCES dbo.DimProduct(ProductKey),
    CustomerKey     INT NOT NULL REFERENCES dbo.DimCustomer(CustomerKey),
    CountryCode     VARCHAR(10) NOT NULL,
    PaymentMethod   VARCHAR(50) NULL,
    Device          VARCHAR(50) NULL,
    ChannelSource   VARCHAR(50) NULL,
    Quantity        INT NOT NULL,
    UnitPriceUSD    DECIMAL(12,2) NOT NULL,
    DiscountPct     DECIMAL(6,2) NOT NULL,
    LineTotalUSD    DECIMAL(12,2) NOT NULL,
    OrderTotalUSD   DECIMAL(12,2) NULL
);
GO