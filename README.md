# Ecommerce-Analytics
End-to-end SQL analysis of simulated e-commerce database covering inventory health, customer segmentation, revenue breakdowns, payment KPIs, and relational joins. All queries were written and executed in **MySQL Workbench**.

## Files Included
- **[`SQL PORTFOLIO PROJECT.pdf`](./SQL%20PORTFOLIO%20PROJECT.pdf)** — 11-page report with business questions, queries, and result screenshots
- **[`database_setup.sql.sql`](./database_setup.sql.sql)** — Database and table setup script
- **[`Q1-3.sql`](./Q1-3.sql)** — Queries for Questions 1–3
- **[`Q4-10.sql`](./Q4-10.sql)** — Queries for Questions 4–10

## Business Questions Covered
1. **Active Low-Price Catalog Snapshot** — Filter active budget SKUs (≤ ₹1,000) sorted by lowest stock.
2. **Regional Gold Customer Footprint** — List unique city/state markets for Gold-tier customers.
3. **Top High-Value Orders** — Identify the top 10 orders (≥ ₹8,000) and their operational status.
4. **Product Stock Health & Gross Unit Margin** — Compute unit margins and classify SKUs as `CRITICAL`, `LOW`, or `HEALTHY`.
5. **Customer Privacy & Masked Phone Display** — Mask phone numbers while retaining the last 4 digits.
6. **Monthly Order Revenue & Fee Breakdown** — Aggregate monthly subtotal, shipping, tax, and order totals.
7. **Overall Payments Summary** — Calculate `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX` across 120 payments (₹5,45,613.65 total).
8. **Order Customer Lookup** — `INNER JOIN` orders with customers to link transactions with buyer identity and loyalty tier.
9. **Product Category Check** — `INNER JOIN` active products with categories to audit pricing.
10. **Order Payment Status** — `LEFT JOIN` orders with payments to track `Paid`, `Pending`, `Refunded`, and `Failed` orders.

## Tools & Skills
- **MySQL Workbench** · `INNER JOIN` · `LEFT JOIN` · `GROUP BY` · `CASE` · Aggregates · String & Date Functions
```[cite: 70]

## Usage & Rights
© 2026 Kartik Rautela. All rights reserved. Shared for portfolio review and reference only; please do not copy, redistribute, or reuse without permission.
