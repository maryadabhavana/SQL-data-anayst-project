import sqlite3
import pandas as pd

# ============================================
# Load Dataset
# ============================================

FILE_PATH = "data/Dataset for Data Analytics.xlsx"

df = pd.read_excel(FILE_PATH)

print("=" * 60)
print("Dataset Loaded Successfully")
print(df.head())
print("=" * 60)

# ============================================
# Create SQLite Database
# ============================================

conn = sqlite3.connect("data/data_analytics.db")

# Store dataset as SQL table
df.to_sql("orders", conn, if_exists="replace", index=False)

cursor = conn.cursor()

print("Database Created Successfully")

# ============================================
# Helper Function
# ============================================

def execute_query(title, query):

    print("\n" + "=" * 60)
    print(title)
    print("=" * 60)

    result = pd.read_sql_query(query, conn)

    print(result)


# ============================================
# Total Records
# ============================================

execute_query(
    "Total Records",
    """
    SELECT COUNT(*) AS Total_Records
    FROM orders
    """
)

# ============================================
# Display First 10 Rows
# ============================================

execute_query(
    "First 10 Rows",
    """
    SELECT *
    FROM orders
    LIMIT 10
    """
)

# ============================================
# Average of Numeric Columns
# ============================================

numeric_columns = df.select_dtypes(include="number").columns

for column in numeric_columns:

    query = f"""
    SELECT
    AVG([{column}]) AS Average_{column}
    FROM orders
    """

    execute_query(f"Average of {column}", query)

# ============================================
# Maximum Values
# ============================================

for column in numeric_columns:

    query = f"""
    SELECT
    MAX([{column}]) AS Maximum_{column}
    FROM orders
    """

    execute_query(f"Maximum {column}", query)

# ============================================
# Minimum Values
# ============================================

for column in numeric_columns:

    query = f"""
    SELECT
    MIN([{column}]) AS Minimum_{column}
    FROM orders
    """

    execute_query(f"Minimum {column}", query)

# ============================================
# GROUP BY (Categorical Columns)
# ============================================

categorical = df.select_dtypes(include="object").columns

for column in categorical[:3]:

    query = f"""
    SELECT
    [{column}],
    COUNT(*) AS Count
    FROM orders
    GROUP BY [{column}]
    ORDER BY Count DESC
    LIMIT 10
    """

    execute_query(f"Top Values of {column}", query)

# ============================================
# ORDER BY
# ============================================

if len(numeric_columns) > 0:

    column = numeric_columns[0]

    query = f"""
    SELECT *
    FROM orders
    ORDER BY [{column}] DESC
    LIMIT 10
    """

    execute_query(f"Top 10 by {column}", query)

# ============================================
# NULL Values
# ============================================

for column in df.columns:

    query = f"""
    SELECT COUNT(*)
    AS Missing_{column}
    FROM orders
    WHERE [{column}] IS NULL
    """

    execute_query(f"Missing Values in {column}", query)

# ============================================
# Summary
# ============================================

print("\n")
print("=" * 60)
print("SQL ANALYSIS COMPLETED SUCCESSFULLY")
print("=" * 60)

conn.close()
