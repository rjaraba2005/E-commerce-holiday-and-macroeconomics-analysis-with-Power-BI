UPDATE dbo.DimCountryGDP
SET CountryCode = CASE CountryName
    WHEN N'United Arab Emirates' THEN 'AE'
    WHEN N'Australia'            THEN 'AU'
    WHEN N'Brazil'               THEN 'BR'
    WHEN N'Canada'               THEN 'CA'
    WHEN N'Germany'              THEN 'DE'
    WHEN N'Spain'                THEN 'ES'
    WHEN N'France'               THEN 'FR'
    WHEN N'United Kingdom'       THEN 'GB'
    WHEN N'India'                THEN 'IN'
    WHEN N'Japan'                THEN 'JP'
    WHEN N'Mexico'               THEN 'MX'
    WHEN N'Netherlands'          THEN 'NL'
    WHEN N'Poland'               THEN 'PL'
    WHEN N'Sweden'               THEN 'SE'
    WHEN N'Singapore'            THEN 'SG'
    WHEN N'United States'        THEN 'US'
    WHEN N'South Africa'         THEN 'ZA'
    ELSE NULL
END;