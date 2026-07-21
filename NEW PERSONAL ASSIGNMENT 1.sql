-- Q1 You are required to create a database named: "SEPN_charges_db" in MySQL and then
create database SEPN_charges_db;
use SEPN_charges_db;

-- CREATING THE FIRST TABLE ---
DROP TABLE IF EXISTS sepn_charges_2022_23_tb;
CREATE TABLE IF NOT EXISTS sepn_charges_2022_23_tb(
cust_name VARCHAR (10) NOT NULL,
Import_Super_Red_charge DECIMAL (8,3) DEFAULT 0,
Import_fixed_charge DECIMAL (8,2) DEFAULT 0,
Export_Super_Red_charge DECIMAL (8,3) DEFAULT 0,
Export_fixed_charge DECIMAL (8,2),
PRIMARY KEY (cust_name)
);

-- Confirming successful creation of sepn_charges_2022_23_tb table
SELECT * 
FROM sepn_charges_2022_23_tb
LIMIT 5;

TRUNCATE TABLE sepn_charges_2022_23_tb;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2022_23.csv'
IGNORE
INTO TABLE sepn_charges_2022_23_tb
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2022_23.csv'
REPLACE
INTO TABLE sepn_charges_2022_23_tb
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Displaying the total number of records in the table
SELECT COUNT(*)
FROM sepn_charges_2022_23;

DESCRIBE sepn_charges_2022_23;

-- DISPLAYING THE FIRST 10 RECORDS IN THE TABLE
SELECT *
FROM sepn_charges_2022_23
LIMIT 10;

-- Creating The Second Table ---
-- CREATING THE sepn_charges_2023_24 table
DROP TABLE IF EXISTS sepn_charges_2023_24_tb;
CREATE TABLE IF NOT EXISTS sepn_charges_2023_24_tb(
cust_name VARCHAR (10) NOT NULL,
Residual_Charging_Band SMALLINT,
Import_Super_Red_charge DECIMAL (8,3) DEFAULT 0,
Import_fixed_charge DECIMAL (8,2) DEFAULT 0,
Export_Super_Red_charge DECIMAL (8,3) DEFAULT 0,
Export_fixed_charge DECIMAL (8,2),
PRIMARY KEY (cust_name)
);
-- Confirming successful creation of sepn_charges_2023_24_tb 
SELECT * 
FROM sepn_charges_2023_24_tb
LIMIT 5;

-- Confirming Creation of sepn_charges_2023_24 table
SELECT *
FROM sepn_charges_2023_24_tb;

DESCRIBE sepn_charges_2023_24_tb;

-- Importing the csv data into the table 
TRUNCATE TABLE sepn_charges_2023_24_tb;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2023_24.csv'
IGNORE
INTO TABLE sepn_charges_2023_24_tb
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2023_24.csv'
REPLACE
INTO TABLE sepn_charges_2023_24_tb
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * 
FROM sepn_charges_2023_24_tb
LIMIT 5;

-- Displaying the total number of records in the table
SELECT COUNT(*)
FROM sepn_charges_2023_24_tb;

SELECT COUNT(*)
FROM sepn_charges_2023_24_tb;

DESCRIBE sepn_charges_2023_24_tb;

-- Displaying the first 5 records in the table
SELECT *
FROM sepn_charges_2023_24_tb
LIMIT 5;

-- Creating The Third Table ---
-- CREATING THE sepn_charges_2024_25 table
DROP TABLE IF EXISTS sepn_charges_2024_25_tb;
CREATE TABLE IF NOT EXISTS sepn_charges_2024_25_tb(
cust_name VARCHAR (10) NOT NULL,
Residual_Charging_Band SMALLINT,
Import_Super_Red_charge DECIMAL (8,3) DEFAULT 0,
Import_fixed_charge DECIMAL (8,2) DEFAULT 0,
Export_Super_Red_charge DECIMAL (8,3) DEFAULT 0,
Export_fixed_charge DECIMAL (8,2),
PRIMARY KEY (cust_name)
);
-- Confirming successful creation of sepn_charges_2023_24_tb 
SELECT * 
FROM sepn_charges_2023_24_tb
LIMIT 5;

