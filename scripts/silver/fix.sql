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




INSERT INTO silver.crm_prd_info(
prd_id,
cat_id,
prd_key,
prd_nm,
prd_cost,
prd_line,
prd_start_dt,
prd_end_dt)

SELECT prd_id,
REPLACE(SUBSTRING(prd_key,1,5),'-','_') as cat_id,
SUBSTRING(prd_key,7,len(prd_key)) as prd_key,
prd_nm,
ISNULL(prd_cost,0) as prd_cost,
CASE
WHEN UPPER(TRIM(prd_line)) = 'M' THEN 'Mountain'
WHEN UPPER(TRIM(prd_line)) = 'R' THEN 'Road'
WHEN UPPER(TRIM(prd_line)) = 'S' THEN 'Other sales'
WHEN UPPER(TRIM(prd_line)) = 'T' THEN 'Touring'
ELSE 'n/a'
END AS prd_line,
CAST(prd_start_dt as DATE) as prd_start_dt,
CAST(lead(prd_start_dt) OVER(Partition by prd_key order by prd_start_dt) -1 as DATE) as prd_end_dt
FROM bronze.crm_prd_info;
