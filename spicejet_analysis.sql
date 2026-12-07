USE spicejet_ops;

SELECT
    `Year`,
    SUM(Departures) AS total_departures,
    SUM(Passengers) AS total_passengers,
    ROUND(AVG(Pax_Load_Factor_Pct), 2) AS avg_load_factor
FROM spicejet_monthly
WHERE Service_Type = 'Scheduled Domestic'
GROUP BY `Year`
ORDER BY `Year`;

SELECT
    Service_Type,
    SUM(Departures) AS total_departures,
    SUM(Passengers) AS total_passengers,
    ROUND(SUM(Total_Cargo_Tonnes), 2) AS total_cargo_tonnes
FROM spicejet_monthly
GROUP BY Service_Type
ORDER BY total_passengers DESC;

SELECT
    Month_Num,
    `Month`,
    ROUND(AVG(Passengers), 0) AS avg_passengers,
    ROUND(AVG(Pax_Load_Factor_Pct), 2) AS avg_load_factor
FROM spicejet_monthly
WHERE Service_Type = 'Scheduled Domestic'
GROUP BY Month_Num, `Month`
ORDER BY Month_Num;

WITH yearly_pax AS (
    SELECT `Year`, SUM(Passengers) AS pax
    FROM spicejet_monthly
    WHERE Service_Type = 'Scheduled Domestic'
    GROUP BY `Year`
),
pax_lag AS (
    SELECT
        `Year`,
        pax,
        LAG(pax) OVER (ORDER BY `Year`) AS prev_pax
    FROM yearly_pax
)
SELECT
    `Year`,
    pax,
    prev_pax,
    ROUND((pax - prev_pax) * 100.0 / prev_pax, 2) AS yoy_pct
FROM pax_lag
ORDER BY `Year`;

-- yearly cargo trend across all services
SELECT
    `Year`,
    ROUND(SUM(Freight_Tonnes), 2) AS freight_tonnes,
    ROUND(SUM(Total_Cargo_Tonnes), 2) AS total_cargo_tonnes
FROM spicejet_monthly
GROUP BY `Year`
ORDER BY `Year`;