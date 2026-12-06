WITH DatesCTE AS (
    SELECT CAST('2020-01-01' AS DATE) AS FullDate
    UNION ALL
    SELECT DATEADD(DAY, 1, FullDate)
    FROM DatesCTE
    WHERE FullDate < '2026-12-31'
)
INSERT INTO dbo.DimDate (
    DateKey, FullDate, [Year], [Quarter], [Month], MonthName, [Day],
    DayOfWeekName, IsWeekend, IsHoliday, HolidayName, HolidayType
)
SELECT
    CAST(CONVERT(VARCHAR(8), d.FullDate, 112) AS INT) AS DateKey,  -- DateKey
    d.FullDate, -- FullDate
    YEAR(d.FullDate), -- [Year]
    DATEPART(QUARTER, d.FullDate), --[Quarter]
    MONTH(d.FullDate), -- [Quarter]
    DATENAME(MONTH, d.FullDate), -- [Month]
    DAY(d.FullDate), -- MonthName
    DATENAME(WEEKDAY, d.FullDate), -- [Day]
    CASE WHEN DATENAME(WEEKDAY, d.FullDate) IN ('Saturday', 'Sunday') THEN 1 ELSE 0 END, -- IsWeekend
    CASE WHEN h.ValidDate IS NOT NULL THEN 1 ELSE 0 END, -- IsHoliday
    h.english_name, -- HolydayName
    h.holiday_type -- HolidayType
FROM DatesCTE d
OUTER APPLY (
    SELECT TOP 1
        TRY_CAST(s.[date] AS DATE) AS ValidDate,
        s.english_name,
        s.holiday_type
    FROM BI_Staging.dbo.holidays s
    WHERE TRY_CAST(s.[date] AS DATE) = d.FullDate
) h
OPTION (MAXRECURSION 4000);
GO