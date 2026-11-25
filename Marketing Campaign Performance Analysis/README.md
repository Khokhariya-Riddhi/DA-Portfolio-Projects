# Marketing Campaign Performance Analysis

An end-to-end analysis of a UK multi-channel digital marketing campaign using SQL and Microsoft Power BI, investigating how spend, revenue and efficiency vary across channels, seasons, cities, devices and ad types.

The analysis covers 9,900 daily campaign records (March to November 2023) and examines return on ad spend (ROAS), cost efficiency, engagement, and wasted budget to identify where marketing spend works hardest and where it does not.


## Executive Summary
The campaign spent **£163.25K** and generated **£1.73M** in revenue (ROAS 10.61). Channel was the strongest observed separator of return in the dataset.

Pinterest delivered a ROAS of 22.5 on only 17% of spend, while Facebook took 44% of spend but produced only 24% of revenue (ROAS 5.8). At city level, Birmingham was the most efficient (ROAS 13.9, CPA £3.09), while London took 41% of spend with the lowest ROAS (8.0).

Spend more than doubled from August to September, but revenue grew by only about half, making September the lowest-ROAS month.

These findings describe patterns observed in the available data and do not establish that any single factor causes the differences in performance.


## Business Problem
Marketing budgets are spread across channels, cities, devices and ad formats. Understanding where each pound earns the most (and the least) helps identify where budget could be reallocated.

This project investigates:

- Which channels, cities, devices and ad types deliver the best return on ad spend?
- Where is budget being over-spent relative to the revenue it earns?
- How did spend, revenue and ROAS change month by month and season by season?
- Does higher engagement (likes, shares, comments) go with higher revenue?
- Where is spend wasted on records with no revenue?


## Key Business Questions
### 1. What are the overall campaign KPIs?
Total spend, revenue, CTR, CPC, CPA and ROAS for the whole campaign period.

### 2. Which dimensions drive differences in return?
The analysis compares ROAS and efficiency across:

- Channel (Facebook, Instagram, Pinterest)
- Season (Spring, Summer, Fall)
- City (London, Birmingham, Manchester)
- Device (Desktop, Mobile)
- Ad type (Collection, Discount)

### 3. Which combinations show different patterns?
- Channel × season (and whether the season gap is caused by channel mix)
- Channel × device

### 4. How did performance change over time?
Monthly spend, revenue and ROAS, including peaks and declines.

### 5. Does engagement translate into revenue?
Engagement rate by channel compared with total revenue.

### 6. Where is spend wasted, and what are the best and worst days?
Rows with spend but zero conversion value, plus the top and bottom 10 ROAS records (minimum £10 spend).


