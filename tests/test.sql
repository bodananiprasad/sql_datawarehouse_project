--Queries to test silver.crm_cust_info

--Writing a query to check if any duplicates are there in PK(cst_id) or not

SELECT 
cst_id,
count(*) 
FROM silver.crm_cust_info 
GROUP BY cst_id 
HAVING COUNT(*) > 1 OR cst_id is NULL;

--Checking for unwanted spaces in first_name

SELECT cst_firstname FROM silver.crm_cust_info 
WHERE cst_firstname != TRIM(cst_firstname);

--Checking for unwanted spaces in last_name

SELECT cst_lastname FROM silver.crm_cust_info 
WHERE cst_lastname != TRIM(cst_lastname);

--Lets check the values in gender column

SELECT DISTINCT cst_gndr 
FROM silver.crm_cust_info;

-- Lets check the values in Marital status column

SELECT DISTINCT cst_marital_status 
FROM silver.crm_cust_info;
