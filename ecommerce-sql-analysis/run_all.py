"""Run every .sql file in /sql against olist.db, print results and save them to /outputs as CSV.
Use these CSVs/screenshots for your README insights."""
import sqlite3, glob, os
import pandas as pd

con = sqlite3.connect("olist.db")
os.makedirs("outputs", exist_ok=True)
for f in sorted(glob.glob("sql/*.sql")):
    name = os.path.splitext(os.path.basename(f))[0]
    df = pd.read_sql_query(open(f).read(), con)
    df.to_csv(f"outputs/{name}.csv", index=False)
    print(f"\n=== {name} ===")
    print(df.head(15).to_string(index=False))