## Dataset
- **Source**: [Marketing Campaign Analysis Dataset — DataDNA](https://datadna.onyxdata.co.uk/playground/2024-05-marketing-campaign-analysis/)
- **Records**: 9,900 daily campaign records
- **Period**: March to November 2023 (Spring, Summer and Fall campaigns)
- **Granularity**: one row per campaign, date, city, channel, device and ad
- **Data preparation**: Loaded into MySQL, cleaned and validated with SQL

The Data/ folder contains three files:

| File | Description |
|---|---|
| `marketing_original.xlsx` | Original workbook, kept for reference with dictionary sheet |
| `marketing_raw.csv` | Raw data loaded into the `marketing_raw` table in MySQL |
| `marketing_clean.csv` | Cleaned data (with `conv_flag`) used for analysis and Power BI |

### Key Fields
| Field | Description |
|---|---|
| `campaign` | Season campaign (Spring, Summer, Fall) |
| `date` | Date of the record |
| `city` | London, Birmingham or Manchester |
| `channel` | Facebook, Instagram or Pinterest |
| `device` | Desktop or Mobile |
| `ad` | Collection or Discount |
| `impressions` | Number of ad impressions |
| `clicks` | Number of clicks |
| `ctr` | Click-through rate |
| `daily_average_cpc` | Average cost per click for the day |
| `spend_gbp` | Ad spend in GBP |
| `conversions` | Number of conversions |
| `conversion_value_gbp` | Revenue from conversions (GBP) |
| `likes`, `shares`, `comments` | Engagement metrics |
| `conv_flag` | `value_without_conv` or `ok` (added during cleaning) |


## Data Quality & Cleaning
Before analysis, the data was checked for duplicates, missing values, inconsistent text, negative values, logical errors and outliers.

### Checks performed
- Row count matched between the CSV and the database table
- Duplicates (using `DISTINCT`) and NULL or blank values
- Spelling and case consistency in text columns (trimmed with `TRIM`)
- Negative values in numeric columns
- Logical consistency (clicks greater than impressions, spend with zero impressions)
- Stored CTR vs clicks ÷ impressions, and spend vs clicks × CPC
- Date range, season boundaries and outliers

No duplicates, NULL or blank values, negative values, clicks above impressions, or spend vs clicks × CPC mismatches were found. The only issue identified was Issue 1 below.

### Issue 1 — Conversion value without conversions

#### What was found
- **396 rows** had `conversion_value_gbp > 0` but `conversions = 0`.

#### Why this is a problem
Revenue should not exist without a conversion. The dataset does not explain whether this is a tracking delay, an attribution effect or a data-entry issue.

#### Cleaning Treatment
The rows were **kept and flagged**, not deleted. A `conv_flag` column was added (`value_without_conv` or `ok`).

#### Impact check
| Metric | All rows | Excluding flagged rows |
|---|---:|---:|
| CPA | £4.06 | £3.91 |

The difference is about 3.5%, which is small and does not change any finding. ROAS is not affected because both revenue and spend are counted.


## Analytical Approach
### 1. Data Preparation
- Loaded raw data into MySQL and created a cleaned table
- Validated data quality and flagged inconsistent rows

### 2. Overall KPI Analysis
Calculated total spend, revenue, clicks, impressions, conversions, CTR, CPC, CPA and ROAS.

### 3. Single-Dimension Analysis
Compared performance by channel, season, city, device and ad type.

### 4. Cross-Dimension Analysis
Tested channel × season and channel × device to check whether gaps are explained by channel mix.

### 5. Time-Series, Engagement and Waste Analysis
Examined monthly trends, engagement vs revenue, zero-revenue spend, and the best and worst ROAS records.


## Dashboard
The Power BI dashboard has three pages.

### 1. Overview
- KPI cards: Total Spend, Total Revenue, CTR, CPC, CPA, ROAS
- Monthly spend vs revenue trend
- ROAS by channel

### Dashboard Preview
![Overview Dashboard](images/overview.png)

### 2. Channel and Season Performance
- Spend share vs revenue share by channel
- Channel performance by season (spend, spend share, ROAS)
- ROAS by channel and device
- ROAS and CPA by city
- Spend, Revenue & ROAS by Season
- Device engagement and efficiency (clicks, CTR, CPC, ROAS)

### Dashboard Preview
![Channel and Season Dashboard](images/channel-season.png)

### 3. Audience and Ads Performance
- ROAS and share of spend by city
- Engagement rate by channel
- CTR and ROAS by ad type
- Wasted spend on zero-ROAS ads
- Highest ROAS records

### Dashboard Preview
![Audience and Ads Dashboard](images/audience-ads.png)


## Key Findings
### Overall Campaign

| Metric | Result |
|---|---:|
| Total spend | £163.25K |
| Total revenue | £1.73M |
| CTR | 1.24% |
| CPC | £0.90 |
| CPA | £4.06 |
| ROAS | 10.61 |

### Major Observations

- **Pinterest had the highest ROAS (22.5)** on only 17% of spend, earning 37% of revenue.
- **Facebook had the lowest ROAS (5.8)**, taking 44% of spend for 24% of revenue.
- **Fall had the lowest ROAS (9.44)** and took about half of the budget, while **Summer had the highest (14.09)** on the smallest spend. Spend mix was stable across seasons, so the gap is not caused by channel mix.
- **Spend more than doubled from August to September**, but revenue grew only about 50%, making September the lowest-ROAS month (8.73).
- **Birmingham had the best city performance** (ROAS 13.9, CPA £3.09) on 24% of spend, while **London had the lowest** (ROAS 8.0, CPA £5.10) on 41% of spend.
- **Desktop earned more per £1 than Mobile** (ROAS 11.01 vs 10.15). Mobile drove more clicks at a lower CPC (£0.83 vs £0.97), but Desktop had the higher CTR (1.53% vs 1.05%).
- **Discount ads had a higher ROAS than Collection ads** (11.79 vs 9.11), even though Collection had the higher CTR (1.34% vs 1.13%).
- **Instagram had the highest engagement rate (5.78%)**, while Pinterest had the lowest (5.15%) but the best ROAS. Higher engagement did not mean higher revenue.
- **Wasted spend was small:** 238 zero-revenue rows cost about £2,449 (about 1.5% of spend), and Pinterest Collection caused 45% of it.
- **The top ROAS records were small tests** (about £10 to £15 each) and should not be treated as proof of scalable results.


## Business Insights and Recommendations
- **Consider reallocating part of the Facebook budget** to Pinterest and Instagram, since Facebook takes 44% of spend for 24% of revenue.
- **Scale Pinterest gradually and monitor ROAS**, because returns at small spend may shrink as the budget grows.
- **Review London's budget**, as it takes the largest share of spend with the lowest return.
- **Rework Pinterest Collection ads in spring**, which produced most of the zero-revenue rows.
- **Investigate the September spend jump** and consider an efficiency target for future peak months.
- **Favour Discount ads when the goal is return**, and keep Collection ads for reach and clicks.
- **Do not use engagement alone to judge a channel**, since it did not track revenue in this dataset.
- These are observations from historical data, and any budget change should be tested before being applied at scale.


## Methodology
### KPI Definitions
| Metric | Formula |
|---|---|
| CTR | Clicks ÷ Impressions × 100 |
| CPC | Spend ÷ Clicks |
| CPA | Spend ÷ Conversions |
| ROAS | Conversion value ÷ Spend |
| Engagement rate | (Likes + Shares + Comments) ÷ Impressions × 100 |

All ratios are calculated from summed totals, not by averaging row-level ratios.

### Seasons
| Campaign | Months |
|---|---|
| Spring | March to May |
| Summer | June to August |
| Fall | September to November |

### Wasted Spend Definition
Rows where `spend_gbp > 0` and `conversion_value_gbp = 0`.

### Best and Worst ROAS Records
Grouped by date, channel, city and ad, and limited to groups with spend above £10, so that very small spends do not produce misleading extreme ROAS values.


## Tools & Technologies
- **MySQL / SQL**: data cleaning, validation and analysis
- **Microsoft Power BI**: interactive dashboard and visualization
- **DAX**: calculated measures
- **CSV / Excel**: source data formats


## Repository Structure
```text
Marketing Campaign Performance Analysis/
│
├── Data/
│   ├── marketing_original.xlsx
│   ├── marketing_raw.csv
│   └── marketing_clean.csv
├── SQL/
│   ├── 01_cleaning.sql
│   └── 02_analysis_queries.sql
├── PowerBi/
│   └── marketing_dashboard.pbix
├── images/
│   ├── overview.png
│   ├── channel-season.png
│   └── audience-ads.png
└── README.md
```


## How to Run
### SQL Analysis
1. Create the database `marketing_campaign` and run the `CREATE TABLE` statement at the top of `01_cleaning.sql`.
2. Import `Data/marketing_raw.csv` into the `marketing_raw` table.
3. Run the rest of `01_cleaning.sql` to create `marketing_clean` and the `conv_flag` column.
4. Run `02_analysis_queries.sql` to reproduce the findings.

### Power BI Dashboard
1. Open the `.pbix` file using Power BI Desktop.
2. Update the data source path to `marketing_clean.csv`.
3. Refresh the data if needed.
4. Use the slicers (Campaign, City, Device, Ads) to explore different segments.


## Limitations
- 396 rows have conversion value but zero conversions. They were kept and flagged, and excluding them changes CPA by about 3.5% (£4.06 to £3.91).
- Season and month overlap with changes in spend level, so the seasonal effect cannot be fully separated from the effect of budget size.
- The best ROAS records come from small spends (about £10 to £15) and do not prove that those combinations would scale.
- The data covers one year in three UK cities and may not represent other markets or periods.
- The analysis is observational and does not establish causation.
- No statistical significance testing or predictive modeling has been performed.


## Future Improvements
- Test whether differences between channels, cities and seasons are statistically significant.
- Add a `conv_flag` slicer in Power BI to compare results with and without the flagged rows.
- Analyze diminishing returns by comparing ROAS at different spend levels.
- Build a budget-allocation scenario showing the effect of moving spend between channels.
- Add drill-through pages for individual city, channel and ad combinations.
- Automate data-quality checks before each analysis.