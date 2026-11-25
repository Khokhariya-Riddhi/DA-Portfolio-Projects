create database marketing_campaign;
use marketing_campaign;


create table marketing_raw(
	campaign varchar(20),
	date date,
	city varchar(30),
	latitude decimal(9,6),
  	longitude decimal(9,6),
  	channel varchar(20),
  	device varchar(20),
  	ad varchar(20),
  	impressions decimal(15,4),
  	ctr decimal(15,4),
  	clicks decimal(15,4),
  	daily_average_cpc decimal(15,4),
  	spend_gbp decimal(15,4),
  	conversions int,
  	conversion_value_gbp decimal(15,4),
  	likes decimal(15,4),
  	shares decimal(15,4),
  	comments decimal(15,4)
);

-- 1. Check: does the row count matches CSV row count?
select count(*) from marketing_raw;

-- 2. Create clean table 
create table marketing_clean as 
select distinct
TRIM(campaign) as campaign,date,TRIM(city)as city,latitude,longitude,TRIM(channel) AS channel, TRIM(device) AS device, TRIM(ad) AS ad,
    impressions, ctr, clicks, daily_average_cpc, spend_gbp,
    conversions, conversion_value_gbp, likes, shares, comments
from marketing_raw; 

-- 3. Check for duplicates
SELECT campaign, date, city, channel, device, ad, COUNT(*) AS cnt
FROM marketing_clean
GROUP BY campaign, date, city, channel, device, ad
HAVING cnt > 1;


-- 4. Check for NULL and blank values
select 
SUM(campaign is null or campaign ='')as campaign_missing,
SUM(date is null) as date_missing,
SUM(city is null or city='')as city_missing,
SUM(clicks is null) as clicks_missing,
SUM(impressions is null) as impressions_missing,
SUM(spend_gbp is null) as spend_missing
from marketing_clean;

-- 5. Check spelling case in categorical columns 
select distinct campaign from marketing_clean;
select distinct city from marketing_clean;
select distinct channel from marketing_clean;
select distinct device from marketing_clean;
select distinct ad from marketing_clean;

-- 6. Check for negative values in numerical columns
select * 
from marketing_clean 
where spend_gbp < 0 OR impressions < 0 OR clicks < 0 OR conversions < 0 OR 
conversion_value_gbp < 0 OR likes < 0 OR shares < 0 OR comments < 0;

-- 7. Check Logical consistency 
select * from marketing_clean where clicks > impressions ;
select * from marketing_clean where clicks = 0 and conversions > 0;
select * from marketing_clean where conversions = 0 and conversion_value_gbp > 0 ;
select * from marketing_clean where spend_gbp > 0 and impressions = 0  ;


-- 8. Check stored ctr match clicks/impressions?
select
ctr,(clicks/impressions*100) as ctr_org  
from marketing_clean;

-- 9. Range check 
select min(date),max(date) from marketing_clean;

-- 10. Check Outlier 
select 
MIN(spend_gbp),AVG(spend_gbp),MAX(spend_gbp),
MIN(impressions),AVG(impressions),MAX(impressions)
from marketing_clean  ;

-- 11.
select count(*) from marketing_clean
where ABS(spend_gbp - clicks * daily_average_cpc) > 0.05;

-- 12. season check
select campaign,MIN(date),MAX(date),COUNT(*)
from marketing_clean group by campaign;

-- 13. Check: does the marketing_clean row count matches CSV row count?
select count(*) from marketing_clean;

-- 14. conversion consistency check
select
  SUM(conversions = 0 AND conversion_value_gbp > 0)                as value_no_conv,
  SUM(conversions = 0 AND conversion_value_gbp > 0 AND clicks > 0) as value_no_conv_with_clicks,
  SUM(conversions = 0 AND conversion_value_gbp = 0)                as normal_zero_rows,
  SUM(conversions = 0 AND conversion_value_gbp > 0 AND clicks = 0) as value_no_conv_with_no_clicks
from marketing_clean;
 
-- 15. CPA check 
-- CPA using all rows
select SUM(spend_gbp) / NULLIF(SUM(conversions), 0) as cpa_all
from marketing_clean;

-- CPA excluding the 396 inconsistent rows
select SUM(spend_gbp) / NULLIF(SUM(conversions), 0) as cpa_consistent
from marketing_clean
where not (conversions = 0 AND conversion_value_gbp > 0);


-- add flag column 
alter table marketing_clean add column conv_flag varchar(20);
update marketing_clean SET conv_flag = case when conversions = 0 AND conversion_value_gbp > 0 THEN 'value_without_conv' ELSE 'ok' END;