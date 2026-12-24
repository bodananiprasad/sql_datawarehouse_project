-- fix crm_cust_info

INSERT INTO silver.crm_cust_info(
    cst_id,
    cst_key,
    cst_firstname,
    cst_lastname,
    cst_marital_status,
    cst_gndr,
    cst_create_date)
SELECT 
cst_id,
cst_key,
TRIM(cst_firstname) as cst_firstname, 
TRIM(cst_lastname) as cst_lastname,
CASE
WHEN TRIM(UPPER(cst_marital_status)) = 'S' THEN 'Single'
WHEN TRIM(UPPER(cst_marital_status)) = 'M' THEN 'Married'
ELSE 'n/a'
END AS cst_marital_status,
CASE
WHEN TRIM(UPPER(cst_gndr)) = 'M' THEN 'Male'
WHEN TRIM(UPPER(cst_gndr)) = 'F' THEN 'Female'
ELSE 'n/a'
END AS cst_gndr,
cst_create_date 
FROM(
SELECT 
* ,
ROW_NUMBER() OVER(Partition by cst_id Order by cst_create_date DESC) as flag_last 
FROM bronze.crm_cust_info) as T
WHERE flag_last = 1 and cst_id is not null;
