# Real Estate Business Intelligence & Market Analytics

An end-to-end exploratory analytics project that uses Python, SQL, and interactive visualisation to examine property listing data and identify pricing and distribution patterns.

> **Note:** This project uses a synthetic dataset created for learning and portfolio demonstration. The results should not be interpreted as actual real-estate market statistics.

## Project Overview

Real-estate businesses work with property attributes such as location, property type, size, configuration, and price. Analysing these attributes can help organise listing information and support data-driven exploration.

This project demonstrates a basic business intelligence workflow: data validation, KPI development, SQL-based analysis, and visual reporting.

## Business Objectives

The project explores the following business questions:

- How do average listed prices vary across cities?
- Which property types appear most frequently in the dataset?
- How does average price vary across BHK configurations?
- How do property size and listed price relate to each other?
- How do locality categories compare in terms of listed prices?
- How does listed price vary across metro-distance categories?

## Dataset Overview

| Metric | Value |
|---|---:|
| Total records | 2,000 |
| Total columns | 12 |
| Missing values after cleaning | 0 |
| Duplicate rows removed | 0 |

**Key attributes include:**
- Property ID and city
- Locality and property type
- BHK configuration
- Super area (sq. ft.)
- Listed price (INR lakhs)
- Distance to metro
- Furnishing status
- Parking spaces and amenities count
- Calculated price per sq. ft.

## Tools & Technologies

- **Python:** Data analysis and processing
- **Pandas:** Data cleaning and manipulation
- **SQL (DuckDB):** Analytical queries and aggregations
- **Plotly:** Interactive data visualisations and HTML dashboard
- **Power BI:** Optional instructions are provided to recreate visuals using the cleaned dataset; a completed Power BI dashboard is not included.

## Key Performance Indicators (KPIs)

The following descriptive KPIs were calculated from the synthetic dataset:

| KPI | Value |
|---|---:|
| Total Properties | 2,000 |
| Average Listed Price | ₹153.18 lakh |
| Average Property Area | 1,712.91 sq. ft. |
| Average Price per Sq. Ft. | ₹8,949.18 |

## Analysis Performed

1. **City-wise Analysis:** Compared average listed prices and property counts across cities.
2. **Property Type Analysis:** Examined the distribution and pricing of different property categories.
3. **BHK Analysis:** Compared average listed prices across BHK configurations.
4. **Locality Analysis:** Explored differences between locality categories.
5. **Metro Accessibility Analysis:** Compared listed prices across distance-to-metro bands.
6. **Area vs. Price Analysis:** Explored the relationship between property size and listed price.

## Project Workflow

1. Imported and inspected the property dataset.
2. Checked data quality, missing values, and duplicate records.
3. Cleaned and prepared the dataset using Pandas.
4. Created a calculated price-per-square-foot metric.
5. Used DuckDB SQL queries to perform aggregations and comparisons.
6. Calculated descriptive business KPIs.
7. Created visualisations and an interactive HTML dashboard.
8. Exported summary datasets for further analysis.

## Repository Structure

```text
real-estate-business-intelligence/
│
├── README.md
├── analysis.py
├── analysis_queries.sql
├── real_estate_analysis_clean.csv
├── city_summary.csv
├── property_type_summary.csv
├── bhk_summary.csv
├── data_dictionary.csv
├── dashboard.html
└── POWER_BI_STEPS.txt
```

## How to Run the Project

### 1. Clone the repository

```bash
git clone https://github.com/nippusingh/real-estate-business-intelligence.git
cd real-estate-business-intelligence
```

### 2. Install dependencies

```bash
pip install pandas matplotlib duckdb
```

### 3. Run the Python analysis

```bash
python analysis.py
```

### 4. View the dashboard

Open `dashboard.html` in a web browser.

**Note:** The Plotly dashboard uses a CDN, so an internet connection is required to load its interactive charts.

## Power BI (Optional)

The cleaned CSV can also be imported into Power BI Desktop to recreate the analysis.

Suggested visuals:
- KPI cards for total properties and average listed price.
- Bar chart for average price by city.
- Property count by property type.
- Average price by BHK configuration.
- Scatter chart for property area versus listed price.
- Slicers for city, property type, and furnishing status.

Refer to `POWER_BI_STEPS.txt` for instructions.

## Key Learnings

Through this project, I practised:

- Cleaning and validating structured datasets.
- Writing SQL queries for business-oriented analysis.
- Calculating and interpreting descriptive KPIs.
- Comparing categories using aggregations.
- Building data visualisations to communicate analytical results.
- Organising an analytics project into reproducible files.

## Limitations

- The dataset is synthetic and does not represent verified property listings.
- The analysis does not include actual customer enquiries, leads, transactions, conversions, or demand.
- The calculated KPIs describe only the generated sample.
- The results cannot establish actual market trends, customer preferences, or causal relationships.

## Author

**Nippu Singh**

B.Tech – Information Technology

GitHub: [@nippusingh](https://github.com/nippusingh)
