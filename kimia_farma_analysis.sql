-- Membuat tabel analisa Kimia Farma
CREATE OR REPLACE TABLE
`eternal-grove-516609-p3.kimia_farma.tabel_analisa` AS

-- Tahap 1: Agregasi catatan inventory
WITH inventory_agregasi AS (
  SELECT
    branch_id,
    product_id,
    COUNT(DISTINCT inventory_ID) AS jumlah_catatan_inventory
  FROM
    `eternal-grove-516609-p3.kimia_farma.kf_inventory`
  GROUP BY
    branch_id,
    product_id
    ),

-- Tahap 2: Menggabungkan keempat tabel
data_gabungan AS (
  SELECT
    t.transaction_id,
    t.date,
    t.branch_id,
    c.branch_name,
    c.kota,
    c.provinsi,
    c.rating AS rating_cabang,
    t.customer_name,
    t.product_id,
    p.product_name,
    t.price AS actual_price,
    t.discount_percentage,
    t.rating AS rating_transaksi,
    i.jumlah_catatan_inventory
  FROM
    `eternal-grove-516609-p3.kimia_farma.kf_final_transaction` t
  LEFT JOIN
    `eternal-grove-516609-p3.kimia_farma.kf_kantor_cabang` c
    ON t.branch_id = c.branch_id
  LEFT JOIN
    `eternal-grove-516609-p3.kimia_farma.kf_product` p
    ON t.product_id = p.product_id
  LEFT JOIN inventory_agregasi i
    ON t.branch_id = i.branch_id
    AND t.product_id = i.product_id
),

-- Tahap 3: Menghitung margin laba dan nett sales
perhitungan AS (
  SELECT
    *,
    CASE
      WHEN actual_price <= 50000 THEN 0.10
      WHEN actual_price <= 100000 THEN 0.15
      WHEN actual_price <= 300000 THEN 0.20
      WHEN actual_price <= 500000 THEN 0.25
      WHEN actual_price > 500000 THEN 0.30
    END AS persentase_gross_laba,

    actual_price * (1 - discount_percentage)
      AS nett_sales

  FROM data_gabungan
)

-- Tahap 4: Menyusun tabel analisa final
SELECT
  transaction_id,
  date,
  branch_id,
  branch_name,
  kota,
  provinsi,
  rating_cabang,
  customer_name,
  product_id,
  product_name,
  actual_price,
  discount_percentage,
  persentase_gross_laba,
  nett_sales,
  nett_sales * persentase_gross_laba AS nett_profit,
  rating_transaksi,
  jumlah_catatan_inventory
FROM perhitungan;
