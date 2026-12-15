CREATE DATABASE bike_sales;
use bike_sales;
SELECT * FROM bike_sales_india;
select * from bike_sales_india order by "Price_(INR)" asc limit 5;
select * from bike_sales_india order by "Price_(INR)" Desc limit 5;
select 
sum(state is null or state = '') as missing_state,
sum("avg_daily_distance_(km)" is null or "avg_daily_distance_(km)" = '') as "missing_avg_daily_distance_(km)",
sum(brand is null or brand = '') as missing_brand,
sum(model is null or model = '') as missing_model,
sum("price_(inr)" is null or "price_(inr)" = '') as "missing_price(inr)",
sum(year_of_manufacture is null or year_of_manufacture = '') as missing_year_of_manufacture,
sum("engine_capacity_(cc)" is null or "engine_capacity_(cc)" = '') as "missing_engine_capacity_(cc)",
sum(fuel_type is null or fuel_type = '') as missing_fuel_type,
sum("mileage_(km/l)" is null or "mileage_(km/l)" = '') as "missing_mileage_(km/l)",
sum(owner_type is null or owner_type = '') as missing_owner_type,
sum(registration_year is null or registration_year = '') as missing_registration_year,
sum(insurance_status is null or insurance_status = '') as missing_insurance_status,
sum(seller_type is null or seller_type = '') as missing_seller_type,
sum("resale_price_(inr)" is null or "resale_price_(inr)" = '') as "missing_resale_price_(inr)",
sum(city_tier is null or city_tier = '') as missing_city_tier

from bike_sales_india;

##Check column names and data types
DESCRIBE bike_sales_india;

## duplicate checking
select count(*)-count(distinct State,
    "Avg_Daily_Distance_(km)",
    Brand,
    Model,
    "Price_(INR)'",
    Year_of_Manufacture,
    "Engine_Capacity_(cc)",
    Fuel_Type,
    "Mileage_(km/l)",
    Owner_Type,
    Registration_Year,
    Insurance_Status,
    Seller_Type,
    "Resale_Price_(INR)",
    City_Tier)
    as duplicates from bike_sales_india;
    
    
##Count duplicate records
select  
    State,
    "Avg_Daily_Distance_(km)",
    Brand,
    Model,
    "Price_(INR)",
    Year_of_Manufacture,
    "Engine_Capacity_(cc)",
    Fuel_Type,
    "Mileage_(km/l)",
    Owner_Type,
    Registration_Year,
    Insurance_Status,
    Seller_Type,
    "Resale_Price_(INR)",
    City_Tier, count(*) as occurances 
    from bike_sales_india
    group by  State,
    "Avg_Daily_Distance_(km)",
    Brand,
    Model,
    "Price_(INR)",
    Year_of_Manufacture,
    "Engine_Capacity_(cc)",
    Fuel_Type,
    "Mileage_(km/l)",
    Owner_Type,
    Registration_Year,
    Insurance_Status,
    Seller_Type,
    "Resale_Price_(INR)",
    City_Tier
    having count(*)>1;
    ##delete duplicates
    with bike_saler as (
    select State,
    row_number() over(
    partition by 
    "Avg_Daily_Distance_(km)",
    Brand,
    Model,
    "Price_(INR)",
    Year_of_Manufacture,
    "Engine_Capacity_(cc)",
    Fuel_Type,
    "Mileage_(km/l)",
    Owner_Type,
    Registration_Year,
    Insurance_Status,
    Seller_Type,
    "Resale_Price_(INR)",
    City_Tier order by state
    )as rn
    from bike_sales_india
    )
    delete from bike_sales_india
    where state in(select state from bike_saler where rn >1);

SELECT COUNT(*) - COUNT(DISTINCT
    State, Brand, Model,
    "Price_(INR)",
    "Year_of_Manufacture",
    "Engine_Capacity_(cc)",
    Registration_Year
) AS Possible_Duplicates
FROM bike_sales_india;

##check for unwanted spaces
SELECT Brand
FROM bike_sales_india
WHERE Brand <> TRIM(Brand);

SELECT Model
FROM bike_sales_india
WHERE Model <> TRIM(Model);

##Check incorrect registration years
SELECT *
FROM bike_sales_india
WHERE Registration_Year < Year_of_Manufacture;

##Check resale prices greater than original prices
SELECT *
FROM bike_sales_india
WHERE "Resale_Price_(INR)" > "Price_(INR)";

##Check existing fuel types
SELECT Fuel_Type, COUNT(*) AS Total
FROM bike_sales_india;

##Update Electric and Hybrid to Petrol
UPDATE bike_sales_india
SET Fuel_type = "Petrol"
WHERE Fuel_type IN ('Electric', 'Hybrid');

##Check invalid prices
SELECT *
FROM bike_sales_india
WHERE "Price_(INR)" <= 0
   OR "Resale_Price_(INR)" < 0;

##Outlier Checking
##Price Analysis
SELECT
    MIN("Price_(INR)") AS Minimum_Price,
    MAX("Price_(INR)") AS Maximum_Price,
    AVG("Price_(INR)") AS Average_Price
FROM bike_sales_india;
 set sql_safe_updates=0;
