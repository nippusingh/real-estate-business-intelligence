# Real Estate Business Intelligence & Market Analytics

## Project overview
An exploratory business intelligence project using a **synthetic property listings dataset**. The project demonstrates data cleaning, KPI calculation, SQL analysis, visualisation, and dashboard communication.

## Dataset
- Rows after cleaning: 2,000
- Columns: 12
- Missing values after import: 0
- Duplicate rows removed: 0
- Main fields: city, locality type, property type, BHK, area, listed price, metro distance, furnishing, parking, amenities.
- **Important:** The dataset is synthetic. It does not contain verified real listings, customer enquiries, transactions, leads, conversions, or actual demand data. Do not describe its results as real market facts.

## Tools
- Python, Pandas
- SQL with DuckDB
- Plotly (interactive HTML dashboard)
- Power BI Desktop (optional: import the cleaned CSV to recreate visuals)

## Key KPIs
- Total properties: 2,000
- Average listed price: ₹153.18 lakh
- Average area: 1712.91 sq ft
- Average price per sq ft: ₹8949.18

## Analyses
1. City-wise average price and listing count.
2. Property-type comparison.
3. BHK-wise average price.
4. City/locality comparison.
5. Descriptive comparison by distance-to-metro band.
6. Area-versus-price relationship.

## Files
- `real_estate_analysis_clean.csv` — cleaned dataset for analysis / Power BI.
- `dashboard.html` — interactive charts dashboard; open in a browser with internet access for Plotly CDN.
- `analysis.py` — reproducible Python analysis.
- `analysis_queries.sql` — DuckDB SQL queries.
- `city_summary.csv`, `property_type_summary.csv`, `bhk_summary.csv` — summary outputs.

## Run locally
```bash
pip install pandas matplotlib duckdb
python analysis.py
```
Open `dashboard.html` in a browser to view the interactive dashboard.

## Power BI
1. Open Power BI Desktop.
2. Home → Get data → Text/CSV.
3. Select `real_estate_analysis_clean.csv`.
4. Load the data.
5. Create Card visuals for count of `Property_ID`, average `Price_INR_Lakhs`, average `Super_Area_SqFt`, and average `Price_Per_SqFt`.
6. Add charts for average price by City, property count by Property_Type, average price by BHK, and area vs price.
7. Add slicers for City, Property_Type, and Furnishing_Status.

## Limitations
This is a portfolio demonstration based on synthetic data. It supports descriptive analysis of the generated sample only. It cannot establish actual real-estate market trends, customer preferences, demand, or causal effects.
