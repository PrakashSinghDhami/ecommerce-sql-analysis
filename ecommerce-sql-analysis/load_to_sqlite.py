"""Load the Olist CSV files into a local SQLite database (olist.db).
Usage: python load_to_sqlite.py --data-dir data
Put the downloaded Olist CSVs inside the `data/` folder first.
"""
import argparse, sqlite3, os
import pandas as pd

FILES = {
    "olist_orders_dataset.csv": "orders",
    "olist_customers_dataset.csv": "customers",
    "olist_order_items_dataset.csv": "order_items",
    "olist_order_payments_dataset.csv": "order_payments",
    "olist_order_reviews_dataset.csv": "order_reviews",
    "olist_products_dataset.csv": "products",
    "product_category_name_translation.csv": "product_category_name_translation",
}

ap = argparse.ArgumentParser()
ap.add_argument("--data-dir", default="data")
ap.add_argument("--db", default="olist.db")
args = ap.parse_args()

con = sqlite3.connect(args.db)
for fname, table in FILES.items():
    path = os.path.join(args.data_dir, fname)
    if not os.path.exists(path):
        print(f"MISSING: {path}"); continue
    df = pd.read_csv(path)
    df.to_sql(table, con, if_exists="replace", index=False)
    print(f"Loaded {table}: {len(df):,} rows")
con.execute("CREATE INDEX IF NOT EXISTS ix_orders_cust ON orders(customer_id)")
con.execute("CREATE INDEX IF NOT EXISTS ix_pay_order ON order_payments(order_id)")
con.execute("CREATE INDEX IF NOT EXISTS ix_rev_order ON order_reviews(order_id)")
con.commit(); con.close()
print("Done ->", args.db)