-- Confirming Creation of sepn_charges_2023_24 table
SELECT *
FROM sepn_charges_2024_25_tb;

-- Importing the csv data into the table 
TRUNCATE TABLE sepn_charges_2024_25_tb;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2024_25.csv'
IGNORE
INTO TABLE sepn_charges_2024_25_tb
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/input_files/sepn_charges_2024_25.csv'
REPLACE
INTO TABLE sepn_charges_2024_25_tb
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Displaying the total number of records in the table
SELECT COUNT(*)
FROM sepn_charges_2024_25_tb;

DESCRIBE sepn_charges_2024_25_tb;

-- Displaying the first 5 records in the table
SELECT *
FROM sepn_charges_2024_25_tb
LIMIT 5;


-- 1. Write SQL codes to check the structures of each of the 3 tables
-- DISPLAYING THE FIRST 5 RECORDS IN THE TABLE
SELECT *
FROM sepn_charges_2022_23
LIMIT 5;

-- Displaying the first 5 records in the table
SELECT *
FROM sepn_charges_2023_24_tb
LIMIT 5;

-- Displaying the first 5 records in the table
SELECT *
FROM sepn_charges_2024_25_tb
LIMIT 5;

-- Q2 Write SQL codes to display the number of records in each tables
-- Displaying the total number of records in the table
SELECT COUNT(*)
FROM sepn_charges_2022_23;

-- Displaying the total number of records in the table
SELECT COUNT(*)
FROM sepn_charges_2023_24_tb;

-- Displaying the total number of records in the table
SELECT COUNT(*)
FROM sepn_charges_2024_25_tb;

-- Extracting the residual band of 2023_24 and 
-- Import charges from each of the three tables
SELECT 
    sepn_23.cust_name AS sepn_23_cust_name,
    sepn_23.Residual_Charging_Band AS sepn_23_rcb,
    sepn_22.Import_fixed_charge AS sepn_22_ifc,
    sepn_23.Import_fixed_charge AS sepn_23_ifc,
    sepn_24.Import_fixed_charge AS sepn_24_ifc
FROM sepn_charges_2023_24_tb AS sepn_23
JOIN sepn_charges_2022_23_tb AS sepn_22 
    ON sepn_23.cust_name = sepn_22.cust_name
JOIN sepn_charges_2024_25_tb AS sepn_24 
    ON sepn_23.cust_name = sepn_24.cust_name;

