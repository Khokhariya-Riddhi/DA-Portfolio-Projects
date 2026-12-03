# Loan Approval Risk Analysis
An end-to-end data analysis project using Excel, MySQL and Power BI to investigate loan approval and rejection patterns across applicant and loan characteristics.

The analysis covers 4,269 loan applications and examines creditworthiness, income, loan characteristics, employment, education, financial ratios, and repayment burden to identify which factors are most strongly associated with rejection outcomes.

## Executive Summary
The analysis found that CIBIL score was the strongest observed separator of loan outcomes in the dataset.

Applicants in the Poor CIBIL band had an observed rejection rate of 89.64%, substantially higher than the other CIBIL bands. Fair, Good and Excellent CIBIL bands each had rejection rates below 1%. High loan-to-assets exposure showed a 62.75% rejection rate, but this band contains only 51 applications and the pattern reverses within the Poor CIBIL group, so it should be interpreted cautiously.

Other characteristics such as education, employment type, and income showed comparatively smaller differences from the overall rejection rate of 37.78%.

These findings represent patterns observed in the available dataset and do not establish that any individual factor causes loan rejection.

## Key Business Questions
Loan approval decisions involve multiple applicant and loan characteristics. Understanding which characteristics are associated with higher rejection rates can help identify risk segments and support more consistent lending analysis. 

1. What is the overall approval and rejection rate?

2. Which individual factors are associated with higher rejection rates?
(CIBIL band, loan size, loan term, income, loan-to-income, loan-to-assets, repayment burden, education, employment type, no. of dependents )

3. Do combinations of factors reveal different rejection patterns?
(Risk factor ranking, CIBIL band vs. income bracket, Poor CIBIL vs. loan size, Poor CIBIL vs. income bracket, Poor CIBIL vs. loan-to-assets)

4. Which applicant profiles show consistently high observed approval rates?
(minimum 30 applications, at least 90% approval)

5. Which Fair and Good CIBIL applicants were rejected despite having relatively stronger credit scores?


