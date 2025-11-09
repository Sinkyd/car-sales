What is the daily sales price per unit?
SELECT
 
  SUM(sales_amount) / SUM(units_sold) AS daily_sales_price_per_unit
FROM sales
GROUP BY sales_date
ORDER BY sales_date

What is the average unit sales price?
 sales_date,SELECT AVG(try_cast(sellingprice AS DOUBLE)) AS average_unit_sales_price
FROM workspace.car.car_sales_updated

What is the daily % gross profit?

SELECT
  saledate,
  ROUND(
    100 * (AVG(try_cast(sellingprice AS DOUBLE)) - AVG(try_cast(mmr AS DOUBLE))) / AVG(try_cast(mmr AS DOUBLE)),
    2
  ) AS daily_percent_gross_profit
FROM
  workspace.car.car_sales_updated
GROUP BY
  saledate
ORDER BY
  saledate

What is the daily % gross profit per unit?

SELECT
  saledate,
  ROUND(
    100 * (AVG(try_cast(sellingprice AS DOUBLE) - try_cast(mmr AS DOUBLE)) / AVG(try_cast(mmr AS DOUBLE))),
    2
  ) AS daily_percent_gross_profit_per_unit
FROM
  workspace.car.car_sales_updated
GROUP BY
  saledate
ORDER BY
  saledate

-- Pick 3 sample promotion periods (replace with actual promo dates if available)
WITH promo_periods AS (
  SELECT '2025-01-10' AS start_date, '2025-01-20' AS end_date UNION ALL
  SELECT '2025-03-05', '2025-03-15' UNION ALL
  SELECT '2025-06-01', '2025-06-10'
),
promo_sales AS (
  SELECT
    saledate,
    try_cast(sellingprice AS DOUBLE) AS price,
    COUNT(*) AS units_sold
  FROM
    workspace.car.car_sales_updated
  WHERE
    saledate BETWEEN '2025-01-10' AND '2025-01-20'
    OR saledate BETWEEN '2025-03-05' AND '2025-03-15'
    OR saledate BETWEEN '2025-06-01' AND '2025-06-10'
  GROUP BY
    saledate, sellingprice
),
period_stats AS (
  SELECT
    p.start_date,
    p.end_date,
    AVG(s.price) AS avg_price,
    SUM(s.units_sold) AS total_units_sold
  FROM
    promo_periods p
    JOIN promo_sales s ON s.saledate BETWEEN p.start_date AND p.end_date
  GROUP BY
    p.start_date, p.end_date
),
-- Calculate price elasticity of demand for each period (using midpoint formula)
elasticity AS (
  SELECT
    a.start_date,
    a.end_date,
    a.avg_price AS price1,
    a.total_units_sold AS qty1,
    b.avg_price AS price2,
    b.total_units_sold AS qty2,
    ROUND(
      ((b.qty2 - a.qty1) / ((a.qty1 + b.qty2) / 2)) /
      ((b.price2 - a.price1) / ((a.price1 + b.price2) / 2)),
      2
    ) AS price_elasticity_of_demand
  FROM
    period_stats a
    JOIN period_stats b ON a.start_date < b.start_date
  WHERE
    a.start_date IN ('2025-01-10', '2025-03-05', '2025-06-01')
    AND b.start_date IN ('2025-01-10', '2025-03-05', '2025-06-01')
    AND a.start_date != b.start_date
)
SELECT
  start_date,
  end_date,
  price_elasticity_of_demand
FROM
  elasticity
ORDER BY
  start_date


