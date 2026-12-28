# ShopLens Week 4 — Sales Analytics Report

![ER Diagram](er_diagram.png)

## Executive Summary
- **Data Scope:** 207 customers, 20 products, 1,160 orders, 2,968 order items.
- **Views Reused:** `monthly_revenue` and `customer_summary`.
- **Headline Finding:** Revenue is heavily concentrated in **Electronics (77.39%)** and **Repeat Customers (201 of 207 total customers; 98.05% of ordering customers)**, peaking in **July 2026 (5,787,800.00)** before cooling off in late 2026.

## Questions, Results & Recommendations

### 1. Top 5 Products by Revenue (Q1)
| Rank | Product | Category | Units Sold | Revenue |
| :--- | :--- | :--- | ---: | ---: |
| 1 | Laptop | Electronics | 322 | 17,710,000.00 |
| 2 | Smartphone | Electronics | 372 | 9,300,000.00 |
| 3 | Cookware Set | Home & Kitchen | 385 | 1,732,500.00 |
| 4 | Smartwatch | Electronics | 383 | 1,340,500.00 |
| 5 | Mixer Grinder | Home & Kitchen | 355 | 1,242,500.00 |

- **Recommendation:** Protect safety stock on Laptops, Smartphones, and Cookware Sets, and test high-margin accessories/warranty bundles at checkout.
![Q1 Top Products](q1_top_products.png)

### 2. Revenue & Share by Product Category (Q2)
| Category | Revenue | Share (%) |
| :--- | ---: | ---: |
| Electronics | 29,414,600.00 | 77.39 |
| Home & Kitchen | 4,371,103.00 | 11.50 |
| Clothing | 3,189,390.00 | 8.39 |
| Books | 1,032,650.00 | 2.72 |

- **Recommendation:** Diversify marketing spend into Home & Kitchen and Clothing so overall revenue is less exposed to Electronics price or supply swings.

### 3. Best-Selling Month (Q3)
- **Result:** **2026-07-01** was the best-selling month with **141 orders**, **109 active customers**, and **5,787,800.00** in gross revenue.
- **Recommendation:** Plan campaigns, ad budgets, and inventory buffers 3–4 weeks ahead of mid-year peak demand.

### 4. Month-over-Month Revenue Growth (Q4)
| Month | Gross Revenue | Previous Month | MoM Growth (%) |
| :--- | ---: | ---: | ---: |
| 2026-03-01 | 4,194,234.00 | — | — |
| 2026-04-01 | 4,375,100.00 | 4,194,234.00 | 4.31 |
| 2026-05-01 | 4,773,853.00 | 4,375,100.00 | 9.11 |
| 2026-06-01 | 4,750,102.00 | 4,773,853.00 | 0.33 (per screenshot) |
| 2026-07-01 | 5,787,800.00 | 4,758,102.00 (per screenshot) | 21.64 |
| 2026-08-01 | 4,952,089.00 | 5,787,800.00 | -14.44 |
| 2026-09-01 | 4,715,580.00 | 4,952,089.00 | -4.78 |
| 2026-10-01 | 4,450,985.00 | 4,715,580.00 | -5.61 |

- **Recommendation:** Run retention and reactivation promos in August–October to offset the post-July pullback.
![Q4 MoM Growth](q4_mom_growth.png)

### 5. Repeat-Customer Rate (Q5)
- **Result:** **201 repeat customers** out of **205 ordering customers** (**98.05%** repeat-customer rate).
- **Recommendation:** Introduce a tiered VIP/loyalty program to reward high-frequency buyers and protect retention.

### 6. Average Order Value (Q6)
- **Result:** **32,765.30** average order value across **1,160 orders**.
- **Recommendation:** Offer free shipping or small add-on perks slightly above AOV to lift basket size.

### 7. Top 10 Customers by Total Spend (Q7)
| Rank | Customer | City | Orders | Total Spend |
| :--- | :--- | :--- | ---: | ---: |
| 1 | Customer 185 | Kolkata | 11 | 723,178.00 |
| 2 | Customer 187 | Kolkata | 8 | 575,335.00 |
| 3 | Customer 182 | Pune | 5 | 546,589.00 |
| 4 | Customer 178 | Patna | 10 | 539,787.00 |
| 5 | Customer 126 | Patna | 9 | 532,877.00 |
| 6 | Customer 47 | Lucknow | 8 | 513,182.00 |
| 7 | Customer 35 | Bengaluru | 8 | 502,087.00 |
| 8 | Customer 133 | Mumbai | 8 | 488,536.00 |
| 9 | Customer 191 | Mumbai | 8 | 485,291.00 |
| 10 | Customer 84 | Ahmedabad | 5 | 474,291.00 |

- **Recommendation:** Assign priority support or early-access drops to top spenders in Kolkata, Patna, Mumbai, and Pune.

### 8. Revenue by City (Q8)
| City | Customers | Orders | Total Revenue |
| :--- | ---: | ---: | ---: |
| Bengaluru | 27 | 174 | 6,401,610.00 |
| Pune | 32 | 174 | 6,152,825.00 |
| Mumbai | 21 | 105 | 4,284,372.00 |
| Patna | 32 | 162 | 4,127,291.00 |
| Kolkata | 19 | 118 | 4,014,149.00 |
| Delhi | 17 | 108 | 3,890,699.00 |
| Jaipur | 20 | 101 | 3,139,741.00 |
| Lucknow | 19 | 104 | 3,104,565.00 |
| Ahmedabad | 20 | 114 | 2,892,491.00 |

- **Recommendation:** Double down on localized campaigns in Bengaluru and Pune, and test conversion improvements in high-customer cities like Patna.

### 9. Lowest Order-Volume Products / Tail Movers (Q9)
- **Result:** No products had zero orders; the lowest unit volumes were **Electric Kettle (320 units, 384,000.00)**, **Sneakers (321 units, 962,679.00)**, **Laptop (322 units, 17,710,000.00)**, **Web Development (348 units, 174,000.00)**, and **Jeans (349 units, 523,151.00)**.
- **Recommendation:** Separate low-unit high-ticket items (like Laptops) from true slow movers, and use bundles or promos on lower-revenue tail SKUs.

### 10. Customer Segments (Q10)
| Segment | Customers | Avg Spend |
| :--- | ---: | ---: |
| Repeat (2+) | 201 | 188,858.97 |
| One-Time | 4 | 11,772.75 |
| No Orders | 2 | 0.00 |

- **Recommendation:** Send targeted second-order incentives to the 4 one-time buyers and onboarding nudges to the 2 inactive accounts.
```[cite: 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
![Q10 Customer Segments](q10_customer_segments.png)
