import sqlite3
import pandas as pd

df_tx = pd.read_csv("data/transactions.csv")

conn = sqlite3.connect(":memory:")
df_tx.to_sql("transactions", conn, index=False, if_exists="replace")

with open("sql/rfm_segmentation.sql", "r", encoding="utf-8") as f:
    sql_query = f.read()

df_rfm = pd.read_sql_query(sql_query, conn)
conn.close()

df_rfm.to_csv("output/rfm_segments.csv", index=False)

summary = df_rfm.groupby("customer_segment").agg(
    jumlah_pelanggan=("customer_id", "count"),
    rata_rata_recency_hari=("recency_days", "mean"),
    rata_rata_frekuensi=("frequency_count", "mean"),
    total_revenue=("monetary_value", "sum")
).reset_index()

summary["persentase_pelanggan"] = (summary["jumlah_pelanggan"] / len(df_rfm) * 100).round(1)
summary["persentase_revenue"] = (summary["total_revenue"] / summary["total_revenue"].sum() * 100).round(1)
summary = summary.sort_values("total_revenue", ascending=False)

print("\n=== RINGKASAN SEGMENTASI PELANGGAN RFM ===")
print(summary.to_string(index=False))
print("\nSUKSES! Hasil tersimpan di: output/rfm_segments.csv")
