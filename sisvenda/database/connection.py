import sqlite3
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
DATABASE_PATH = BASE_DIR / "sistemavendas.db"
SCHEMA_PATH = BASE_DIR / "schema.sql"ng 

def get_connetion():
""Estabelecer uma conexão com o banco de dados SQLite.
    conn =lite3.connect(DATABASE_PATH)
    #Prmite acessar os resultados com dicionáios
    conn.row_fatory = sqlite3.Row 
    Ativa o suporte a chaves estrageiras
    conn.execute("PRAGMA foreing_keys = ON")
    return conn