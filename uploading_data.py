import pandas as pd
from sqlalchemy import create_engine
import urllib


server = 'enter server name'
database = 'database name'

params = urllib.parse.quote_plus(
    f'DRIVER={{ODBC Driver 17 for SQL Server}};'
    f'SERVER={server};'
    f'DATABASE={database};'
    f'Trusted_Connection=yes;')

engine = create_engine(f"mssql+pyodbc:///?odbc_connect={params}")

df_csv = pd.read_csv('Fact_game_absolute_final.csv')

# df_tsv = pd.read_csv('product.tsv', sep=',')
#
# df_txt = pd.read_csv('rating.txt', sep=',')

df_csv.to_sql(name='Fact_game', con=engine, if_exists='append', index=False)
print("CSV loaded successfully.")

# df_tsv.to_sql(name='product', con=engine, if_exists='append', index=False)
# print("TSV loaded successfully.")

# df_txt.to_sql(name='', con=engine, if_exists='append', index=False)
# print("TXT loaded successfully.")

