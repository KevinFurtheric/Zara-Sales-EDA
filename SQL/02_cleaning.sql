BEGIN;

ALTER TABLE zara_sales
  DROP COLUMN IF EXISTS url,
  DROP COLUMN IF EXISTS description;

ALTER TABLE zara_sales
RENAME COLUMN terms TO product_type;

ALTER TABLE zara_sales
ADD CONSTRAINT zara_sales_pkey PRIMARY KEY (product_id);

UPDATE zara_sales
SET
  product_position = NULLIF(BTRIM(product_position), ''),
  product_category = NULLIF(BTRIM(product_category), ''),
  brand            = NULLIF(BTRIM(brand), ''),
  product_name     = NULLIF(BTRIM(product_name), ''),
  currency         = UPPER(NULLIF(BTRIM(currency), '')),
  product_type     = LOWER(NULLIF(BTRIM(product_type), '')),
  section          = NULLIF(BTRIM(section), ''),
  season           = NULLIF(BTRIM(season), ''),
  material         = NULLIF(BTRIM(material), ''),
  origin           = NULLIF(BTRIM(origin), '');

ALTER TABLE zara_sales
  ALTER COLUMN product_id   TYPE integer USING NULLIF(product_id,'')::integer,
  ALTER COLUMN sales_volume TYPE integer USING NULLIF(sales_volume,'')::integer,
  ALTER COLUMN price        TYPE numeric(10,2) USING NULLIF(price,'')::numeric;

ALTER TABLE zara_sales
  ALTER COLUMN promotion TYPE boolean
    USING (LOWER(promotion) IN ('yes','true','1','t')),
  ALTER COLUMN seasonal TYPE boolean
    USING (LOWER(seasonal)  IN ('yes','true','1','t'));

UPDATE zara_sales
SET section = CASE
  WHEN UPPER(section) = 'MAN' THEN 'Men'
  WHEN UPPER(section) = 'WOMAN' THEN 'Women'
  ELSE INITCAP(section)
END
WHERE section IS NOT NULL;

DELETE FROM zara_sales
WHERE product_name IS NULL
   OR product_category IS NULL
   OR section IS NULL;

COMMIT;