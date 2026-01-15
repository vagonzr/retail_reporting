[mavenanalytics]: https://mavenanalytics.io/
[dataset]: https://mavenanalytics.io/data-playground/global-electronics-retailer

# Retail Sales Performance Analysis
![logo](Logo.png)

NexusMart is a global, technology-driven retail company specializing in consumer electronics, smart devices, and digital lifestyle products. Founded with the goal of connecting consumers with innovative technology, NexusMart operates both physical stores and an online sales channel across multiple countries and regions.

As the company expanded internationally, NexusMart invested heavily in data infrastructure to better understand customer behavior, product performance, and operational efficiency across markets. However, rapid growth led to inconsistent reporting practices, and limited visibility into key performance indicators at a global level.

This project analyzes transactional retail sales data with the objective of understanding how sales and profitability evolved between 2016 and 2023. The analysis evaluates NexusMart’s sales and profitability performance in the technology retail sector by identifying trends, products, and regions that explain revenue growth or decline, in order to support executive decision-making.

The dashboard is designed with a C-level perspective, focusing on revenue growth, margin optimization, channel performance, and strategic product and regional insights.

## Executive Summary
>***insigts de cada categoría***

#### Sales trends
How do sales and profitability evolve over time and by sales channel?

- Total Revenue (USD)
- Total Profit (USD)
- Profit Margin (%)
- Revenue Growth (MoM / YoY)
- Revenue by Channel (Online vs Physical)
- Average Order Value (AOV)

#### Product performance
Which products and categories drive or erode profitability?

- Revenue by Category / Subcategory
- Profit & Margin by Product
- Top / Bottom Products
- Revenue vs Profit Relationship

#### Geographical performance
Which regions and stores explain business performance?

- Revenue by Region / State
- Profit Margin by Region
- Revenue Growth YoY by Region
- Store-Level Performance

---

## Recommendations


---
## Note
This project is part of a professional BI & Analytics portfolio, demonstrating end-to-end analytical thinking: from business framing and data modeling to metric definition, visualization, and executive storytelling.

### Data & Methodology (Brief)

```
            Customers
                 |
    Products — Sales — Stores
                 |
                Date
```

- Data sourced from a multi-table retail dataset (sales, customers, products, stores)
- Incremental loading implemented to support scalable ingestion
- Data quality checks applied to ensure analytical reliability
- Analysis performed using SQL (MySQL)

### Repository Structure
```text
/sql        → Data ingestion, incremental load, and analysis queries
/docs       → Technical documentation
/images     → Charts and visual outputs