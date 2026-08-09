-- AI-Powered Social Media Engagement Analytics Dashboard
-- Star schema for analytics + Power BI

IF OBJECT_ID('dbo.fact_engagement', 'U') IS NOT NULL DROP TABLE dbo.fact_engagement;
IF OBJECT_ID('dbo.dim_influencer', 'U') IS NOT NULL DROP TABLE dbo.dim_influencer;
IF OBJECT_ID('dbo.dim_campaign', 'U') IS NOT NULL DROP TABLE dbo.dim_campaign;
IF OBJECT_ID('dbo.dim_content', 'U') IS NOT NULL DROP TABLE dbo.dim_content;
IF OBJECT_ID('dbo.dim_platform', 'U') IS NOT NULL DROP TABLE dbo.dim_platform;
IF OBJECT_ID('dbo.dim_date', 'U') IS NOT NULL DROP TABLE dbo.dim_date;

CREATE TABLE dbo.dim_date (
    date_id         INT PRIMARY KEY,           -- yyyymmdd
    [date]          DATE NOT NULL,
    [day]           TINYINT NOT NULL,
    [week]          TINYINT NOT NULL,
    [month]         TINYINT NOT NULL,
    [quarter]       TINYINT NOT NULL,
    [year]          SMALLINT NOT NULL,
    day_name        VARCHAR(10) NOT NULL,
    month_name      VARCHAR(10) NOT NULL
);

CREATE TABLE dbo.dim_platform (
    platform_id     INT IDENTITY(1,1) PRIMARY KEY,
    platform_name   VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE dbo.dim_content (
    content_id      INT IDENTITY(1,1) PRIMARY KEY,
    content_type    VARCHAR(30) NOT NULL,      -- reel, video, image, short, post
    topic           VARCHAR(100) NULL,
    hashtag_count   INT NULL,
    caption_length  INT NULL
);

CREATE TABLE dbo.dim_campaign (
    campaign_id     VARCHAR(50) PRIMARY KEY,
    campaign_name   VARCHAR(150) NOT NULL,
    objective       VARCHAR(100) NULL,
    budget          DECIMAL(18,2) NULL,
    start_date      DATE NULL,
    end_date        DATE NULL
);

CREATE TABLE dbo.dim_influencer (
    influencer_id   VARCHAR(50) PRIMARY KEY,
    influencer_name VARCHAR(150) NOT NULL,
    category        VARCHAR(100) NULL,
    tier            VARCHAR(30) NULL
);

CREATE TABLE dbo.fact_engagement (
    fact_id              BIGINT IDENTITY(1,1) PRIMARY KEY,
    post_id              VARCHAR(100) NOT NULL,
    date_id              INT NOT NULL,
    platform_id          INT NOT NULL,
    content_id           INT NOT NULL,
    campaign_id          VARCHAR(50) NULL,
    influencer_id        VARCHAR(50) NULL,
    impressions          BIGINT NOT NULL DEFAULT 0,
    reach                BIGINT NOT NULL DEFAULT 0,
    likes                BIGINT NOT NULL DEFAULT 0,
    comments             BIGINT NOT NULL DEFAULT 0,
    shares               BIGINT NOT NULL DEFAULT 0,
    saves                BIGINT NOT NULL DEFAULT 0,
    clicks               BIGINT NOT NULL DEFAULT 0,
    followers_before     BIGINT NULL,
    followers_after      BIGINT NULL,
    spend                DECIMAL(18,2) NULL,
    revenue              DECIMAL(18,2) NULL,
    sentiment_score      DECIMAL(8,4) NULL,
    sentiment_label      VARCHAR(20) NULL,
    predicted_engagement DECIMAL(18,4) NULL,
    is_campaign_success  BIT NULL,
    created_at           DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    CONSTRAINT FK_fact_date FOREIGN KEY (date_id) REFERENCES dbo.dim_date(date_id),
    CONSTRAINT FK_fact_platform FOREIGN KEY (platform_id) REFERENCES dbo.dim_platform(platform_id),
    CONSTRAINT FK_fact_content FOREIGN KEY (content_id) REFERENCES dbo.dim_content(content_id),
    CONSTRAINT FK_fact_campaign FOREIGN KEY (campaign_id) REFERENCES dbo.dim_campaign(campaign_id),
    CONSTRAINT FK_fact_influencer FOREIGN KEY (influencer_id) REFERENCES dbo.dim_influencer(influencer_id)
);

CREATE INDEX IX_fact_date ON dbo.fact_engagement(date_id);
CREATE INDEX IX_fact_platform ON dbo.fact_engagement(platform_id);
CREATE INDEX IX_fact_campaign ON dbo.fact_engagement(campaign_id);
CREATE INDEX IX_fact_influencer ON dbo.fact_engagement(influencer_id);
CREATE UNIQUE INDEX UX_fact_post_platform_date ON dbo.fact_engagement(post_id, platform_id, date_id);

