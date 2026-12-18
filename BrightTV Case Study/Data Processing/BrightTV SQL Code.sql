-- DATA EXPLORATION

-- Previewing User Profiles
SELECT *
FROM casestudy2.brighttv.user_profiles;

-- Previewing Viewship
SELECT *
FROM casestudy2.brighttv.viewership;
 
 -- To check the number of records 
SELECT COUNT(*) AS total_records
FROM casestudy2.brighttv.user_profiles; -- There are 5375 records

SELECT COUNT(*) AS total_records
FROM casestudy2.brighttv.viewership; -- There are 10000 records

-- DATA QUALITY CHECK

-- To check duplicates

-- Duplicates in user_profiles
SELECT *, 
    COUNT(*) AS duplicate_count
FROM casestudy2.brighttv.user_profiles
GROUP BY ALL
HAVING COUNT(*) > 1; -- No duplicates found 

-- Duplicates in viewership
SELECT *, 
    COUNT(*) AS duplicate_count
FROM casestudy2.brighttv.viewership
GROUP BY ALL
HAVING COUNT(*) > 1; -- Duplicates found

SELECT COUNT(*) AS Cleaned_Viewership_Records
FROM (
    SELECT DISTINCT *
    FROM casestudy2.brighttv.viewership
);

-- To check missing values
-- To check missing values in user_profiles
SELECT COUNT(*) AS missing_values
FROM casestudy2.brighttv.user_profiles
WHERE (UserID, Name, Surname, Email, Gender, Race, Age, Province, `Social Media Handle`) IS NULL; -- No missing values

-- Check missing values in User Profiles
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN LOWER(TRIM(COALESCE(CAST(UserID AS STRING), ''))) IN ('', 'none')
        THEN 1 ELSE 0 END) AS Missing_UserID,
    SUM(CASE WHEN LOWER(TRIM(COALESCE(CAST(Name AS STRING), ''))) IN ('', 'none')
        THEN 1 ELSE 0 END) AS Missing_Name,
    SUM(CASE WHEN LOWER(TRIM(COALESCE(CAST(Surname AS STRING), ''))) IN ('', 'none')
        THEN 1 ELSE 0 END) AS Missing_Surname,
    SUM(CASE WHEN LOWER(TRIM(COALESCE(CAST(Email AS STRING), ''))) IN ('', 'none')
        THEN 1 ELSE 0 END) AS Missing_Email,
    SUM(CASE WHEN LOWER(TRIM(COALESCE(CAST(Gender AS STRING), ''))) IN ('', 'none')
        THEN 1 ELSE 0 END) AS Missing_Gender,
    SUM(CASE WHEN LOWER(TRIM(COALESCE(CAST(Race AS STRING), ''))) IN ('', 'none')
        THEN 1 ELSE 0 END) AS Missing_Race,
    SUM(CASE WHEN LOWER(TRIM(COALESCE(CAST(Age AS STRING), ''))) IN ('', 'none', '0')
        THEN 1 ELSE 0 END) AS Missing_Age,
    SUM(CASE WHEN LOWER(TRIM(COALESCE(CAST(Province AS STRING), ''))) IN ('', 'none')
        THEN 1 ELSE 0 END) AS Missing_Province,
    SUM(CASE WHEN LOWER(TRIM(COALESCE(CAST(`Social Media Handle` AS STRING), ''))) IN ('', 'none')
        THEN 1 ELSE 0 END) AS Missing_Social_Media_Handle
FROM casestudy2.brighttv.user_profiles;

