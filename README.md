SQL Data Warehouse and Analytics Project

📌 Project Overview

This project focuses on building a modern Data Warehouse using Microsoft SQL Server. It involves integrating sales data from CRM and ERP source systems, performing data cleansing and transformation, and developing analytical models to generate meaningful business insights.

The project follows the Medallion Architecture, consisting of Bronze, Silver, and Gold layers, to organize data processing and prepare business-ready datasets for analysis.

The final objective is to use SQL to analyse customer behaviour, product performance, and sales trends to support data-driven business decisions.

🎯 Project Objectives

The main objectives of this project are:

Data Integration: Consolidate data from CRM and ERP source systems into a centralized data warehouse.

Data Quality: Identify and resolve data quality issues through data cleansing and standardization.

Data Transformation: Implement ETL processes to transform raw data into structured datasets.

Data Modeling: Develop fact and dimension tables using a Star Schema for efficient analytical querying.

Business Analysis: Perform SQL-based analysis to understand customer behaviour, product performance, and sales trends.

Business Insights: Generate meaningful insights to support data-driven decision-making.

🛠️ Technologies Used

Microsoft SQL Server: Database and Data Warehouse development.

SQL: Data extraction, transformation, data cleaning, and analysis.

SQL Server Management Studio (SSMS): Database management and SQL development.

CSV Files: Source data from CRM and ERP systems.

Git: Version control.

GitHub: Project hosting and documentation.


🏗️ Data Architecture

This project follows the Medallion Architecture, which organizes data processing into three layers: Bronze, Silver, and Gold.

1. Bronze Layer – Raw Data

Stores raw data directly from CRM and ERP source systems.

Loads data from CSV files into SQL Server.

Maintains the original structure of source data.

2. Silver Layer – Cleaned Data

Performs data cleansing and standardization.

Handles missing values, duplicates, and inconsistent data.

Transforms raw data into clean and reliable datasets.

3. Gold Layer – Business-Ready Data

Creates analytical data models using fact and dimension tables.

Implements a Star Schema for reporting and analysis.

Provides business-ready data for analytical queries and reporting.

Architecture Flow

CRM & ERP CSV Files → Bronze Layer → Silver Layer → Gold Layer → Data Analytics


📂 Project Folder Structure

The repository is organized into the following directories:

sql_datawarehouse_project/
│
├── datasets/
│   └── CRM and ERP source CSV files
│
├── scripts/
│   ├── bronze/
│   │   └── Raw data ingestion scripts
│   │
│   ├── silver/
│   │   └── Data cleaning and transformation scripts
│   │
│   ├── gold/
│   │   └── Analytical data model scripts
│   │
│   ├── Advanced data analytics/
│   │   └── Advanced SQL analysis
│   │
│   ├── reports/
│   │   └── Business analysis queries
│   │
│   └── EDA.sql
│
├── tests/
│   └── Data quality testing scripts
│
└── README.md


🔄 ETL Process (Extract, Transform, Load)

The project implements an ETL process to extract data from CRM and ERP source systems, transform it through multiple layers, and load it into a centralized Data Warehouse.

1. Extract

Extract data from CRM and ERP source systems provided as CSV files.

Load the raw source data into the Bronze layer.

Preserve the original source data for further processing.

2. Transform

Clean and standardize data in the Silver layer.

Handle data quality issues such as duplicates, missing values, and inconsistent formats.

Apply business rules and data transformations.

Prepare structured datasets for analytical use.

3. Load

Load the transformed data into the Gold layer.

Create fact and dimension tables.

Organize the data using a Star Schema to support analytical queries.

ETL Workflow

CSV Source Files → Extract → Bronze → Transform → Silver → Load → Gold


🧹 Data Cleaning and Transformation

Data cleaning and transformation are performed in the Silver layer to improve data quality and ensure consistency across CRM and ERP datasets.

The following activities are performed:

Data Validation: Identify invalid and inconsistent records.

Duplicate Handling: Identify and remove duplicate records where necessary.

