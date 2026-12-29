CREATE TABLE cbp_hhs_raw (
    record_date VARCHAR(50),
    apprehended_cbp INT,
    in_cbp_custody INT,
    transferred_out_cbp INT,
    in_hhs_care VARCHAR(20),
    discharged_hhs INT
);

CREATE VIEW vw_custody_cleaned AS
SELECT 
    STR_TO_DATE(record_date, '%M %d, %Y') AS clean_date,
    YEAR(STR_TO_DATE(record_date, '%M %d, %Y')) AS year_num,
    MONTH(STR_TO_DATE(record_date, '%M %d, %Y')) AS month_num,
    MONTHNAME(STR_TO_DATE(record_date, '%M %d, %Y')) AS month_name,
    apprehended_cbp,
    in_cbp_custody,
    transferred_out_cbp,
    CAST(REPLACE(in_hhs_care, ',', '') AS UNSIGNED) AS in_hhs_care,
    discharged_hhs,
    (apprehended_cbp - discharged_hhs) AS net_daily_change,
    ROUND((transferred_out_cbp / NULLIF(in_cbp_custody, 0)) * 100, 2) AS cbp_transfer_rate_pct
FROM cbp_hhs_raw;

SELECT 
    year_num,
    SUM(apprehended_cbp) AS total_apprehended,
    ROUND(AVG(in_cbp_custody), 1) AS avg_daily_cbp_custody,
    SUM(transferred_out_cbp) AS total_transferred_to_hhs,
    ROUND(AVG(in_hhs_care), 0) AS avg_daily_hhs_care,
    SUM(discharged_hhs) AS total_discharged
FROM vw_custody_cleaned
GROUP BY year_num
ORDER BY year_num;

SELECT 
    clean_date,
    apprehended_cbp,
    ROUND(AVG(apprehended_cbp) OVER (
        ORDER BY clean_date 
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ), 1) AS rolling_7day_apprehensions,
    in_hhs_care
FROM vw_custody_cleaned
ORDER BY clean_date DESC;

SELECT 
    year_num,
    month_name,
    MAX(in_cbp_custody) AS peak_cbp_custody,
    MAX(in_hhs_care) AS peak_hhs_care
FROM vw_custody_cleaned
GROUP BY year_num, month_num, month_name
ORDER BY peak_hhs_care DESC
LIMIT 5;
