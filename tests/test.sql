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





---Test for silver.crm.prd_info

---Checking if prd_id has any null or duplicates
SELECT prd_id,COUNT(*) as prd_id_count
FROM silver.crm_prd_info  
GROUP BY prd_id HAVING COUNT(*) > 1 or prd_id is null;

---check if prd_nm has any unwanted spaces
SELECT prd_nm 
FROM silver.crm_prd_info 
WHERE prd_nm != TRIM(prd_nm);

---check if prd_cost has any null values
SELECT prd_cost 
FROM silver.crm_prd_info 
WHERE prd_cost is NULL;

---Check if the start date is less than end date
SELECT * FROM silver.crm_prd_info 
WHERE prd_end_dt < prd_start_dt;
