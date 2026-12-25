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





---Queries to test bronze.crm_sales_details

---Checking for invalid dates for sls_order_dt
SELECT sls_order_dt FROM bronze.crm_sales_details
WHERE sls_order_dt <= 0 or len(sls_order_dt) != 8 or sls_order_dt is null;

---Checking for invalid dates for sls_ship_dt
SELECT sls_ship_dt FROM bronze.crm_sales_details
WHERE sls_ship_dt <= 0 or Len(sls_ship_dt) != 8 or sls_ship_dt is null;

---Checking for invalid dates for sls_due_dt
SELECT sls_due_dt FROM bronze.crm_sales_details
WHERE sls_due_dt <= 0 or len(sls_due_dt) != 8 or sls_due_dt is null;

---Checking for invalid sls_sales 
SELECT * FROM bronze.crm_sales_details
WHERE sls_sales is null or sls_sales != sls_quantity * sls_price;

---Checking for invalid sls_quantity
SELECT * FROM bronze.crm_sales_details
WHERE sls_quantity is null or sls_quantity != sls_sales / sls_price;

---Checking for invalid sls_price
SELECT * FROM bronze.crm_sales_details
WHERE sls_price is null or sls_price != sls_sales / sls_quantity;





---Queries to test bronze.erp_cust_az12

---Getting invalid bdate
SELECT DISTINCT bdate 
FROM bronze.erp_cust_az12
WHERE bdate < '1926-01-01' or bdate > getdate();

--Checking the different types of values in gen
SELECT DISTINCT gen 
FROM bronze.erp_cust_az12;



---Queries to test bronze.erp_loc_a101

---lets see the types of countries

SELECT DISTINCT cntry 
FROM bronze.erp_loc_a101;



---Queries to test bronze.erp_px_cat_g1v2

---get distinct cat

SELECT DISTINCT cat 
FROM bronze.erp_px_cat_g1v2;

---get distinct subcat

SELECT DISTINCT subcat 
FROM bronze.erp_px_cat_g1v2;

---get distinct maintenance

SELECT DISTINCT maintenance 
FROM bronze.erp_px_cat_g1v2;
