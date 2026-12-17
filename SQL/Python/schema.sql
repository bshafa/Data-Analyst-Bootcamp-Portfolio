select * from tokopaedi.orders;

SELECT COUNT(*)
FROM tokopaedi.orders;

SELECT COUNT(*) AS total_kolom
FROM information_schema.columns
WHERE table_schema = 'tokopaedi'
AND table_name = 'orders';

SELECT
    ordinal_position,
    column_name,
    data_type,
    character_maximum_length,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'tokopaedi'
AND table_name = 'orders'
ORDER BY ordinal_position;

SELECT COUNT(*) AS total_data
FROM tokopaedi.orders;

SELECT
    order_date,
    ship_date
FROM tokopaedi.orders
LIMIT 10;

ALTER TABLE tokopaedi.orders
ALTER COLUMN order_date TYPE DATE
USING TO_DATE(order_date, 'MM/DD/YYYY');

ALTER TABLE tokopaedi.orders
ALTER COLUMN ship_date TYPE DATE
USING TO_DATE(ship_date, 'MM/DD/YYYY');

SELECT order_date, ship_date
FROM tokopaedi.orders
LIMIT 10;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'tokopaedi'
AND table_name = 'orders'
AND column_name IN ('order_date', 'ship_date');

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'tokopaedi'
AND table_name = 'orders';

--mengubah tipe data--
SELECT 
    COUNT(*) AS total_data,
    COUNT(postal_code) AS total_postal_code,
    COUNT(sales) AS total_sales,
    COUNT(quantity) AS total_quantity,
    COUNT(discount) AS total_discount,
    COUNT(profit) AS total_profit
FROM tokopaedi.orders;

ALTER TABLE tokopaedi.orders

ALTER COLUMN postal_code TYPE TEXT
USING postal_code::TEXT,

ALTER COLUMN sales TYPE NUMERIC
USING sales::NUMERIC,

ALTER COLUMN quantity TYPE INTEGER
USING quantity::INTEGER,

ALTER COLUMN discount TYPE NUMERIC
USING discount::NUMERIC,

ALTER COLUMN profit TYPE NUMERIC
USING profit::NUMERIC;

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'tokopaedi'
AND table_name = 'orders'
ORDER BY ordinal_position;


SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'tokopaedi'
AND table_name = 'orders'
ORDER BY ordinal_position;

SELECT COUNT(*)
FROM tokopaedi.orders;

select customer_name, product_name, category, subcategory
from tokopaedi.orders
where subcategory = 'Tables';

select distinct customer_name
from tokopaedi.orders
where segment in ('Corporate', 'Home Office') 
and city = 'Los Angels' 
and extract(year from order_date) = 2018;

SELECT DISTINCT city
FROM tokopaedi.orders
WHERE city ILIKE '%Los Angeles%';

SELECT
    city,
    segment,
    COUNT(*) AS total
FROM tokopaedi.orders
WHERE city ILIKE '%Los Angeles%'
  AND segment IN ('Corporate', 'Home Office')
  AND order_date >= '2018-01-01'
  AND order_date < '2019-01-01'
GROUP BY city, segment;

SELECT DISTINCT
    customer_name,
    city,
    segment,
    order_date
FROM tokopaedi.orders
WHERE city = 'Los Angeles'
  AND segment IN ('Corporate', 'Home Office')
  AND order_date >= '2018-01-01'
  AND order_date < '2019-01-01'
ORDER BY customer_name;

SELECT DISTINCT customer_name, order_date, city
FROM tokopaedi.orders
WHERE order_date >= '2014-05-01'
AND order_date < '2014-06-01'
AND city = 'San Francisco'
AND segment = 'Consumer';

select * from tokopaedi.orders 
limit 10

SELECT DISTINCT customer_name, order_date, city
FROM tokopaedi.orders
WHERE order_date >= '2014-05-01'
AND order_date < '2014-06-01'
AND city = 'San Francisco'
AND segment = 'Consumer'
ORDER BY order_date;

