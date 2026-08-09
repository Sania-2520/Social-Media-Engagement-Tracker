-- Seed script for sample social engagement data
-- Compatible with schema.sql tables in dbo schema
-- Idempotent for dimensions and fact (uses MERGE / NOT EXISTS checks)

SET NOCOUNT ON;

IF OBJECT_ID('tempdb..#stg_social') IS NOT NULL
    DROP TABLE #stg_social;

CREATE TABLE #stg_social (
    post_id           VARCHAR(100) NOT NULL,
    platform          VARCHAR(50) NOT NULL,
    post_datetime     DATETIME2 NOT NULL,
    content_type      VARCHAR(30) NOT NULL,
    caption_text      VARCHAR(1000) NULL,
    impressions       BIGINT NOT NULL,
    reach             BIGINT NOT NULL,
    likes             BIGINT NOT NULL,
    comments          BIGINT NOT NULL,
    shares            BIGINT NOT NULL,
    saves             BIGINT NOT NULL,
    clicks            BIGINT NOT NULL,
    spend             DECIMAL(18,2) NOT NULL,
    followers_before  BIGINT NOT NULL,
    followers_after   BIGINT NOT NULL,
    campaign_id       VARCHAR(50) NULL,
    influencer_id     VARCHAR(50) NULL,
    revenue           DECIMAL(18,2) NOT NULL
);

INSERT INTO #stg_social (
    post_id, platform, post_datetime, content_type, caption_text, impressions, reach, likes, comments, shares, saves, clicks,
    spend, followers_before, followers_after, campaign_id, influencer_id, revenue
)
VALUES
('IG_1001','Instagram','2026-06-01T09:30:00','reel','New product teaser is live! #launch #newdrop',12500,9800,860,94,120,210,340,2500,120000,120420,'CMP_01','INF_01',5400),
('IG_1002','Instagram','2026-06-02T18:10:00','image','Behind the scenes with the team #culture',8100,6400,420,37,52,88,120,0,120420,120510,'CMP_01','INF_02',0),
('IG_1003','Instagram','2026-06-03T12:45:00','carousel','How to get the most from our product #tips #howto',10900,8700,690,61,84,133,245,1000,120510,120800,'CMP_02','INF_01',2800),
('YT_2001','YouTube','2026-06-01T20:00:00','video','Full walkthrough now available! #tutorial',45200,38900,2200,310,420,510,1300,4800,305000,306100,'CMP_03','INF_03',11200),
('YT_2002','YouTube','2026-06-04T19:00:00','short','Quick tip in 30 seconds #shorts',21000,17600,1500,140,205,320,840,900,306100,306740,'CMP_02','INF_03',3600),
('LI_3001','LinkedIn','2026-06-02T10:00:00','post','Industry benchmark report released #b2b #analytics',9800,7900,520,76,66,44,310,400,45200,45420,'CMP_04','INF_04',2200),
('LI_3002','LinkedIn','2026-06-05T09:00:00','post','5 lessons from scaling data teams #leadership',7600,6200,410,54,45,30,210,0,45420,45510,'CMP_04','INF_04',0),
('X_4001','X','2026-06-01T08:30:00','post','We are shipping today #product #tech',18300,15200,970,182,250,95,670,600,89000,89410,'CMP_01','INF_05',1900),
('X_4002','X','2026-06-03T21:10:00','post','Poll: what feature should we build next? #community',14200,11700,760,205,188,70,530,0,89410,89620,'CMP_02','INF_05',0),
('X_4003','X','2026-06-06T14:20:00','post','Case study thread is out now #growth #marketing',12600,10500,690,111,152,63,480,300,89620,89810,'CMP_02','INF_05',900),
('AMZ_5001','AmazonLive','2026-06-02T17:30:00','video','Live demo + Q&A session #amazonlive',16800,13900,1020,86,120,178,760,1400,72000,72440,'CMP_05','INF_06',4600),
('AMZ_5002','AmazonLive','2026-06-07T17:30:00','video','Top picks this week #deals',15200,12800,930,72,106,162,710,1200,72440,72720,'CMP_05','INF_06',4100),
('NF_6001','NetflixSocial','2026-06-03T16:00:00','video','Trailer dropped. What do you think? #newseries',38200,32100,3100,540,690,810,1540,5200,880000,882400,'CMP_06','INF_07',15800),
('NF_6002','NetflixSocial','2026-06-08T11:30:00','image','Character posters are here #fanart',24500,20100,1800,210,290,350,900,1800,882400,883500,'CMP_06','INF_07',6400),
('SP_7001','SpotifySocial','2026-06-04T13:00:00','post','New playlist Friday #music #newmusic',22800,18600,1650,190,240,330,890,1300,510000,511200,'CMP_07','INF_08',5200),
('SP_7002','SpotifySocial','2026-06-09T13:00:00','reel','Artist spotlight this week #artist',19900,16300,1410,155,212,290,780,900,511200,512050,'CMP_07','INF_08',3900),
('IG_1004','Instagram','2026-06-07T20:45:00','reel','Weekend challenge starts now #challenge',14600,11800,1120,120,166,244,430,700,120800,121260,'CMP_08','INF_02',2100),
('YT_2003','YouTube','2026-06-10T18:00:00','video','Customer stories compilation #success',33400,27800,1900,260,350,420,1120,2600,306740,307580,'CMP_08','INF_03',7600),
('LI_3003','LinkedIn','2026-06-10T09:30:00','post','Hiring: data analyst role open #jobs',6900,5600,320,48,30,22,170,0,45510,45600,'CMP_09','INF_04',0),
('X_4004','X','2026-06-10T22:00:00','post','Hot take: simplicity wins product design #ux',11800,9700,610,134,142,55,410,200,89810,89970,'CMP_09','INF_05',700);

