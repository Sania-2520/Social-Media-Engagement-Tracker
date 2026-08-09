# Power BI Relationship Mapping (Ready to Implement)

Use this mapping when building the model in Power BI.

## A) If You Import `social_engagement_predictions.csv` as a single table
You can start with one-table mode for quick demo.

- Table: `FactEngagement` (from `social_engagement_predictions.csv`)
- No relationships needed initially
- Add Date table and relate:
  - `DimDate[Date] (1)` -> `FactEngagement[post_date] (*)`  

> For production-quality design, use the star schema below.

---

## B) Recommended Star Schema Mapping

## 1. Tables

### Fact Table
- `FactEngagement`
  - Grain: one row per `post_id + platform + post_datetime`
  - Metrics: impressions, reach, likes, comments, shares, saves, clicks, spend, revenue, sentiment_score, predicted_engagement

### Dimension Tables
- `DimDate`
- `DimPlatform`
- `DimContent`
- `DimCampaign`
- `DimInfluencer`

---

## 2. Relationship Keys

| From Table | From Column | To Table | To Column | Cardinality | Filter Direction |
|---|---|---|---|---|---|
| FactEngagement | date_id | DimDate | date_id | Many-to-One (*:1) | Single |
| FactEngagement | platform_id | DimPlatform | platform_id | Many-to-One (*:1) | Single |
| FactEngagement | content_id | DimContent | content_id | Many-to-One (*:1) | Single |
| FactEngagement | campaign_id | DimCampaign | campaign_id | Many-to-One (*:1) | Single |
| FactEngagement | influencer_id | DimInfluencer | influencer_id | Many-to-One (*:1) | Single |

---

## 3. Date Table (Required DAX)
Create a proper date table in Power BI:

```DAX
DimDate =
ADDCOLUMNS(
    CALENDAR(DATE(2024,1,1), DATE(2030,12,31)),
    "date_id", YEAR([Date])*10000 + MONTH([Date])*100 + DAY([Date]),
    "Year", YEAR([Date]),
    "MonthNo", MONTH([Date]),
    "Month", FORMAT([Date], "MMM"),
    "Quarter", "Q" & FORMAT([Date], "Q"),
    "Weekday", FORMAT([Date], "DDD")
)
```

Then mark as Date table on `DimDate[Date]`.

---

## 4. Data Type Rules

| Column Type | Example Columns | Power BI Type |
|---|---|---|
| Whole Number | impressions, likes, comments | Whole Number |
| Decimal Number | spend, revenue, sentiment_score | Decimal Number |
| Text | platform_name, campaign_name | Text |
| Date/Time | post_datetime | Date/Time |
| Date Key | date_id | Whole Number |

---

## 5. Model Settings Checklist

- Hide foreign keys from report view
- Keep relationships single direction
- Disable Auto Date/Time (recommended for performance)
- Put measures in dedicated measure table
- Sort month name by month number

---

## 6. Validation Checklist

- [ ] Every fact row has valid dimension keys
- [ ] No duplicate primary keys in dimensions
- [ ] DAX measures return expected totals
- [ ] Slicers (date/platform/campaign) filter all visuals correctly
- [ ] Drill-through works for Post Detail and Campaign Detail pages

