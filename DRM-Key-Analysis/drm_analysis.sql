CREATE TABLE MV_PropertiesShowVN (
    ID INT PRIMARY KEY,
    Title VARCHAR(100),
    IS_DRM TINYINT
);

CREATE TABLE Log_BHD_MovieID (
    CustomerID INT,
    MovieID INT,
    Date DATETIME
);

CREATE TABLE Log_FimPlus_MovieID (
    CustomerID INT,
    MovieID INT,
    Date DATETIME
);

CREATE TABLE Log_DRM_List (
    CustomerID INT,
    MovieID INT,
    Date DATETIME
);
INSERT INTO MV_PropertiesShowVN
VALUES
(1, 'Avengers', 1),
(2, 'Titanic', 0),
(3, 'Avatar', 1),
(4, 'Spider-Man', 1),
(5, 'Tom and Jerry', 0),
(6, 'The Batman', 1);
INSERT INTO Log_BHD_MovieID
VALUES
(101,1,'2025-06-01 09:00'),
(102,1,'2025-06-01 10:00'),
(101,1,'2025-06-01 11:00'),
(103,2,'2025-06-01 13:00'),
(104,3,'2025-06-02 08:00'),
(105,4,'2025-06-02 09:00'),
(101,4,'2025-06-02 10:00');
INSERT INTO Log_FimPlus_MovieID
VALUES
(201,3,'2025-06-01 14:00'),
(202,5,'2025-06-01 15:00'),
(201,6,'2025-06-02 16:00'),
(203,6,'2025-06-02 17:00'),
(204,1,'2025-06-03 10:00');
INSERT INTO Log_DRM_List
VALUES
(301,4,'2025-06-01 18:00'),
(302,1,'2025-06-01 19:00'),
(303,5,'2025-06-02 20:00'),
(301,6,'2025-06-02 21:00'),
(304,3,'2025-06-03 09:00');
WITH AllLogs AS (

    SELECT
        CustomerID,
        MovieID,
        Date
    FROM Log_BHD_MovieID

    UNION ALL

    SELECT
        CustomerID,
        MovieID,
        Date
    FROM Log_FimPlus_MovieID

    UNION ALL

    SELECT
        CustomerID,
        MovieID,
        Date
    FROM Log_DRM_List

)

SELECT
    CAST(a.Date AS DATE) AS ViewDate,

    COUNT(DISTINCT a.CustomerID)
        AS DRM_Key_Count

FROM AllLogs a

INNER JOIN MV_PropertiesShowVN p
    ON a.MovieID = p.ID

WHERE p.IS_DRM = 1

GROUP BY CAST(a.Date AS DATE)

ORDER BY ViewDate;