--untuk menampilkan rentang penjualan paling awal dan paling akhir
SELECT
    MIN(order_date) AS tanggal_awal,
    MAX(order_date) AS tanggal_akhir,
    COUNT(*) AS total_data
FROM tokopaedi.orders;

--query untuk melihat data penjualan kota tertentu, periode tertentu diurutkan berdasarkan nilai kerugian dari yg paling besar
SELECT DISTINCT order_date, city, profit
FROM tokopaedi.orders
WHERE order_date >= '2018-01-01'
AND order_date < '2020-01-01'
AND city = 'Los Angeles'
AND profit < '0'
order by profit asc ;

--query untuk melihat data penjualan kota tertentu, periode tertentu diurutkan berdasarkan nilai keuntungan dari yg paling besar
SELECT DISTINCT order_date, city, profit 
FROM tokopaedi.orders
WHERE order_date >= '2018-01-01'
AND order_date < '2018-04-01'
AND city = 'Henderson'
AND profit > '0'
order by profit desc ;

select count (distinct customer_id)
from tokopaedi.orders ;

--membuktikan bahwa satu nama konsumen hanya memiliki satu customer id
SELECT
    customer_name,
    COUNT(DISTINCT customer_id) AS total_customer_id
FROM tokopaedi.orders
GROUP BY customer_name
HAVING COUNT(DISTINCT customer_id) > 1;

--menampilkan bukti seluruh nama konsumen beserta jumlah idnya
SELECT
    customer_name,
    COUNT(DISTINCT customer_id) AS total_customer_id
FROM tokopaedi.orders
GROUP BY customer_name
ORDER BY total_customer_id DESC;

--produk name dengan best selling secara kuantitas
SELECT product_name, 
SUM(quantity) AS total_penjualan
FROM tokopaedi.orders 
GROUP BY product_name
ORDER BY total_penjualan desc;

--produk yg paling merugikan tahun tertentu
SELECT
    product_name,
    SUM(profit) AS total_kerugian
FROM tokopaedi.orders
WHERE order_date >= '2017-01-01'
AND order_date < '2018-01-01'
AND profit < 0
GROUP BY product_name
ORDER BY total_kerugian ASC;

--menampilkan revenue tertinggi berdasarkan kota
SELECT
    city,
    SUM(sales) AS total_revenue
FROM tokopaedi.orders
GROUP BY city
ORDER BY total_revenue DESC
LIMIT 1;

--menghitung rata2 dari spending per konsumen pada kota new york 
WITH kota_tertinggi AS (
    SELECT city
    FROM tokopaedi.orders
    GROUP BY city
    ORDER BY SUM(sales) DESC
    LIMIT 1
),

spending_konsumen AS (
    SELECT
        customer_id, 
        SUM(sales) AS total_spending
    FROM tokopaedi.orders
    WHERE city = (SELECT city FROM kota_tertinggi)
    GROUP BY customer_id
)

SELECT
    AVG(total_spending) AS rata_rata_spending
FROM spending_konsumen;

--menampilkan nama-nama konsumer dengan spending di atas rata-rata pada kota New York
WITH kota_tertinggi AS (
    SELECT city
    FROM tokopaedi.orders
    GROUP BY city
    ORDER BY SUM(sales) DESC
    LIMIT 1
),

spending_konsumen AS (
    SELECT
        customer_id,
        customer_name,
        SUM(sales) AS total_spending
    FROM tokopaedi.orders
    WHERE city = (SELECT city FROM kota_tertinggi)
    GROUP BY customer_id, customer_name
)

--menampilkan total spending dari konsumen di suatu city
SELECT
    customer_name,
    total_spending
FROM spending_konsumen
WHERE total_spending > (
    SELECT AVG(total_spending)
    FROM spending_konsumen
)
ORDER BY total_spending DESC;