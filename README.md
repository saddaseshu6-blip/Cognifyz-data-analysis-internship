# Zomato Restaurant Data Analysis

An end-to-end analysis of a restaurant dataset covering **9,551 restaurants across 15 countries and 141 cities**, completed during my Data Analysis Internship at **Cognifyz IT Solutions Pvt. Ltd.**

The same analysis was done in **Python, R and SQL**, so results could be cross-checked across tools. The work also includes Excel pivot tables and Power BI / Tableau dashboards (see the presentation).

---

## Business Problem

A restaurant-discovery and review platform collects a lot of raw data, but raw data alone does not help a business decide anything. This project turns it into clear answers to questions such as:

- Where are restaurants concentrated, and which countries and cities are under-represented?
- Which cuisines are most common, and which are rated highest?
- How do customers rate restaurants, and how much data is unrated?
- Is there a link between price, votes, online delivery, table booking and rating?

---

## Repository Contents

| File | Description |
|---|---|
| `zomato_analysis_python.ipynb` | Python notebook: data cleaning, feature engineering, KPIs, charts, sampling and z-test, export of the cleaned data |
| `zomato_analysis_r.R` | R script: cleaning, new columns, summaries and ggplot2 charts |
| `zomato_analysis_sql.sql` | SQL script: country lookup table, currency symbol and price bucket columns, joins and report queries |
| `zomato_dataset.xlsx` | Original restaurant dataset (9,551 rows, 21 columns) |
| `project_report.pdf` | Full written report with method, findings, recommendations and limitations |
| `zomato_project_presentation.pptx` | Short presentation summarising the project |

---

## Dataset

- **Size:** 9,551 rows and 21 columns, one row per restaurant
- **Identity:** Restaurant ID, Restaurant Name
- **Location:** Country Code, City, Address, Locality, Longitude, Latitude
- **Food and price:** Cuisines, Average Cost for two, Currency, Price range
- **Services:** Has Table booking, Has Online delivery, Is delivering now
- **Customer feedback:** Aggregate rating, Rating color, Rating text, Votes

---

## Tools and Libraries

| Tool | Used for |
|---|---|
| **Python** (pandas, numpy) | Data cleaning, feature creation, KPIs |
| **Python** (matplotlib, seaborn, plotly) | Charts and interactive visuals |
| **Python** (statsmodels) | Basic statistical testing |
| **R** (readxl, dplyr, tidyr, ggplot2, treemapify) | Cleaning, summaries, charts |
| **SQL (MySQL)** | Database design, joins, price buckets, report queries |
| **Excel** | Source data, pivot tables and charts |
| **Power BI / Tableau** | Dashboards |

---

## What I Did

1. **Loaded and explored** the data: structure, data types, summary statistics.
2. **Cleaned the data:** checked for duplicates (none found) and filled 9 missing values in `Cuisines` so no restaurant was lost.
3. **Created new columns:**
   - *Country Name* from the numeric country code
   - *Price Bucket* grouping average cost for two into bands (0-250, 251-500, and so on)
   - *Currency Symbol* for clearer reading
4. **Calculated KPIs:** total restaurants, countries, cities, unique cuisine combinations, total votes, average rating and median cost.
5. **Built visualisations:** bar charts, treemap, pie charts, histogram, box plot, scatter plot, violin plot and combined bar-line charts.
6. **Ran basic statistical checks:** sample vs population mean comparison and a z-test between price groups.
7. **Saved the cleaned dataset** for use in dashboards and further modelling.

---

## Key Findings

- **The market is heavily concentrated.** India has 8,652 of the 9,551 restaurants (90.6%), and New Delhi alone has 5,473 (57.3%).
- **North Indian is the most common cuisine** (936 restaurants), followed by North Indian + Chinese, Chinese and Fast Food.
- **Ratings are mostly middle of the road.** 39.1% of restaurants are rated "Average", only 3.2% are "Excellent", and 22.5% have no rating yet.
- **Services go with better ratings.** Restaurants with online delivery average 3.25 vs 2.47 without; with table booking, 3.44 vs 2.56.
- **Higher price range goes with higher rating,** from 2.0 (price range 1) to 3.8 (price range 4). Votes and rating have a moderate positive correlation (0.31).
- **International cuisines score highest** among cuisines with at least 20 restaurants: American (3.67), Italian (3.66), Mexican (3.64).
- **Top-rated cities** (20+ restaurants): London (4.54), Orlando (4.48), Bangalore (4.38). Toit and Truffles in Bangalore have the most votes.

---

## Business Recommendations

1. **Grow outside the Delhi region** to widen the platform's reach.
2. **Encourage online delivery and table booking.** Few restaurants offer them, and those that do are rated higher.
3. **Promote high-rated international cuisines** such as American, Italian and Mexican.
4. **Reduce the share of unrated restaurants** by prompting customers to leave reviews.
5. **Feature the most-voted restaurants** in campaigns and curated lists.

---

## Limitations

- The data is heavily India-focused, so country comparisons with very few restaurants (for example Canada with 4) are not reliable.
- Unrated restaurants are stored as rating 0, which pulls averages down (2.67 with unrated as 0 in R and Python; 2.89 in Excel where they count as 1).
- Average cost is in local currencies and has extreme values, so raw costs cannot be compared directly across countries.
- The Currency column labels the Philippines as "Botswana Pula", which looks like a labelling error in the source data.
- Relationships between features show association, not causation.

---

## How to Run

**Python notebook**
```bash
pip install pandas numpy matplotlib seaborn plotly statsmodels openpyxl jupyter
jupyter notebook zomato_analysis_python.ipynb
```

**R script**
```r
install.packages(c("readxl", "dplyr", "tidyr", "ggplot2", "treemapify"))
source("zomato_analysis_r.R")
```

**SQL script**
Import the dataset into a MySQL table named `restaurant_data`, then run `zomato_analysis_sql.sql`.

> Update the dataset file path inside each script to match where you saved `zomato_dataset.xlsx`.

---
-- https://github.com/saddaseshu6-blip/Cognifyz-data-analysis-internship/blob/main/Excel%20Dashboard%20image.png


## Author

**Sadda Seshu**
Data Analysis Intern, Cognifyz IT Solutions Pvt. Ltd. (Remote)

LinkedIn: *(https://www.linkedin.com/in/sadda-seshu-b45193376)*
