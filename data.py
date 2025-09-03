# import psycopg2
# from tabulate import tabulate  # for pretty printing (pip install tabulate)

# # Database connection details
# DB_HOST = "localhost"
# DB_PORT = "5432"
# DB_NAME = "mydatabase"
# DB_USER = "myuser"
# DB_PASSWORD = "mypassword"

# def show_tables_with_data():
#     try:
#         # Connect to PostgreSQL
#         conn = psycopg2.connect(
#             host=DB_HOST,
#             port=DB_PORT,
#             dbname=DB_NAME,
#             user=DB_USER,
#             password=DB_PASSWORD
#         )
#         cur = conn.cursor()

#         # Get all tables in the public schema
#         cur.execute("""
#             SELECT table_name 
#             FROM information_schema.tables 
#             WHERE table_schema = 'public'
#             ORDER BY table_name;
#         """)
#         tables = cur.fetchall()

#         if not tables:
#             print("No tables found in the database.")
#         else:
#             for table in tables:
#                 table_name = table[0]
#                 print(f"\n📌 Table: {table_name}")

#                 # Fetch all data
#                 cur.execute(f'SELECT * FROM "{table_name}";')
#                 rows = cur.fetchall()
#                 colnames = [desc[0] for desc in cur.description]

#                 if rows:
#                     print(tabulate(rows, headers=colnames, tablefmt="psql"))
#                 else:
#                     print("   (empty table)")

#         cur.close()
#         conn.close()

#     except Exception as e:
#         print("Error:", e)


# if __name__ == "__main__":
#     show_tables_with_data()


######################
import psycopg2
import time

def get_connection():
    while True:
        try:
            conn = psycopg2.connect(
                host="postgres",
                port=5432,
                database= "ecommerce",
                user="admin12",
                password="admin123"
            )
            print("✅ Connected to Postgres")
            return conn
        except psycopg2.OperationalError as e:
            print("⏳ Postgres not ready yet, retrying in 3s...")
            time.sleep(3)

def fetch_all():
    conn = get_connection()
    cur = conn.cursor()

    cur.execute("""
        SELECT table_schema, table_name
        FROM information_schema.tables
        WHERE table_schema NOT IN ('information_schema', 'pg_catalog');
    """)
    tables = cur.fetchall()

    for schema, table in tables:
        print(f"\n📊 {schema}.{table}")
        cur.execute(f"SELECT * FROM {schema}.{table};")
        rows = cur.fetchall()
        for row in rows:
            print(row)

    cur.close()
    conn.close()

if __name__ == "__main__":
    fetch_all()