Data Standardization: Standardize text values, formats, and data representations.

Missing Values: Identify and handle missing or null values.

Data Type Conversion: Convert columns into appropriate data types.

Business Rules: Apply validation rules to maintain data accuracy and consistency.

These transformations help prepare reliable datasets for analytical modeling in the Gold layer.


🗂️ Data Modeling

The Gold layer uses a Star Schema data model to organize business data for efficient analytical querying and reporting.

Dimension Tables

Dimension tables provide descriptive information about business entities.

Customer Dimension: Stores customer-related information.

Product Dimension: Stores product-related information.

Fact Table

Sales Fact: Stores sales transaction details and connects customer and product dimensions for analytical purposes.

Star Schema

The fact table is connected to dimension tables through keys, enabling analysis across different business dimensions.

This data model supports customer analysis, product performance analysis, and sales trend analysis.


🔍 Exploratory Data Analysis (EDA)

Exploratory Data Analysis (EDA) was performed using SQL to understand the structure, characteristics, and patterns within the sales data.

The analysis includes:

Database Exploration: Explore available tables, columns, and data structures.

Dimension Exploration: Understand customer and product attributes.

Date Exploration: Analyse order dates and identify the available time periods.

Data Range Analysis: Examine minimum, maximum, and other statistical values.

Measures Exploration: Analyse key business measures such as sales, quantity, and price.

Magnitude Analysis: Evaluate sales performance across different business dimensions.

Ranking Analysis: Identify top-performing customers and products.

The EDA process helps understand the dataset and identify important patterns before conducting advanced analytics.


📊 Advanced SQL Analytics

Advanced SQL queries are used to analyse business performance and identify meaningful patterns in the sales data.

The analysis covers the following areas:

Change Over Time Analysis: Analyse sales performance across different years and months.

Cumulative Analysis: Calculate running totals and track business performance over time.

Performance Analysis: Compare product sales performance against historical trends and averages.

Part-to-Whole Analysis: Understand the contribution of individual products and categories to overall sales.

Data Segmentation: Group customers and products into different categories based on business characteristics.

Customer Analysis: Evaluate customer purchasing behaviour and spending patterns.

Product Analysis: Identify high-performing products and analyse product contribution to sales.

These analyses use SQL techniques such as aggregate functions, joins, Common Table Expressions (CTEs), window functions, and date functions.


💡 Key Business Insights

The SQL analysis helps uncover important business insights across different areas:

Customer Insights

Identify top-performing customers based on purchasing activity and sales contribution.

Understand customer purchasing patterns and spending behaviour.

Analyse customer segmentation and contribution to overall sales.

Product Insights

Identify top-selling and low-performing products.

Evaluate product sales contribution and performance.

Understand product demand and purchasing trends.

Sales Insights

Analyse monthly and yearly sales trends.

Evaluate overall sales performance over time.

Identify changes in sales performance across different periods.


🎓 Key Learnings

Through this project, I gained practical experience in:

Data Warehousing: Understanding Data Warehouse architecture and the Medallion Architecture.

SQL Development: Writing SQL queries for data extraction, transformation, and analysis.

ETL Processes: Working with data ingestion, cleansing, and transformation.

Data Quality: Identifying and handling missing values, duplicates, and inconsistent data.

Data Modeling: Understanding fact tables, dimension tables, and Star Schema.

Advanced SQL: Applying joins, CTEs, subqueries, aggregate functions, and window functions.

Business Analysis: Using SQL to analyse customer behaviour, product performance, and sales trends.

GitHub: Organizing project files and maintaining project documentation.

🙏 Credits and Acknowledgements

This project was completed as part of the Data Analytics learning journey through Data Teach AI, under the guidance of Anwar.

I would like to thank Anwar and the Data Teach AI team for their guidance, practical training, and support throughout this project.

This project helped me gain hands-on experience in SQL Server, Data Warehousing, ETL processes, Data Modeling, and Advanced SQL Analytics.
