-- Real Estate Business Intelligence: SQL analysis
-- In Python/DuckDB, register the dataframe as: con.register('properties', df)

-- 1. City-level overview
SELECT City, COUNT(*) AS Total_Properties,
       ROUND(AVG(Price_INR_Lakhs), 2) AS Avg_Price_Lakhs,
       ROUND(AVG(Super_Area_SqFt), 2) AS Avg_Area_SqFt
FROM properties
GROUP BY City
ORDER BY Avg_Price_Lakhs DESC;

-- 2. Property-type comparison
SELECT Property_Type, COUNT(*) AS Total_Properties,
       ROUND(AVG(Price_INR_Lakhs), 2) AS Avg_Price_Lakhs
FROM properties
GROUP BY Property_Type
ORDER BY Avg_Price_Lakhs DESC;

-- 3. BHK comparison
SELECT BHK, COUNT(*) AS Total_Properties,
       ROUND(AVG(Price_INR_Lakhs), 2) AS Avg_Price_Lakhs
FROM properties
GROUP BY BHK
ORDER BY BHK;

-- 4. City and locality comparison
SELECT City, Locality_Type, COUNT(*) AS Total_Properties,
       ROUND(AVG(Price_INR_Lakhs), 2) AS Avg_Price_Lakhs
FROM properties
GROUP BY City, Locality_Type
ORDER BY Avg_Price_Lakhs DESC
LIMIT 10;

-- 5. Metro distance bands (descriptive, not causal)
SELECT CASE
         WHEN Distance_to_Metro_km < 1 THEN 'Under 1 km'
         WHEN Distance_to_Metro_km < 3 THEN '1 to under 3 km'
         ELSE '3 km or more'
       END AS Metro_Distance_Band,
       COUNT(*) AS Total_Properties,
       ROUND(AVG(Price_INR_Lakhs), 2) AS Avg_Price_Lakhs
FROM properties
GROUP BY Metro_Distance_Band
ORDER BY Avg_Price_Lakhs DESC;
