use marketing_campaign;

-- 1.Overall Key KPIs 
-- What are the total spend, revenue, CTR, CPC, CPA and ROAS for the whole campaign period?
select 
ROUND(SUM(spend_gbp),2) as total_spend,
ROUND(SUM(conversion_value_gbp),2) as total_revenue,
SUM(clicks) as total_clicks,
SUM(impressions) as total_impressions,
SUM(conversions) as total_conversions,
ROUND(SUM(clicks)/SUM(impressions)*100,2) as ctr_pct,
ROUND(SUM(spend_gbp)/NULLIF(SUM(clicks),0),2) as cpc,
ROUND(SUM(spend_gbp)/NULLIF(SUM(conversions),0),2) as cpa,
ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
from marketing_clean;
-- Overall ROAS 10.61 , CTR 1.24% , CPC £0.9 ,CPA £4.06

-- 2. Which channel (Facebook, Instagram, Pinterest) gives the best return on ad spend, and which one wastes the most budget?
select
channel,ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
from marketing_clean
group by channel;
-- Pinterest has the highest ROAS, while Facebook has the lowest ROAS.
-- Facebook delivers the weakest return on advertising spend.

-- 3a. Which season (Spring, Summer, Fall) performed best, and did higher spend actually lead to higher revenue?
select
campaign,
ROUND(SUM(spend_gbp),2) as total_spend,
ROUND(SUM(conversion_value_gbp),2) as total_revenue,
ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
from marketing_clean
group by campaign
order by roas desc;
-- Summer performed best with highest ROAS (14.09), Fall has higher spend with  higher revenue but lowest ROAS (9.44)

-- 3b. Is the season gap caused by channel mix? (channel x season: ROAS and share of season spend)
select channel, campaign,
       ROUND(SUM(spend_gbp),2) AS spend,
       ROUND(SUM(spend_gbp) / SUM(SUM(spend_gbp)) OVER (PARTITION BY campaign) * 100, 1) AS pct_of_season_spend,
       ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
FROM marketing_clean
group by channel, campaign
order by campaign, roas desc;
-- Pinterest has the highest ROAS in every season (22-24).
-- Spend mix is stable across season (Facebook 42-45%, Instagram ~39%, Pinterest 16-19%). 
-- Instagram and Facebook perform better in Summer, so gap is not caused by channel mix. 

-- 4. Which city (London, Birmingham, Manchester) generates the highest ROAS and the lowest cost per conversion?
select
city,
ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas,
ROUND(SUM(spend_gbp)/NULLIF(SUM(conversions),0),2) as cpa
from marketing_clean
group by city
order by roas desc,cpa;
-- Birmingham generates the highest ROAS and the lowest cost per conversion(CPA)

-- 5. Do Desktop or Mobile users click more, cost less per click, and bring in more revenue per pound spent?
select
device,
SUM(clicks) as total_clicks,
ROUND(SUM(clicks)/SUM(impressions)*100,2) as ctr_pct,
ROUND(SUM(spend_gbp)/NULLIF(SUM(clicks),0),2) as cpc,
ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
from marketing_clean
group by device
order by cpc;
-- Mobile users clicks more with less cost per clicks while Desktop bring in more revenue per pound spent

-- 6. Does the Collection ad or the Discount ad deliver better CTR and ROAS?
select
ad,
ROUND(SUM(clicks)/SUM(impressions)*100,2) as ctr_pct,
ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
from marketing_clean
group by ad;
-- Discount ad deliver better ROAS but CTR is less compare to Collection ad

-- 7. Which channel and device pairing (for example, Facebook on Desktop) gives the highest ROAS, and which should be cut or reduced?
select
channel,device,
ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
from marketing_clean
group by channel,device
order by roas desc;
-- Pinterest performs best across both devices.
-- Facebook has the lowest ROAS and should be investigated for possible budget reallocation.

-- 8. How do spend, revenue and ROAS change month by month, and is there a peak or a decline?
select
MONTH(date)as month,
ROUND(SUM(spend_gbp),2) as total_spend,
ROUND(SUM(conversion_value_gbp),2) as total_revenue,
ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
from marketing_clean
group by month
order by month;
-- September has peak in spend and the lowest ROAS (8.73) 
-- total revenue  stays flat at about £160k to £170k from March to August, then rises to £236k to £259k from September to November.

-- 9. Which channel earns the most likes, shares and comments relative to impressions, and does high engagement go with high revenue?
select
channel,sum(likes)as total_likes,sum(shares)as total_share,sum(comments) as total_comments,
ROUND((sum(likes) + sum(shares) + sum(comments))/NULLIF(SUM(impressions),0)*100,2) as engagement_rate_pct,
ROUND(SUM(conversion_value_gbp),2) as total_revenue
from marketing_clean
group by channel
order by engagement_rate_pct desc;
-- Instagram has the highest engagement rate (5.78%).
-- Pinterest has the lowest engagement rate (5.15%), but generates the second-highest revenue.
-- Higher engagement does not necessarily mean higher revenue.

-- 10a. Which 10 days had the highest ROAS (spend > £10), and what do they have in common (channel, city, ad type)?
select
date,channel,city,ad,
ROUND(SUM(spend_gbp),2) as spend,
ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
from marketing_clean
group by date,channel,city,ad
having SUM(spend_gbp) >10
order by roas desc limit 10;
-- 8 of 10 are Discount ads, 7 are Pinterest and 3 are Instagram (no Facebook).
-- Birmingham (5) and Manchester (4) are lead cities ; Fall(6) and Spring(4) are lead seasons/campaigns 

-- 10b. Which 10 days had the lowest ROAS (spend > £10), and what do they have in common (channel, city, ad type)?
select
date,channel,city,ad,
ROUND(SUM(spend_gbp),2) as spend,
ROUND(SUM(conversion_value_gbp)/NULLIF(SUM(spend_gbp),0),2) as roas
from marketing_clean
group by date,channel,city,ad
having SUM(spend_gbp) >10
order by roas asc limit 10;
-- All 10 shown are Pinterest Collection in Spring (March-May),  mostly in London (6) with ROAS 0.00
-- 19 combinations are tied at ROAS 0.00, so these 10 are only a sample of them.

-- 11. Where is spend wasted? (rows with spend but zero conversion value)
select channel, ad, count(*) as zero_roas_rows, round(sum(spend_gbp),2) as wasted_spend
from marketing_clean
where conversion_value_gbp = 0 and spend_gbp > 0
group by channel, ad
order by zero_roas_rows desc;
-- 238 zero-revenue rows, £2,449 spent with no revenue (about 1.5% of total spend).
-- Collection ads has most zero-revenue rows (204 out of 238).
-- Pinterest Collection has the most zero-revenue rows (120), even though Pinterest has the highest overall ROAS.