-- Handling Missing values
SELECT
    CASE
        WHEN UserID IS NULL OR LOWER(TRIM(CAST(UserID AS STRING))) IN ('', 'none')
        THEN 'None'
        ELSE UserID
    END AS UserID,

    CASE
        WHEN Name IS NULL OR LOWER(TRIM(Name)) IN ('', 'none')
        THEN 'None'
        ELSE TRIM(Name)
    END AS Name,

    CASE
        WHEN Surname IS NULL OR LOWER(TRIM(Surname)) IN ('', 'none')
        THEN 'None'
        ELSE TRIM(Surname)
    END AS Surname,

    CASE
        WHEN Email IS NULL OR LOWER(TRIM(Email)) IN ('', 'none')
        THEN 'None'
        ELSE TRIM(Email)
    END AS Email,

    CASE
        WHEN Gender IS NULL OR LOWER(TRIM(Gender)) IN ('', 'none')
        THEN 'None'
        ELSE TRIM(Gender)
    END AS Gender,

    CASE
        WHEN Race IS NULL OR LOWER(TRIM(Race)) IN ('', 'none')
        THEN 'None'
        ELSE TRIM(Race)
    END AS Race,

    CASE
        WHEN LOWER(TRIM(CAST(Age AS STRING))) = ''
        THEN 0
        WHEN Age IS NULL OR LOWER(TRIM(CAST(Age AS STRING))) = 'none'
        THEN 'None'
        ELSE TRY_CAST(Age AS INT)
    END AS Age,

    CASE
        WHEN Province IS NULL OR LOWER(TRIM(Province)) IN ('', 'none')
        THEN 'None'
        ELSE TRIM(Province)
    END AS Province,

    CASE
        WHEN `Social Media Handle` IS NULL
             OR LOWER(TRIM(`Social Media Handle`)) IN ('', 'none')
        THEN 'None'
        ELSE TRIM(`Social Media Handle`)
    END AS `Social Media Handle`

FROM casestudy2.brighttv.user_profiles
WHERE
    LOWER(TRIM(COALESCE(CAST(Name AS STRING), ''))) IN ('', 'none')
    OR LOWER(TRIM(COALESCE(CAST(Surname AS STRING), ''))) IN ('', 'none')
    OR LOWER(TRIM(COALESCE(CAST(Email AS STRING), ''))) IN ('', 'none')
    OR LOWER(TRIM(COALESCE(CAST(Gender AS STRING), ''))) IN ('', 'none')
    OR LOWER(TRIM(COALESCE(CAST(Race AS STRING), ''))) IN ('', 'none')
    OR LOWER(TRIM(COALESCE(CAST(Age AS STRING), ''))) IN ('', 'none', '0')
    OR LOWER(TRIM(COALESCE(CAST(Province AS STRING), ''))) IN ('', 'none')
    OR LOWER(TRIM(COALESCE(CAST(`Social Media Handle` AS STRING), ''))) IN ('', 'none');

-- To check missing values in viewership
SELECT COUNT(*) AS missing_values
FROM casestudy2.brighttv.viewership
WHERE (UserID0, Channel2, RecordDate2, `Duration 2`, userid4) IS NULL; -- No missing values

-- -- Convert UTC to SAST
SELECT 
    RecordDate2,
    FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg') AS SA_Time -- Converts into SA Time
FROM casestudy2.brighttv.viewership;