;WITH d AS (
    SELECT DISTINCT
        CONVERT(INT, FORMAT(CAST(post_datetime AS DATE), 'yyyyMMdd')) AS date_id,
        CAST(post_datetime AS DATE) AS [date]
    FROM #stg_social
)
MERGE dbo.dim_date AS tgt
USING (
    SELECT
        date_id,
        [date],
        DATEPART(DAY, [date]) AS [day],
        DATEPART(ISO_WEEK, [date]) AS [week],
        DATEPART(MONTH, [date]) AS [month],
        DATEPART(QUARTER, [date]) AS [quarter],
        DATEPART(YEAR, [date]) AS [year],
        DATENAME(WEEKDAY, [date]) AS day_name,
        DATENAME(MONTH, [date]) AS month_name
    FROM d
) AS src
ON tgt.date_id = src.date_id
WHEN NOT MATCHED THEN
    INSERT (date_id, [date], [day], [week], [month], [quarter], [year], day_name, month_name)
    VALUES (src.date_id, src.[date], src.[day], src.[week], src.[month], src.[quarter], src.[year], src.day_name, src.month_name);

MERGE dbo.dim_platform AS tgt
USING (SELECT DISTINCT platform FROM #stg_social) AS src
ON tgt.platform_name = src.platform
WHEN NOT MATCHED THEN
    INSERT (platform_name) VALUES (src.platform);

MERGE dbo.dim_content AS tgt
USING (
    SELECT DISTINCT
        content_type,
        NULL AS topic,
        (LEN(caption_text) - LEN(REPLACE(caption_text, '#', ''))) AS hashtag_count,
        LEN(ISNULL(caption_text, '')) AS caption_length
    FROM #stg_social
) AS src
ON tgt.content_type = src.content_type
AND ISNULL(tgt.hashtag_count, -1) = ISNULL(src.hashtag_count, -1)
AND ISNULL(tgt.caption_length, -1) = ISNULL(src.caption_length, -1)
WHEN NOT MATCHED THEN
    INSERT (content_type, topic, hashtag_count, caption_length)
    VALUES (src.content_type, src.topic, src.hashtag_count, src.caption_length);

MERGE dbo.dim_campaign AS tgt
USING (
    SELECT DISTINCT
        campaign_id,
        campaign_id AS campaign_name,
        'Engagement' AS objective,
        NULL AS budget,
        NULL AS start_date,
        NULL AS end_date
    FROM #stg_social
    WHERE campaign_id IS NOT NULL
) AS src
ON tgt.campaign_id = src.campaign_id
WHEN NOT MATCHED THEN
    INSERT (campaign_id, campaign_name, objective, budget, start_date, end_date)
    VALUES (src.campaign_id, src.campaign_name, src.objective, src.budget, src.start_date, src.end_date);

MERGE dbo.dim_influencer AS tgt
USING (
    SELECT DISTINCT
        influencer_id,
        influencer_id AS influencer_name,
        'General' AS category,
        'Mid' AS tier
    FROM #stg_social
    WHERE influencer_id IS NOT NULL
) AS src
ON tgt.influencer_id = src.influencer_id
WHEN NOT MATCHED THEN
    INSERT (influencer_id, influencer_name, category, tier)
    VALUES (src.influencer_id, src.influencer_name, src.category, src.tier);

INSERT INTO dbo.fact_engagement (
    post_id, date_id, platform_id, content_id, campaign_id, influencer_id,
    impressions, reach, likes, comments, shares, saves, clicks,
    followers_before, followers_after, spend, revenue,
    sentiment_score, sentiment_label, predicted_engagement, is_campaign_success
)
SELECT
    s.post_id,
    CONVERT(INT, FORMAT(CAST(s.post_datetime AS DATE), 'yyyyMMdd')) AS date_id,
    p.platform_id,
    c.content_id,
    s.campaign_id,
    s.influencer_id,
    s.impressions, s.reach, s.likes, s.comments, s.shares, s.saves, s.clicks,
    s.followers_before, s.followers_after, s.spend, s.revenue,
    NULL AS sentiment_score,
    NULL AS sentiment_label,
    NULL AS predicted_engagement,
    CASE
        WHEN s.reach > 0 AND CAST((s.likes + s.comments + s.shares + s.saves) AS DECIMAL(18,6)) / s.reach >= 0.08 THEN 1
        ELSE 0
    END AS is_campaign_success
FROM #stg_social s
JOIN dbo.dim_platform p
    ON p.platform_name = s.platform
JOIN dbo.dim_content c
    ON c.content_type = s.content_type
    AND ISNULL(c.hashtag_count, -1) = ISNULL((LEN(s.caption_text) - LEN(REPLACE(s.caption_text, '#', ''))), -1)
    AND ISNULL(c.caption_length, -1) = ISNULL(LEN(ISNULL(s.caption_text, '')), -1)
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.fact_engagement f
    WHERE f.post_id = s.post_id
      AND f.platform_id = p.platform_id
      AND f.date_id = CONVERT(INT, FORMAT(CAST(s.post_datetime AS DATE), 'yyyyMMdd'))
);

DROP TABLE #stg_social;

