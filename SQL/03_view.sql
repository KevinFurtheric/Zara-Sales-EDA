CREATE OR REPLACE VIEW v_zara_sales_clean AS
SELECT
  product_id,
  product_name,
  brand,
  product_category,
  section,
  season,
  material,
  origin,
  product_position,
  promotion,
  seasonal,
  sales_volume,
  price,
  (sales_volume * price) AS revenue,
  currency,
  product_type   
FROM zara_sales;
