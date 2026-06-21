import os
import pandas as pd
import matplotlib.pyplot as plt
import pymysql
os.makedirs("charts", exist_ok=True)
# Connect to database
connection = pymysql.connect(
    host="127.0.0.1",
    user="root",
    password="",
    database="electrical_sales.db"
)

def create_bar_chart(query, x_col, y_col, title, xlabel, ylabel, filename):
    df = pd.read_sql(query, connection)
    print("\n" + title)
    print(df)
    print(df.columns)

    plt.figure(figsize=(8, 5))
    plt.bar(df[x_col], df[y_col])
    plt.title(title)
    plt.xlabel(xlabel)
    plt.ylabel(ylabel)
    plt.xticks(rotation=30)
    plt.tight_layout()
    plt.savefig(f"charts/{filename}", dpi=300)
    plt.show()

def create_horizontal_bar_chart(query, x_col, y_col, title, xlabel, ylabel, filename):
    df = pd.read_sql(query, connection)
    print("\n" + title)
    print(df)
    print(df.columns)

    plt.figure(figsize=(8, 5))
    plt.barh(df[x_col], df[y_col])
    plt.title(title)
    plt.xlabel(xlabel)
    plt.ylabel(ylabel)
    plt.tight_layout()
    plt.savefig(f"charts/{filename}", dpi=300)
    plt.show()

def create_pie_chart(query, label_col, value_col, title, filename):
    df = pd.read_sql(query, connection)
    print("\n" + title)
    print(df)
    print(df.columns)

    plt.figure(figsize=(7, 7))
    plt.pie(df[value_col], labels=df[label_col], autopct="%1.1f%%")
    plt.title(title)
    plt.tight_layout()
    plt.savefig(f"charts/{filename}", dpi=300)
    plt.show()

# 1. Revenue by Brand
create_bar_chart(
    query="SELECT * FROM revenuebybrand",
    x_col="Brand",
    y_col="Revenue",
    title="Revenue by Brand",
    xlabel="Brand",
    ylabel="Revenue (SAR)",
    filename="revenue_by_brand.png"
)
# 2. Revenue by Region
create_bar_chart(
    query="SELECT * FROM revenuebyregion",
    x_col="Region",
    y_col="Revenue",
    title="Revenue by Region",
    xlabel="Region",
    ylabel="Revenue (SAR)",
    filename="revenue_by_region.png"
)

# 3. Revenue by Category
create_bar_chart(
    query="SELECT * FROM `revenue by category`",
    x_col="Category",
    y_col="Revenue",
    title="Revenue by Category",
    xlabel="Category",
    ylabel="Revenue (SAR)",
    filename="revenue_by_category.png"
)

# 4. Profit by Brand
create_bar_chart(
    query="SELECT * FROM `profit by brand`",
    x_col="Brand",
    y_col="Profit",
    title="Profit by Brand",
    xlabel="Brand",
    ylabel="Profit (SAR)",
    filename="profit_by_brand.png"
)

# 5. Profit by Category
create_bar_chart(
    query="SELECT * FROM profitbycategory",
    x_col="Category",
    y_col="Profit",
    title="Profit by Category",
    xlabel="Category",
    ylabel="Profit (SAR)",
    filename="profit_by_category.png"
)

# 6. Top Products
create_horizontal_bar_chart(
    query="SELECT * FROM `top products`",
    x_col="Product",
    y_col="Revenue",
    title="Top Products by Revenue",
    xlabel="Revenue (SAR)",
    ylabel="Product",
    filename="top_products.png"
)

# 7. Top Brands
create_bar_chart(
    query="SELECT * FROM topbrands",
    x_col="Brand",
    y_col="Revenue",
    title="Top Brands by Revenue",
    xlabel="Brand",
    ylabel="Revenue (SAR)",
    filename="top_brands.png"
)

# 8. Average Energy Saving
create_bar_chart(
    query="SELECT * FROM avgenergysaving",
    x_col="Category",
    y_col="AvgSaving",
    title="Average Energy Saving by Category",
    xlabel="Category",
    ylabel="Energy Saving (%)",
    filename="avg_energy_saving.png"
)

# 9. Pie Chart - Revenue Share by Category
create_pie_chart(
    query="SELECT * FROM `revenue by category`",
    label_col="Category",
    value_col="Revenue",
    title="Revenue Share by Category",
    filename="revenue_share_by_category.png"
)

connection.close()

print("\nAll charts created successfully!")


