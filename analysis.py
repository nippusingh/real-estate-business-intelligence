import pandas as pd
import matplotlib.pyplot as plt
import duckdb

df = pd.read_csv("real_estate_analysis_clean.csv")
df["Price_Per_SqFt"] = df["Price_INR_Lakhs"] * 100000 / df["Super_Area_SqFt"]

print("Rows and columns:", df.shape)
print("Missing values:\n", df.isna().sum())
print("Duplicate rows:", df.duplicated().sum())

con = duckdb.connect()
con.register("properties", df)

query = """
SELECT City, COUNT(*) AS Total_Properties,
       ROUND(AVG(Price_INR_Lakhs), 2) AS Average_Price_Lakhs,
       ROUND(AVG(Price_Per_SqFt), 2) AS Average_Price_Per_SqFt
FROM properties
GROUP BY City
ORDER BY Average_Price_Lakhs DESC
"""
print(con.execute(query).df())

city_avg = df.groupby("City")["Price_INR_Lakhs"].mean().sort_values(ascending=False)
city_avg.plot(kind="bar", title="Average Property Price by City", figsize=(9, 5))
plt.xlabel("City")
plt.ylabel("Average price (INR lakhs)")
plt.tight_layout()
plt.show()
