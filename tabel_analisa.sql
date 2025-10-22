CREATE OR REPLACE TABLE rakamin-kf-analytics-475809.kimia_farma.tabel_analisa AS
SELECT
  *,
  (nett_sales * persentase_gross_laba) AS nett_profit
FROM (
  SELECT
    t1.transaction_id,
    t1.date,
    t1.branch_id,
    t3.branch_name,
    t3.kota,
    t3.provinsi,
    t3.rating AS rating_cabang,
    t1.customer_name,
    t1.product_id,
    t2.product_name,
    t2.product_category,
    t1.price AS actual_price,
    t1.discount_percentage,
    t1.rating AS rating_transaksi,

    CASE
      WHEN t1.price <= 50000 THEN 0.10
      WHEN t1.price > 50000 AND t1.price <= 100000 THEN 0.15
      WHEN t1.price > 100000 AND t1.price <= 300000 THEN 0.20
      WHEN t1.price > 300000 AND t1.price <= 500000 THEN 0.25
      WHEN t1.price > 500000 THEN 0.30
    END AS persentase_gross_laba,
    
    (t1.price * (1 - t1.discount_percentage)) AS nett_sales

  FROM
    rakamin-kf-analytics-475809.kimia_farma.kf_final_transaction AS t1
  LEFT JOIN
    rakamin-kf-analytics-475809.kimia_farma.kf_product AS t2
    ON t1.product_id = t2.product_id
  LEFT JOIN
    rakamin-kf-analytics-475809.kimia_farma.kf_kantor_cabang AS t3
    ON t1.branch_id = t3.branch_id
) AS subquery_data;
