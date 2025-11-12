Zara Sales Analysis (EDA & Dashboard)

📖 Overview

This project analyzes Zara’s product-level sales data to uncover insights into pricing, promotions, seasonality, and product performance.
It combines PostgreSQL for data cleaning and transformation with Excel for visualization and dashboarding.

The goal is to identify what drives Zara’s sales performance across product categories, materials, seasons, and regions — and to showcase a complete data analytics pipeline from raw data to business insights.

⚙️ Tools & Technologies

PostgreSQL – for data import, cleaning, and transformation

Excel – for pivot analysis and interactive dashboard

SQL – for data modeling and creating analysis-ready views

PivotTables – for aggregation and slicing

GitHub – for version control and documentation

🧱 Project Structure
Zara-Sales-EDA/
├── data/
│ ├── zara_raw.csv
│ └── zara_sales_clean.csv
├── SQL/
│ ├── 01_create_raw.sql
│ ├── 02_cleaning.sql
│ ├── 03_view.sql
│ └── 04_export.sql
├── dashboard/
│ └── Zara_Sales_Dashboard_Final.xlsx
└── README.md

🧮 Process Summary

1. Data Import

Imported raw sales data (zara_raw.csv) into PostgreSQL using the \copy command.

All fields initially stored as TEXT for safe import.

2. Data Cleaning (SQL)

Dropped unwanted columns (url, description).

Trimmed whitespaces and standardized text fields.

Converted numeric fields to correct data types (price, sales_volume).

Converted promotion and seasonal columns to boolean (TRUE/FALSE).

Normalized section names (MAN → Men, WOMAN → Women).

Added constraints and indexes for data consistency.

Created a view v_zara_sales_clean for analysis-ready export.

3. Data Export

Exported the cleaned dataset to zara_sales_clean.csv for Excel analysis.

4. Dashboard Creation

Built multiple pivot tables to analyze revenue, sales volume, and promotions.

Connected all pivot tables to common slicers for interactivity.

Created KPI metrics and visuals covering:

Revenue by Product Category

Revenue by Section (Gender)

Top 10 Products by Revenue

Revenue Impacted by Promotion

Product Performance by Season

Revenue by Material

Revenue by Product Origin

🔍 Key Insights

Total Revenue: $884.6M from 22.2M units (avg. price ~$42).

Jackets dominate revenue (>55%), followed by sweaters and t-shirts.

Women’s section contributes ~68% of total revenue — strongest segment.

Promotional products account for 42% of items and ~50% of revenue.

Autumn shows highest seasonal demand; Summer lowest.

Cotton, Wool, and Wool Blend drive >50% of material-based revenue.

China, Bangladesh, and India collectively generate >55% of revenue by origin.

🧠 Business Recommendations

Optimize promotions for high-performing categories (jackets, outerwear) while maintaining margins.

Align production with peak seasonal demand (Autumn/Winter).

Invest in Women’s segment for new collections and online marketing.

Standardize material sourcing (cotton/polyester) for consistent quality and cost control.

🚀 Key Takeaways

This project demonstrates:

End-to-end SQL + Excel data analytics workflow.

Business insight generation through structured EDA.

Dashboard storytelling using clean KPIs and visuals.

📊 Dashboard Preview

![alt text](<Screenshot 2025-11-12 152349.png>)
![alt text](<Screenshot 2025-11-12 152404.png>)
![alt text](<Screenshot 2025-11-12 152421.png>)
![alt text](<Screenshot 2025-11-12 154744.png>)
![alt text](<Screenshot 2025-11-12 154956.png>)

🧑‍💻 Author

Kevin Furtheric Victor
📍 Toronto, Canada
🎓 Postgraduate Diploma in Mobile Solutions Development, Conestoga College
📧 ffurtheric@gmail.com
]
💼 LinkedIn profile - https://www.linkedin.com/in/kevin-furtheric-victor-402a44346/