-- Date Extraction
SELECT 
    RecordDate2,
    FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg') AS SA_Time,
    MONTHNAME(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg')) AS Month_Name,
    MONTH(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg')) AS Month_Number,
    DATE_FORMAT(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg'),'yyyy-MMM') AS Month_Id,
    DAYNAME(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg')) AS Day_Name,
    DAYOFWEEK(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg')) AS Day_Number,
    HOUR(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg')) AS Viewing_Hour,
    DATE_FORMAT(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg'), 'HH:mm:ss') AS Viewing_Time
FROM casestudy2.brighttv.viewership;

-- Create time-of-day categories
SELECT
    RecordDate2,
    FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg') AS SA_Time,
    CASE
        WHEN HOUR(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg')) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg')) BETWEEN 12 AND 16 THEN 'Afternoon'
        WHEN HOUR(FROM_UTC_TIMESTAMP(RecordDate2, 'Africa/Johannesburg')) BETWEEN 17 AND 20 THEN 'Evening'
        ELSE 'Night'
    END AS Time_of_Day
FROM casestudy2.brighttv.viewership;

SELECT
    Province,
    COUNT(*) AS Total_Users
FROM casestudy2.brighttv.user_profiles
GROUP BY Province
ORDER BY Province;

---------------------------------------------------------------------------------------------------------------------------
-- JOIN datasets

SELECT 
    v.UserID0,
    v.Channel2,
    v.RecordDate2,
    v.`Duration 2`,
    v.userid4,
    u.Name,
    u.Surname,
    u.Email,
    u.Gender,
    u.Race,
    u.Age,
    u.Province,
    u.`Social Media Handle`
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID;

------------------------------------------------------------------------------------------------------------------------------
-- Consumption Calculations after joining
-- Total viewing sessions (one row in viewership = one viewing session)
SELECT
    COUNT(*) AS Total_Viewing_Sessions
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID;

-- Total viewing duration per user --
SELECT
    u.UserID,
    u.Name,
    u.Surname,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY u.UserID, u.Name, u.Surname
ORDER BY Total_Viewing_Duration ASC;

-- Consumption by weekday, month and time of day, after joining

-- Consumption by weekday
SELECT
    DAYNAME(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Day_Name,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration,
    AVG(v.`Duration 2`) AS Avg_Session_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY Day_Name
ORDER BY Viewing_Sessions DESC;

-- Consumption by month
SELECT
    DATE_FORMAT(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg'), 'yyyy-MMM') AS Month_Id,
    MONTHNAME(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Month_Name,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration,
    AVG(v.`Duration 2`) AS Avg_Session_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY Month_Id, Month_Name
ORDER BY Month_Id;

-- Consumption by time of day
SELECT
    CASE
        WHEN HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) BETWEEN 12 AND 16 THEN 'Afternoon'
        WHEN HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) BETWEEN 17 AND 20 THEN 'Evening'
        ELSE 'Night'
    END AS Time_of_Day,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration,
    AVG(v.`Duration 2`) AS Avg_Session_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY Time_of_Day
ORDER BY Viewing_Sessions DESC;

-- Consumption by weekday and time of day combined
SELECT
    DAYNAME(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Day_Name,
    CASE
        WHEN HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) BETWEEN 12 AND 16 THEN 'Afternoon'
        WHEN HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) BETWEEN 17 AND 20 THEN 'Evening'
        ELSE 'Night'
    END AS Time_of_Day,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration,
    AVG(v.`Duration 2`) AS Avg_Session_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY Day_Name, Time_of_Day
ORDER BY Total_Viewing_Duration DESC;

-- Consumption by demographic group, after joining

-- Consumption by gender
SELECT
    u.Gender,
    COUNT(DISTINCT u.UserID) AS Unique_Users,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration,
    AVG(v.`Duration 2`) AS Avg_Session_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY u.Gender
ORDER BY Total_Viewing_Duration DESC;

-- Consumption by race
SELECT
    u.Race,
    COUNT(DISTINCT u.UserID) AS Unique_Users,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration,
    AVG(v.`Duration 2`) AS Avg_Session_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY u.Race
ORDER BY Total_Viewing_Duration DESC;

-- Consumption by age group
SELECT
    CASE
        WHEN u.Age < 18 THEN 'Under 18'
        WHEN u.Age BETWEEN 18 AND 24 THEN '18-24'
        WHEN u.Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN u.Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN u.Age BETWEEN 45 AND 54 THEN '45-54'
        WHEN u.Age BETWEEN 55 AND 64 THEN '55-64'
        WHEN u.Age >= 65 THEN '65+'
        ELSE 'Unknown'
    END AS Age_Group,
    COUNT(DISTINCT u.UserID) AS Unique_Users,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration,
    AVG(v.`Duration 2`) AS Avg_Session_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY Age_Group
ORDER BY Total_Viewing_Duration DESC;

-- Consumption by gender and race combined
SELECT
    u.Gender,
    u.Race,
    COUNT(DISTINCT u.UserID) AS Unique_Users,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration,
    AVG(v.`Duration 2`) AS Avg_Session_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY u.Gender, u.Race
ORDER BY Total_Viewing_Duration DESC;

-- Consumption by province
SELECT
    u.Province,
    COUNT(DISTINCT u.UserID) AS Unique_Users,
    COUNT(*) AS Viewing_Sessions,
    SUM(v.`Duration 2`) AS Total_Viewing_Duration,
    AVG(v.`Duration 2`) AS Avg_Session_Duration
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY u.Province
ORDER BY Total_Viewing_Duration DESC;

SELECT
    `Duration 2`,

    HOUR(`Duration 2`) * 3600
    + MINUTE(`Duration 2`) * 60
    + SECOND(`Duration 2`) AS Duration_Seconds,

    ROUND(
        (
            HOUR(`Duration 2`) * 3600
            + MINUTE(`Duration 2`) * 60
            + SECOND(`Duration 2`)
        ) / 60.0, 2
    ) AS Duration_Minutes

FROM casestudy2.brighttv.viewership
WHERE TO_DATE(`Duration 2`) = DATE '1899-12-31'
LIMIT 20;

SELECT
    COUNT(*) AS Total_Records,

    SUM(
        CASE
            WHEN TO_DATE(`Duration 2`) = DATE '1899-12-31'
            THEN 1 ELSE 0
        END
    ) AS Standard_Duration_Records,

    SUM(
        CASE
            WHEN TO_DATE(`Duration 2`) <> DATE '1899-12-31'
            THEN 1 ELSE 0
        END
    ) AS Unusual_Duration_Records

FROM casestudy2.brighttv.viewership;

SELECT
    COUNT(*) AS Total_Viewing_Sessions,

    SUM(
        HOUR(`Duration 2`) * 3600
        + MINUTE(`Duration 2`) * 60
        + SECOND(`Duration 2`)
    ) AS Total_Viewing_Duration_Seconds,

    ROUND(
        SUM(
            HOUR(`Duration 2`) * 3600
            + MINUTE(`Duration 2`) * 60
            + SECOND(`Duration 2`)
        ) / 60.0, 2
    ) AS Total_Viewing_Duration_Minutes,

    ROUND(
        AVG(
            HOUR(`Duration 2`) * 3600
            + MINUTE(`Duration 2`) * 60
            + SECOND(`Duration 2`)
        ), 2
    ) AS Average_Session_Duration_Seconds,

    ROUND(
        AVG(
            HOUR(`Duration 2`) * 3600
            + MINUTE(`Duration 2`) * 60
            + SECOND(`Duration 2`)
        ) / 60.0, 2
    ) AS Average_Session_Duration_Minutes

FROM casestudy2.brighttv.viewership;

------------------------------------------------------------------------------------------------------------------------------
-- ============================================================
-- BRIGHTTV: FINAL CLEANED DATASET FOR EXTRACTION
-- ============================================================

SELECT DISTINCT
    v.UserID0,
    v.userid4,
    CASE
        WHEN LOWER(TRIM(COALESCE(CAST(u.Name AS STRING), ''))) IN ('', 'none') THEN 'None'
        ELSE TRIM(CAST(u.Name AS STRING))
    END AS Name,
    CASE
        WHEN LOWER(TRIM(COALESCE(CAST(u.Surname AS STRING), ''))) IN ('', 'none') THEN 'None'
        ELSE TRIM(CAST(u.Surname AS STRING))
    END AS Surname,
    CASE
        WHEN LOWER(TRIM(COALESCE(CAST(u.Email AS STRING), ''))) IN ('', 'none') THEN 'None'
        ELSE TRIM(CAST(u.Email AS STRING))
    END AS Email,
    CASE
        WHEN LOWER(TRIM(COALESCE(CAST(u.Gender AS STRING), ''))) IN ('', 'none') THEN 'None'
        ELSE TRIM(CAST(u.Gender AS STRING))
    END AS Gender,
    CASE
        WHEN LOWER(TRIM(COALESCE(CAST(u.Race AS STRING), ''))) IN ('', 'none') THEN 'None'
        ELSE TRIM(CAST(u.Race AS STRING))
    END AS Race,
    CASE
        WHEN LOWER(TRIM(COALESCE(CAST(u.Age AS STRING), ''))) IN ('', 'none') THEN 0
        ELSE COALESCE(TRY_CAST(u.Age AS INT), 0)
    END AS Age,

       CASE
        WHEN u.Age < 18 THEN 'Under 18'
        WHEN u.Age BETWEEN 18 AND 24 THEN '18-24'
        WHEN u.Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN u.Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN u.Age BETWEEN 45 AND 54 THEN '45-54'
        WHEN u.Age BETWEEN 55 AND 64 THEN '55-64'
        WHEN u.Age >= 65 THEN '65+'
        ELSE 'Unknown'
    END AS Age_Group,

    CASE
        WHEN LOWER(TRIM(COALESCE(CAST(u.Province AS STRING), ''))) IN ('', 'none') THEN 'None'
        ELSE TRIM(CAST(u.Province AS STRING))
    END AS Province,
    CASE
        WHEN LOWER(TRIM(COALESCE(CAST(u.`Social Media Handle` AS STRING), ''))) IN ('', 'none') THEN 'None'
        ELSE TRIM(CAST(u.`Social Media Handle` AS STRING))
    END AS `Social Media Handle`,

    v.Channel2,
    v.RecordDate2 AS RecordDate_UTC,

    FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg') AS SA_Time,
    TO_DATE(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Viewing_Date,
    YEAR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Viewing_Year,
    MONTHNAME(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Month_Name,
    MONTH(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Month_Number,
    DATE_FORMAT(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg'),'yyyy-MMM') AS Month_Id,
    DAYNAME(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Day_Name,
    DAYOFWEEK(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Day_Number,
    HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) AS Viewing_Hour,
    DATE_FORMAT(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg'),'HH:mm:ss') AS Viewing_Time,

    CASE
        WHEN HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) BETWEEN 12 AND 16 THEN 'Afternoon'
        WHEN HOUR(FROM_UTC_TIMESTAMP(v.RecordDate2, 'Africa/Johannesburg')) BETWEEN 17 AND 20 THEN 'Evening'
        ELSE 'Night'
    END AS Time_of_Day,
    
    -- Viewing duration in seconds
(
    HOUR(v.`Duration 2`) * 3600
    + MINUTE(v.`Duration 2`) * 60
    + SECOND(v.`Duration 2`)
) AS Viewing_Duration_Seconds,

-- Viewing duration in minutes
ROUND(
    (
        HOUR(v.`Duration 2`) * 3600
        + MINUTE(v.`Duration 2`) * 60
        + SECOND(v.`Duration 2`)
    ) / 60.0, 2
) AS Viewing_Duration_Minutes,



    COUNT(DISTINCT u.UserID) AS Unique_Users,
COUNT(*) AS Viewing_Sessions,

ROUND(
    SUM(
        HOUR(v.`Duration 2`) * 3600
        + MINUTE(v.`Duration 2`) * 60
        + SECOND(v.`Duration 2`)
    ) / 60.0, 2
) AS Total_Viewing_Duration_Minutes,

ROUND(
    AVG(
        HOUR(v.`Duration 2`) * 3600
        + MINUTE(v.`Duration 2`) * 60
        + SECOND(v.`Duration 2`)
    ) / 60.0, 2
) AS Avg_Session_Duration_Minutes
    
       
FROM casestudy2.brighttv.viewership AS v
LEFT JOIN casestudy2.brighttv.user_profiles AS u
ON v.UserID0 = u.UserID
GROUP BY ALL
ORDER BY
    Viewing_Sessions DESC,
    Total_Viewing_Duration_Minutes DESC, 
    Avg_Session_Duration_Minutes DESC;