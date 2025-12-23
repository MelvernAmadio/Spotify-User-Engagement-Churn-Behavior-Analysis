-- create Database portofolio;

USE portofolio;
select * from `spotify churn dataset`;
SELECT * FROM `spotify churn dataset`
WHERE user_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR country IS NULL
   OR subscription_type IS NULL
   OR listening_time IS NULL
   OR songs_played_per_day IS NULL
   OR skip_rate IS NULL
   OR device_type IS NULL
   OR ads_listened_per_week IS NULL
   OR offline_listening IS NULL
   OR is_churned IS NULL;

SELECT user_id, COUNT(*) AS total_duplikat
FROM `spotify churn dataset`
GROUP BY user_id
HAVING COUNT(*) > 1;

Use portofolio;
select count(user_id) as total_user from `spotify churn dataset`;

SELECT gender, count(*) as total,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) from `spotify churn dataset`), 2) AS persen
from `spotify churn dataset`
group by gender;

select round(avg(age)) as `rata-rata user` from `spotify churn dataset`;

select gender, round(avg(age)) as `rata-rata user` from `spotify churn dataset`
group by gender;

select min(age) as 'usia user termuda',
       max(age) as 'usia user tertua'
FROM `spotify churn dataset`
limit 5;

SELECT age as `Usia Terbanyak`,
       COUNT(*) AS frekuensi
FROM `spotify churn dataset`
GROUP BY age
ORDER BY frekuensi DESC
LIMIT 1;

SELECT age as `Usia Terdikit`,
       COUNT(*) AS frekuensi
FROM `spotify churn dataset`
GROUP BY age
ORDER BY frekuensi ASC
LIMIT 1;

select country as negara, count(country) as `total user`
FROM `spotify churn dataset`
group by country
order by count(country) desc;

SELECT country, COUNT(*) AS total_user, SUM(is_churned = 1) AS total_churn,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY country
ORDER BY churn_rate DESC;

SELECT country, COUNT(*) AS total_user, SUM(is_churned = 0) AS total_retention,
    ROUND(SUM(is_churned = 0) * 100.0 / COUNT(*), 2) AS retention_rate
FROM `spotify churn dataset`
GROUP BY country
ORDER BY retention_rate DESC;

select subscription_type, count(subscription_type) from `spotify churn dataset`
group by subscription_type;

SELECT subscription_type, COUNT(*) AS `Total User`,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM `spotify churn dataset`), 2) AS percentage
FROM `spotify churn dataset`
GROUP BY subscription_type
order by `Total User` Desc;

SELECT subscription_type, COUNT(*) AS total_user, SUM(is_churned = 1) AS churn_user,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY subscription_type
ORDER BY churn_rate DESC;

SELECT subscription_type, COUNT(*) AS total_user, 
ROUND(SUM(is_churned = 0) * 100.0 / COUNT(*), 2) AS retention_rate
FROM `spotify churn dataset`
GROUP BY subscription_type
ORDER BY retention_rate DESC;


SELECT country, subscription_type,COUNT(*) AS total_user,
    ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM `spotify churn dataset` t2
         WHERE t2.country = t1.country), 2) AS percentage_in_country
FROM `spotify churn dataset` t1
Where country LIKE 'PK'   -- tinggal ganti per negara AU, US, UK, IN, FR, DE, IN, PK
GROUP BY country, subscription_type
ORDER BY country, percentage_in_country DESC;

SELECT subscription_type, COUNT(*) AS total_user,
    SUM(is_churned = 1) AS churn_user, SUM(is_churned = 0) AS retained_user,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate,
    ROUND(SUM(is_churned = 0) * 100.0 / COUNT(*), 2) AS retention_rate
FROM `spotify churn dataset`
GROUP BY subscription_type
ORDER BY churn_rate DESC;

SELECT country, subscription_type, COUNT(*) AS total_user, SUM(is_churned = 1) AS churn_user,
    SUM(is_churned = 0) AS retained_user, ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate,
    ROUND(SUM(is_churned = 0) * 100.0 / COUNT(*), 2) AS retention_rate
FROM `spotify churn dataset`
GROUP BY country, subscription_type
ORDER BY country, churn_rate DESC;

SELECT subscription_type, COUNT(*) AS total_user, SUM(is_churned = 1) AS churn_user,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate,
    ROUND((SUM(is_churned = 1) * 100.0 / COUNT(*)) * (SUM(is_churned = 1) / (SELECT SUM(is_churned = 1) FROM `spotify churn dataset`)),
    4) AS churn_risk_score
FROM `spotify churn dataset`
GROUP BY subscription_type
ORDER BY churn_risk_score DESC;

SELECT
    subscription_type,
    SUM(is_churned = 1) AS churn_user,
    SUM(is_churned = 0) AS retained_user,
    ROUND(
        SUM(is_churned = 1) / 
        (SELECT SUM(is_churned = 1) FROM `spotify churn dataset`), 4
    ) AS prop_churn_contribution,
    ROUND(
        SUM(is_churned = 0) / 
        (SELECT SUM(is_churned = 0) FROM `spotify churn dataset`), 4
    ) AS prop_retention_contribution