## Dataset
- **Source**: [Loan Approval Prediction Dataset — Kaggle](https://www.kaggle.com/datasets/architsharma01/loan-approval-prediction-dataset)
- **Records**: 4,269 loan applications
- **Data preparation**: Cleaned and transformed using Excel before importing into MySQL for analysis.

The Data/ folder contains two CSV files:

| File |    Description |
|--- |---|
|loan_approval_dataset.csv | Original dataset downloaded from Kaggle, before this project's cleaning changes.|
|loan_approval_cleaned.csv | Cleaned dataset used for the SQL analysis. The cleaning process replaced 28 values of residential_assets_value = -100000 with 0 in Excel.|

The original dataset is retained for reference. The cleaned dataset is used to create derived analytical columns in Excel and serves as the input for SQL analysis and the Power BI dashboard.

### Key Fields 
| Field	| Description |
|--- |---|
| `loan_id`  | Unique application identifier |
| `no_of_dependents` |	Number of dependents |
| `education` |	Graduate or Not Graduate |
| `self_employed` |	Employment status |
| `income_annum` |	Applicant annual income |
| `loan_amount` |	Requested loan amount |
| `loan_term` |	Loan term (unit not specified in the source; assumed to be years) |
| `cibil_score` |	Applicant CIBIL score |
| `residential_assets_value`, `commercial_assets_value`,`luxury_assets_value`, `bank_asset_value`| Asset values by category |
| `loan_status` |	Approved or Rejected |
| `total_assets` |	Total reported assets |
| `loan_to_income` |	Loan-to-income ratio |
| `loan_to_assets` |	Loan-to-assets ratio |
| `estimated_monthly_repayment` |Estimated monthly repayment |
| `emi_to_income` |	EMI as a proportion of income |
| `cibil_band`, `income_bracket`, `loan_size_bracket`, `loan_to_income_band`, `loan_to_assets_band` |	Derived analytical bands (see Methodology) |


## Data Quality & Cleaning

Before performing the analysis, the dataset was reviewed for invalid, inconsistent, and unexpected values.

### Negative Residential Asset Value

28 rows had `residential_assets_value` = `-100000`, which is not a logically valid asset value. No other asset column contained negative values. The dataset does not explain what -100000 represents (placeholder, encoding issue or entry error), so the values were replaced with `0` in Excel as a cleaning assumption. After cleaning, no negative asset values remain.

## Dashboard
The Power BI dashboard is divided into four analytical pages.
### 1. Overview
Provides a high-level summary of the portfolio:

- Total applications
- Approved applications
- Rejected applications
- Approval rate
- Rejection rate
- Average CIBIL score
- Approval vs. rejection distribution
- Rejection rate by CIBIL band
- Rejection rate by loan-to-assets band

### Dashboard Preview
![Overview Dashboard](images/overview.png)

### 2. Single-Factor Analysis
Compares observed rejection rates across individual characteristics:

- Loan term
- Loan size
- Repayment burden
- Education
- Income
- Loan-to-income
- Number of dependents
- Employment type

The purpose is to determine which individual variables meaningfully separate rejection outcomes and which show relatively small differences.

### Dashboard Preview
![Single-Factor Dashboard](images/single-factor.png)

### 3. Cross-Factor Analysis
Examines how multiple characteristics interact.

Key comparisons include:

- Risk factor ranking 
- CIBIL band vs. income bracket
- Poor CIBIL vs. loan size
- Poor CIBIL vs. income bracket
- Poor CIBIL vs. loan-to-assets

This helps move beyond isolated factor analysis and identify combinations associated with different observed rejection rates.

### Dashboard Preview
![Cross-Factor Dashboard](images/cross-factor.png)

### 4. High-Approval & Borderline Rejection Profiles

#### High-Approval Profiles

Applicant combinations with:
- At least 30 applications
- At least 90% observed approval rate

15 profiles met the high-approval rule, covering 2,442 applications at a 99.51% approval rate.

#### Borderline Rejections

Low-income applicants with Small loans and high loan-to-assets has 4 of the 7 borderline rejections (2 Good, 2 Fair).

All 7 Fair and Good CIBIL rejections fell in the High loan-to-assets band. Excellent CIBIL applicants had 6 further rejections, which are not included in this view.

### Dashboard Preview
![high-approval-borderline Dashboard](images/high-approval-borderline.png)

## Key Findings
### Overall Portfolio

| Metric | Result |
|---|---:|
| Total applications | 4,269 |
| Approved applications | 2,656 |
| Rejected applications | 1,613 |
| Approval rate | 62.22% |
| Rejection rate | 37.78% |

### Major Observations

- **Poor CIBIL: rejection rate 89.64%**, the strongest observed separator of loan outcomes in this dataset.
- **High Loan-to-Assets: rejection rate 62.75%**, but this band contains only 51 applications, and within Poor CIBIL the High band had the lowest rejection rate (79.17%), so this is not an independent driver.
- **Loan term had the widest spread after CIBIL band**: 10-year terms had highest rejection rate (47.48%), while 4-year (18.12%) and 2-year (22.03%) terms had the lowest.
- **Education and employment type** were close to the overall rate (Not Graduate 38.02%, Self-Employed 37.77%).
- **Low-income applicants had rejection rate of 35.86%**, which was lower than the overall rejection rate.
- **High Loan-to-Income applicants had a rejection rate of 33.37%**, so a higher ratio did not mean a higher rejection rate in this dataset.

## Business Insights

- **CIBIL score should receive greater attention during risk segmentation**, as the Poor CIBIL segment shows a substantially higher observed rejection rate than other CIBIL bands.

- **Loan-to-assets showed a higher rejection rate in the High band**, but the band is small (51 applications) and the relationship reverses within Poor CIBIL, so it needs further validation before being used for future comparison or decision-making.

- **Education and employment status show limited separation** in this dataset and should not be treated as major standalone rejection indicators.

- **High-approval profiles should be treated as observed historical patterns rather than guaranteed low-risk applicants.**


## Methodology

### CIBIL Bands
CIBIL scores were grouped into four categories:
- Poor
- Fair
- Good
- Excellent

| CIBIL Score | Band |
|---|---|
| `300–549` | Poor |
| `550–649` | Fair |
| `650–749` | Good |
| `750–900` | Excellent |

Rejection rates were calculated for each band to compare observed loan outcomes across different levels of creditworthiness.

### Repayment Burden
Repayment burden was derived from the `emi_to_income` ratio.

| EMI-to-Income Ratio | Repayment Burden |
|---|---|
| `< 0.20` | Low |
| `0.20 – 0.40 (inclusive)` | Medium |
| `> 0.40` | High |

### Loan-to-Income
The `loan_to_income` ratio was grouped into three analytical bands:

| Range | Band |
|---|---|
| `<= 2.00` | Low |
| `> 2.00 and <= 3.00` | Medium |
| `> 3.00` | High |

These ranges were created for analysis and should not be interpreted as industry-standard lending thresholds.

### Loan-to-Assets
The `loan_to_assets` ratio was grouped into three analytical bands:

| Range | Band |
|---|---|
| `<= 0.50` | Low |
| `> 0.50 and <= 0.90` | Medium |
| `> 0.90` | High |

### Income Brackets
The `income_annum` column was grouped into three analytical brackets:

| Annual Income | Bracket |
|---|---|
| `< 3,000,000` | Low |
| `>= 3,000,000 and < 7,000,000` | Medium |
| `>= 7,000,000` | High |

### Loan Size Brackets
The `loan_amount` column was grouped into three analytical brackets:

| Loan Amount | Loan Size |
|---|---|
| `< 10,000,000` | Small |
| `>= 10,000,000 and < 25,000,000` | Medium |
| `>= 25,000,000` | Large |

These ranges were created for this analysis and are not intended to represent formal lending standards.

### High-Approval Profile Definition
A profile was included in the high-approval analysis when:

- Total applications were at least **30**
- Observed approval rate was at least **90%**

The minimum application threshold was used to reduce the influence of very small groups that could produce misleadingly high approval rates.

## Tools & Technologies
- **Microsoft Excel** —  data cleaning, validation, derived columns
- **MySQL / SQL** — data exploration, segmentation, and rejection-rate analysis
- **Microsoft Power BI** — interactive dashboard and visualization
- **Power Query/DAX** — data transformation and calculated measures

## Repository Structure
```text
Loan Approval Risk Analysis/
│
├── .gitignore 
├── README.md
├── Data/
│   ├── loan_approval_cleaned.csv
│   └── loan_approval_dataset.csv
├── images/
│   ├── overview.png
│   ├── single-factor.png
│   ├── cross-factor.png
│   └── high-approval-borderline.png
├── loan_approval_risk_analysis.sql
└── loan_approval_risk_analysis.pbix
```

## How to Run

### SQL Analysis

1. In DBeaver, create the database `loan_project` (right-click Databases > Create New Database).
2. Run the `CREATE TABLE` statement at the top of `loan_approval_risk_analysis.sql`.
3. Import `Data/loan_approval_cleaned.csv` into the `loan_data` table (right-click the table > Import Data > CSV, and map the columns by name).
4. Run the analytical queries. The queries need MySQL 8.0 or newer.

The SQL syntax may require minor adjustments depending on the database environment.

### Power BI Dashboard

1. Open the `.pbix` file using Microsoft Power BI Desktop.
2. Update the data source path to the cleaned CSV and Refresh the data.
3. Navigate through the dashboard pages.
4. Use the available slicers to explore different applicant and loan segments.

## AI Assistance & Project Ownership

### Use of AI
AI tools supported me during the development of this first portfolio project. I used them as a learning aid and reviewer, and I take responsibility for being able to explain every part of the analysis.

### Areas where AI assistance was used

| Project stage | AI assistance |
|---|---|
| Business understanding | Brainstorming and refining business questions |
| SQL analysis | Understanding query logic, troubleshooting and exploring alternative approaches |
| Power BI | Exploring suitable DAX measures, understanding calculation logic and comparing visualization options |
| Dashboard design | Evaluating visual choices, layout and presentation alternatives |
| Review and validation | Cross-checking dashboard figures and README wording against the dataset, and identifying inconsistencies |
| Documentation | Improving clarity and structure |

**In this project:**

- I used AI to develop business questions, understand SQL logic, explore DAX measures, and compare dashboard and chart options.
- I worked with the data, checked calculations and results, and reviewed AI suggestions before using them. For example, I compared the loan-size bracket formula outputs across all 4,269 records to verify their accuracy.

### My responsibility
I reviewed AI suggestions before using them, checked calculations and results, and made the final decisions about the analysis and its presentation.

## Limitations
- The dataset does not contain an application date, so approval and rejection trends over time cannot be analyzed.

- The analysis is based on observed relationships and does not establish causation.

- The dataset may not represent the behavior of a real-world lending population.

- Some analytical thresholds and bands were manually defined for this project.

- The analysis is descriptive and should not be treated as a production credit-scoring or loan-approval model.

- No statistical significance testing has been performed.

- Some segments are small (the 51-application High loan-to-assets band, the 7 Fair and Good rejections), so their percentages are unstable.

- High-approval profiles represent historical patterns in the dataset and should not be interpreted as guaranteed low-risk applicants.

- Data-quality issues identified during validation were corrected before analysis, but the original dataset may contain additional undocumented issues.

- The large difference in rejection rates between CIBIL bands may be due to a score-based rule or the way the dataset was created. These results may not reflect actual lending patterns.

## Future Improvements
- Add application dates to enable approval and rejection trend analysis.
- Perform statistical significance testing to determine whether observed differences between groups are statistically meaningful.
- Develop a predictive model to estimate rejection probability for new applications.
- Create a reusable risk-scoring framework instead of relying only on manually defined factor rankings.
- Add confidence intervals for low-volume segments.
- Add drill-through functionality for individual loan applications.
- Implement automated data-quality checks before analysis.
- Compare model predictions with actual approval outcomes using appropriate evaluation metrics.