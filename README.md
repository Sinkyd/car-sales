# car-sales
📊 Car Sales Analysis Report
1. Overview

This project analyzes car sales data to uncover insights related to pricing, profitability, and promotional performance. The dataset includes individual car sales records with detailed attributes such as model, condition, selling price, and date.

2. Average Unit Sales Price

The average unit sales price for this product across the entire dataset is:

💰 13,611.36

This represents the overall mean selling price of a single unit, calculated across all recorded transactions.

3. Daily % Gross Profit

The Daily % Gross Profit was calculated for each individual car sale using the formula:

\text{Daily % Gross Profit} = \frac{\text{Selling Price} - \text{MMR}}{\text{Selling Price}} \times 100

Each record in the dataset includes this metric. It measures how much profit percentage was earned on each car sale relative to its market price.
Example values for the first 5 entries can be found in the project’s DataFrame output.

4. Daily % Gross Profit per Unit

The Daily % Gross Profit per Unit extends the above calculation on a per-unit basis, allowing for detailed profitability tracking by day or product.
It is also available in the DataFrame and used in further analysis.

5. Price Elasticity of Demand (PED) during Promotional Periods

Promotional periods were identified as any days where the Daily Sales Price per Unit was more than one standard deviation below the average daily price.
Consecutive promotional days were grouped into promotional periods for analysis.

📈 Price Elasticity Results
Period	Promo Start	Promo End	Avg Promo Price	Avg Promo Quantity	Avg Non-Promo Price	Avg Non-Promo Quantity	PED
1	2014-01-01	2014-01-08	2,408.33	18	21,126.85	27	0.38
2	2014-01-29	2014-01-29	450.00	1	N/A	N/A	N/A
3	2014-12-16	2015-07-09	2,038.29	79,779	18,920.00	20	-4,469.45
🧩 Interpretation

The PED results appear mixed or inconclusive, suggesting that the product’s performance during promotional pricing periods cannot be conclusively classified as better or worse.
The large negative elasticity in Period 3 may indicate data anomalies or unusually high sales volumes at extreme discounts.

6. Daily Sales Price per Unit Over Time

The chart daily_sales_price_over_time.json visualizes how the Daily Sales Price per Unit fluctuated over time.

This visualization helps to:

Identify seasonal pricing trends

Observe responses to promotions

Detect market value shifts for the product

"daily_sales_price_over_time.json"

7. Key Takeaways

The average price per unit was stable overall, but promotional pricing showed inconsistent demand responses.

Profitability metrics such as Daily % Gross Profit reveal clear differences between vehicle types and sale dates.

Price elasticity should be further analyzed using cleaned promotional data to verify extreme results.