FROM `spotify churn dataset`
GROUP BY subscription_type
ORDER BY prop_churn_contribution DESC;

SELECT
    country,
    subscription_type,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate,
    DENSE_RANK() OVER (PARTITION BY country ORDER BY SUM(is_churned = 1) * 1.0 / COUNT(*) DESC) AS churn_rank
FROM `spotify churn dataset`
GROUP BY country, subscription_type
ORDER BY country, churn_rank;

select round(avg(listening_time),2) as `rata-rata listening time (Menit)`
from `spotify churn dataset`;

SELECT is_churned, ROUND(AVG(listening_time), 2) AS avg_listening_time
FROM `spotify churn dataset`
GROUP BY is_churned;

SELECT subscription_type, ROUND(AVG(listening_time), 2) AS avg_listening_time,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY subscription_type
ORDER BY churn_rate DESC;

SELECT country, ROUND(AVG(listening_time), 2) AS avg_listening_time
FROM `spotify churn dataset`
GROUP BY country
ORDER BY avg_listening_time DESC;

SELECT
    CASE
        WHEN listening_time < 50 THEN 'Low Engagement'
        WHEN listening_time BETWEEN 50 AND 150 THEN 'Medium Engagement'
        ELSE 'High Engagement'
    END AS engagement_level,
    COUNT(*) AS total_user,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY engagement_level
ORDER BY churn_rate DESC;

select ROUND(AVG(songs_played_per_day), 2) AS `Average song per day played`
FROM `spotify churn dataset`;

SELECT subscription_type, ROUND(AVG(songs_played_per_day), 2) AS avg_songs_per_day
FROM `spotify churn dataset`
GROUP BY subscription_type
ORDER BY avg_songs_per_day DESC;

SELECT country, ROUND(AVG(songs_played_per_day), 2) AS avg_songs_per_day
FROM `spotify churn dataset`
GROUP BY country
ORDER BY avg_songs_per_day DESC;

SELECT
    CASE
        WHEN songs_played_per_day < 10 THEN 'Low Activity'
        WHEN songs_played_per_day BETWEEN 10 AND 30 THEN 'Medium Activity'
        ELSE 'High Activity'
    END AS activity_level,
    COUNT(*) AS total_user,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY activity_level
ORDER BY churn_rate DESC;

SELECT ROUND(AVG(skip_rate), 2) AS avg_skip_rate
FROM `spotify churn dataset`;

SELECT subscription_type, ROUND(AVG(skip_rate), 2) AS avg_skip_rate
FROM `spotify churn dataset`
GROUP BY subscription_type
ORDER BY avg_skip_rate DESC;

SELECT
    CASE
        WHEN skip_rate < 0.2 THEN 'Low Skip'
        WHEN skip_rate BETWEEN 0.2 AND 0.4 THEN 'Medium Skip'
        ELSE 'High Skip'
    END AS skip_level,
    COUNT(*) AS total_user,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY skip_level
ORDER BY churn_rate DESC;


SELECT device_type, COUNT(device_type) as total_user
FROM `spotify churn dataset`
group by device_type;

SELECT device_type, COUNT(*) AS total_user,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY device_type
ORDER BY churn_rate DESC;

SELECT
    ROUND(AVG(ads_listened_per_week), 2) AS avg_ads_per_week
FROM `spotify churn dataset`;


SELECT subscription_type, ROUND(AVG(ads_listened_per_week), 2) AS avg_ads_per_week
FROM `spotify churn dataset`
GROUP BY subscription_type
ORDER BY avg_ads_per_week DESC;

SELECT
    CASE
        WHEN ads_listened_per_week < 5 THEN 'Low Ads'
        WHEN ads_listened_per_week BETWEEN 5 AND 15 THEN 'Medium Ads'
        ELSE 'High Ads'
    END AS ads_exposure,
    COUNT(*) AS total_user,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY ads_exposure
ORDER BY churn_rate DESC;

-- skip rate
SELECT
    CASE
        WHEN ads_listened_per_week = 0 THEN 'No Ads'
        WHEN ads_listened_per_week BETWEEN 1 AND 5 THEN 'Low Ads'
        ELSE 'High Ads'
    END AS ads_level,
    ROUND(AVG(skip_rate), 2) AS avg_skip_rate,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY ads_level
ORDER BY churn_rate DESC;

SELECT subscription_type, ROUND(AVG(ads_listened_per_week), 1) AS avg_hours,
    ROUND(AVG(songs_played_per_day), 1) AS avg_songs,
    ROUND(AVG(skip_rate), 3) AS avg_skip,
    ROUND(SUM(is_churned = 1) * 100.0 / COUNT(*), 2) AS churn_rate
FROM `spotify churn dataset`
GROUP BY subscription_type;






