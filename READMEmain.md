# Online Retail Business Intelligence Project

## 1. Project Overview
This project analyzes online retail sales data to generate business insights about revenue, products, countries, and sales trends over time.

The project implements an end-to-end Business Intelligence solution using SQL Server, SSIS, Data Warehousing, SQL Analytics, and Power BI.

## 2. Business Objectives
- Analyze total sales revenue across countries.
- Identify the highest-performing products.
- Monitor monthly and yearly sales trends.
- Compare country performance.
- Build an interactive dashboard to support business decisions.

## 3. Dataset
**Dataset:** Online Retail II  
**Publisher:** UCI Machine Learning Repository  
**Source:** https://archive.ics.uci.edu/dataset/502/online+retail+ii  
**Period:** December 2009 – December 2011  
**Original records:** 1,067,371  
**Source format:** Excel (.xlsx)  
**Worksheets:** Year 2009-2010 and Year 2010-2011

## 4. Technologies Used
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL Server Integration Services (SSIS)
- Microsoft Visual Studio
- Power BI Desktop
- GitHub

## 5. Data Warehouse Design
The project uses a Star Schema consisting of:

**Fact Table**
- Fact_Sales

**Dimension Tables**
- Dim_Date
- Dim_Product
- Dim_Country

**Fact Table Grain:** One product line within one invoice.

**Main Measure:** SalesAmount = Quantity × UnitPrice.

## 6. Data Processing
The ETL process includes:
1. Extracting data from both Excel worksheets using SSIS.
2. Transforming data and calculating SalesAmount.
3. Loading the data into SQL Server staging tables.
4. Creating and loading dimension tables.
5. Loading the Fact_Sales table.
6. Validating records and relationships.

## 7. Data Warehouse Results

| Table | Records |
|---|---:|
| Dim_Date | 604 |
| Dim_Product | 4,602 |
| Dim_Country | 43 |
| Fact_Sales | 964,986 |

**Total Revenue:** 18,981,252.1740 GBP

## 8. SQL Analysis
Four analytical queries were implemented:
1. Sales by country using LEFT JOIN.
2. Countries with revenue above average using a non-correlated subquery.
3. Monthly revenue compared with each country's average using a correlated subquery.
4. Top three products by country using DENSE_RANK.

## 9. Power BI Dashboard
The dashboard contains:
- Bar Chart: Sales by Country.
- Line Chart: Sales over Time.
- Card: Total Revenue.
- Slicer: Country selection.

The dashboard uses the SQL Server reporting view `dw.vw_Sales_Report`.

## 10. Project Execution
1. Install SQL Server and SSMS.
2. Restore the provided database backup, if available.
3. Open the SSIS project in Visual Studio with the SSIS extension installed.
4. Update the connection managers to match the local SQL Server and Excel file paths.
5. Execute the SSIS packages if reloading the source data.
6. Open the Power BI report and update its SQL Server connection if necessary.

## 11. Repository Structure
- SQL/ – SQL scripts.
- SSIS/ – SSIS project files.
- PowerBI/ – Power BI dashboard.
- README.md – Project documentation.

## 12. Notes
The final fact table contains 964,986 records after applying data-quality filters. The staging tables preserve the imported source rows.

This project was developed for educational purposes as an individual Business Intelligence project.