-- 3. Write SQL codes to display the number of customers who are Non-final demand 
-- (That is customers with zero(0) values as Residual Bands for the year 2023/24 and 2024/25.
 -- Non- Final demand customer for 2023/24.
  SELECT COUNT(*) AS non_final_demand_customers
FROM sepn_charges_2023_24_tb
WHERE Residual_Charging_Band = 0;

-- Non- Final demand customer for 2024/25.
SELECT COUNT(*) AS non_final_demand_customers
FROM sepn_charges_2024_25_tb
WHERE Residual_Charging_Band = 0;

 -- Q4 Write SQL codes to display the number of customers who are final demand 
 -- (That is customers with values 1 to 4 as Residual Bands for the year 2023/24 and 2024/25.
 -- Final Demand for 2023/24 
 SELECT COUNT(*) AS final_demand_customers
FROM sepn_charges_2023_24_tb
WHERE Residual_Charging_Band BETWEEN 1 AND 4;

  -- Final demand cutomer 2024/25
 SELECT COUNT(*) AS final_demand_customers
FROM sepn_charges_2024_25_tb
WHERE Residual_Charging_Band BETWEEN 1 AND 4;

 -- Q5  Write SQL Codes calculate the annual import fixed charges for each customers of the three years.
 -- Annual import fixed charges for 2022/23
SELECT 
    cust_name AS customer_name,
    SUM(Import_fixed_charge) AS annual_import_fixed_charge
FROM sepn_charges_2022_23_tb
GROUP BY cust_name;

-- Annual import fixed charges for 2023/24
SELECT 
    cust_name AS customer_name,
    SUM(Import_fixed_charge) AS annual_import_fixed_charge
FROM sepn_charges_2023_24_tb
GROUP BY cust_name;

-- Annual import fixed charges for 2024/25
SELECT 
    cust_name AS customer_name,
    SUM(Import_fixed_charge) AS annual_import_fixed_charge
FROM sepn_charges_2024_25_tb
GROUP BY cust_name;

-- Q6 6. Write SQL code to extract the year 2023/24 customer name, 2023/24 residual bands, 
-- each year daily import fixed charge, and each year annual import fixed charge. 
-- The result should be extracted where 23/24 residual bands is equal to 24/25 residual bands, 
-- and the 2023/24 customer names is equal to 2024/25 customer names and 2022/23 customer names.
SELECT 
    sepn23.cust_name AS customer_name_23_24,
    sepn23.Residual_Charging_Band AS residual_band_23_24,

    -- Daily import fixed charges
    (sepn22.Import_fixed_charge / 365) AS daily_ifc_22_23,
    (sepn23.Import_fixed_charge / 365) AS daily_ifc_23_24,
    (sepn24.Import_fixed_charge / 365) AS daily_ifc_24_25,

    -- Annual import fixed charges
    sepn22.Import_fixed_charge AS annual_ifc_22_23,
    sepn23.Import_fixed_charge AS annual_ifc_23_24,
    sepn24.Import_fixed_charge AS annual_ifc_24_25

FROM sepn_charges_2023_24_tb AS sepn23
JOIN sepn_charges_2024_25_tb AS sepn24
    ON sepn23.cust_name = sepn24.cust_name
   AND sepn23.Residual_Charging_Band = sepn24.Residual_Charging_Band
JOIN sepn_charges_2022_23_tb AS sepn22
    ON sepn23.cust_name = sepn22.cust_name;

-- Q7. Create a temporary table (view) based on the query results in question 6.
CREATE VIEW customer_import_charges AS
SELECT 
    sepn23. cust_name AS customer_name_23_24,
    sepn23.Residual_Charging_Band AS residual_band_23_24,

    -- Daily import fixed charges
    (sepn22.Import_fixed_charge / 365) AS daily_ifc_22_23,
    (sepn23.Import_fixed_charge / 365) AS daily_ifc_23_24,
    (sepn24.Import_fixed_charge / 365) AS daily_ifc_24_25,

    -- Annual import fixed charges
    sepn22.Import_fixed_charge AS annual_ifc_22_23,
    sepn23.Import_fixed_charge AS annual_ifc_23_24,
    sepn24.Import_fixed_charge AS annual_ifc_24_25

FROM sepn_charges_2023_24_tb AS sepn23
JOIN sepn_charges_2024_25_tb AS sepn24
    ON sepn23. cust_name = sepn24. cust_name
   AND sepn23.Residual_Charging_Band = sepn24.Residual_Charging_Band
JOIN sepn_charges_2022_23_tb AS sepn22
    ON sepn23. cust_name = sepn22.cust_name;
    
    SELECT * FROM customer_import_charges;

-- Q8 Write a SQL query to extract the residual bands and annual fixed charges
-- from the view created in question 7 and then Aggregate the annual fixed charges 
-- based on bands for each year and order them based on bands.
SELECT 
    residual_band_23_24,
    SUM(annual_ifc_22_23) AS total_ifc_22_23,
    SUM(annual_ifc_23_24) AS total_ifc_23_24,
    SUM(annual_ifc_24_25) AS total_ifc_24_25
FROM customer_import_charges
GROUP BY residual_band_23_24
ORDER BY residual_band_23_24 DESC;

  -- THE END OF SCRIPT
