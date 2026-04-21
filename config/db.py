# CONEXIÓN PARA LA BASE DE DATOS
import pyodbc
from config.config import Config

def conexion_db():
    try:
        # Debug temporal - bórralo después
        print(f"DRIVER: '{Config.DB_DRIVER}'")
        print(f"SERVER: '{Config.DB_SERVER}'")
        print(f"DATABASE: '{Config.DB_NAME}'")
        print(f"USER: '{Config.DB_USER}'")
        conexion = pyodbc.connect(
            f"DRIVER={Config.DB_DRIVER};"
            f"SERVER=127.0.0.1,1433;"
            f"DATABASE={Config.DB_NAME};"
            f"UID={Config.DB_USER};"
            f"PWD={Config.DB_PASSWORD};"
            "TrustServerCertificate=yes;"
        )
        return conexion
    except Exception as e:
        print("Error al conectar a BD", e)
        return None