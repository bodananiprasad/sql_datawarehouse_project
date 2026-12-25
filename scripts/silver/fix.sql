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





--fix crm_prd_info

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






--fix crm_sales_details

INSERT INTO silver.crm_sales_details(
sls_ord_num,
sls_prd_key,
sls_cust_id,
sls_order_dt,
sls_ship_dt,
sls_due_dt,
sls_sales,
sls_quantity,
sls_price
)
SELECT
sls_ord_num,
sls_prd_key,
sls_cust_id,
CASE 
WHEN sls_order_dt = 0 or len(sls_order_dt) != 8 THEN null
ELSE CAST(CAST(sls_order_dt as VARCHAR) as DATE) 
END AS sls_order_dt,
CASE 
WHEN sls_ship_dt = 0 or len(sls_ship_dt) != 8 THEN null
ELSE CAST(CAST(sls_ship_dt as VARCHAR) as DATE) 
END AS sls_ship_dt,
CASE 
WHEN sls_due_dt = 0 or len(sls_due_dt) != 8 THEN null
ELSE CAST(CAST(sls_due_dt as VARCHAR) as DATE) 
END AS sls_due_dt,
CASE
WHEN sls_sales is null or sls_sales <= 0 or sls_sales != sls_quantity * ABS(sls_price) THEN sls_quantity * ABS(sls_price)
ELSE sls_sales
END AS sls_sales,
CASE
WHEN sls_quantity is null or sls_quantity <= 0 THEN sls_sales / sls_price
ELSE sls_quantity
END AS sls_quantity,
CASE
WHEN sls_price is null or sls_price <= 0 THEN sls_sales / NULLIF(sls_quantity,0)
ELSE sls_price
END AS sls_price
FROM bronze.crm_sales_details;



--- fix silver.erp_cust_az12

INSERT INTO silver.erp_cust_az12(
cid,
bdate,
gen) 

SELECT
CASE
WHEN cid like 'NAS%' THEN SUBSTRING(cid,4,len(cid))
ELSE cid
END AS cid,
CASE 
WHEN bdate > getdate() or bdate < '1926-01-01' then NULL
ELSE bdate
END as bdate,
CASE 
WHEN UPPER(TRIM(gen)) in ('M','MALE') THEN 'Male'
WHEN UPPER(TRIM(gen)) in ('F','FEMALE') THEN 'Female'
ELSE 'n/a'
END AS gen
FROM bronze.erp_cust_az12;




---fix silver.erp_loc_a101

INSERT INTO silver.erp_loc_a101(
cid,
cntry)
SELECT 
REPLACE(cid,'-','') as cid,
CASE
WHEN TRIM(cntry) = 'DE' THEN 'Germany'
WHEN TRIM(cntry) in ('US','USA') THEN 'United States'
WHEN TRIM(cntry) = '' or TRIM(cntry) is NULL THEN 'n/a'
ELSE cntry
END AS cntry
FROM bronze.erp_loc_a101;




---fix silver.erp_px_cat_g1v2

INSERT INTO silver.erp_px_cat_g1v2(
id,
cat,
subcat,
maintenance)
SELECT 
id,
cat,
subcat,
maintenance
FROM bronze.erp_px_cat_g1v2;
