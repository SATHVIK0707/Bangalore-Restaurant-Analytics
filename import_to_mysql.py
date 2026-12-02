import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL
from getpass import getpass

# Load CSV
csv_path = "dataset/cleaned/unique_restaurants.csv"
df = pd.read_csv(csv_path)

print("CSV loaded successfully!")
print("Rows:", len(df))

# Get MySQL password securely
password = getpass("Enter your MySQL password: ")

# Create a safe database connection URL
connection_url = URL.create(
    drivername="mysql+pymysql",
    username="sathvik",
    password=password,
    host="127.0.0.1",
    port=3306,
    database="zomato_analytics"
)

engine = create_engine(connection_url)

# Import data
df.to_sql(
    name="restaurants",
    con=engine,
    if_exists="replace",
    index=False,
    chunksize=1000
)

print("Import successful!")

# Verify imported rows
with engine.connect() as connection:
    result = connection.exec_driver_sql(
        "SELECT COUNT(*) FROM restaurants"
    )
    print("Imported rows:", result.scalar())

engine.dispose()