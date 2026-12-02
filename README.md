# Bangalore Restaurant Market Analytics

An end-to-end data analytics portfolio project exploring Bangalore's restaurant market using Python, SQL, and Power BI.

![Dashboard Preview](images/dashboard_preview.png)

> Update the image path above if your dashboard screenshot has a different filename.

## Project Overview

This project analyses restaurant-level data from Bangalore to explore restaurant distribution by location, ratings, pricing, cuisine information, and online-ordering availability.

**Business question:** What can restaurant-level data suggest to someone considering opening a restaurant in Bangalore, particularly about location, cuisine, pricing, and online-ordering strategy?

The findings are exploratory. They can help shortlist areas and questions for further research, but they do not establish actual customer demand or business profitability.

## Business Questions

- Which Bangalore locations have the highest concentration of restaurants?
- Which locations have relatively high average ratings?
- How do ratings and customer votes vary across price bands?
- Which cuisine categories or cuisine combinations appear most frequently?
- How common is online ordering, and how does it vary by location?
- What differences appear across Church Street, St. Marks Road, and Koramangala 4th Block?

## Tools & Technologies

- **Python** — data cleaning and preparation
- **SQL / MySQL** — querying, aggregation, and business analysis
- **Power BI** — KPI cards and data visualisations
- **Excel** — supporting data inspection and analysis

## Dataset

The Bangalore restaurant dataset includes fields such as restaurant name and location, cuisine information, rating, vote count, approximate cost for two people, online-ordering availability, and table-booking availability.

The cleaned Power BI dataset contains **12,481 unique restaurant records**.

## Repository Structure

```text
Bangalore-Restaurant-Analytics/
├── dashboard/
│   └── Bangalore_Restaurant_Analytics.pbix
├── dataset/
│   └── cleaned/
│       ├── unique_restaurants.csv
│       ├── restaurants_cleaned.csv
│       └── cuisine_analysis.csv
├── images/
│   └── dashboard_preview.png
├── sql/
│   └── Bangalore_Restaurant_Analytics_SQL.sql
└── README.md
```

Adjust the filenames above to match the files you actually include in the repository.

## Power BI Dashboard

The report includes:

- Total restaurants
- Average restaurant rating
- Restaurants offering online ordering
- Average cost for two
- Restaurant concentration by location
- Highest-rated locations
- Median restaurant cost by location
- Online-ordering availability
- Restaurant cost versus rating by location
- Restaurant distribution by price band

Open the `.pbix` file using Power BI Desktop.

## Key Findings

The following figures were calculated during the project analysis:

- **12,481** unique restaurants in the cleaned dataset.
- **52.9%** of restaurants offer online ordering.
- **6,597** restaurants offer online ordering; **5,884** do not.
- Average restaurant rating is approximately **3.63**.
- Average cost for two is approximately **₹487.29**.

### Selected location comparison

| Location | Restaurants | Average rating | Average votes | Average cost for two | Online ordering |
|---|---:|---:|---:|---:|---:|
| St. Marks Road | 35 | 3.93 | 606 | ₹754 | 37.14% |
| Church Street | 57 | 3.90 | 847 | ₹762 | 54.39% |
| Koramangala 4th Block | 133 | 3.83 | 455 | ₹594 | 51.13% |

### Initial interpretation

- **Church Street** combines relatively high ratings and votes with a higher online-ordering share among these three shortlisted locations.
- **Koramangala 4th Block** has more restaurants and a lower average cost for two than the other two shortlisted locations.
- **St. Marks Road** has the highest average rating in this comparison, alongside a lower online-ordering share.

These are descriptive comparisons, not proof that one location will be more profitable than another.

## Business Recommendations to Investigate

1. Shortlist locations using restaurant concentration, ratings, votes, and cost together rather than relying on a single metric.
2. Validate the target cuisine and price point with customer research before making an investment decision.
3. Treat online ordering as a channel worth evaluating; the dataset shows availability, not order volume or revenue.
4. Research rent, competition, footfall, delivery coverage, operating costs, and customer demographics before selecting a site.

## Limitations

- The dataset is observational and may not represent the entire current Bangalore restaurant market.
- Ratings and votes are platform indicators, not direct measures of sales or customer demand.
- The dataset does not provide actual revenue, profit, rent, order volume, operating costs, or customer demographics.
- Cuisine fields may contain multiple cuisines in one record; cuisine counts depend on how those values are cleaned and grouped.
- Findings should be treated as exploratory insights and hypotheses for further validation.

## How to Use

1. Clone or download this repository.
2. Open `dashboard/Bangalore_Restaurant_Analytics.pbix` with Power BI Desktop.
3. If Power BI asks for data sources, update the file paths to the CSV files in `dataset/cleaned/`.
4. Open the SQL script in MySQL Workbench and confirm the database and table names match your local setup.

## Author

**Sathvik Reddy**  
Aspiring Data Analyst
