from utils.db_helpers import fetch_one

def login_repartidor(data):
    try:
        parametros = (
            data["usuario"],
            data["password"]
        )

        return fetch_one("sp_login_repartidor", parametros)

    except Exception as e:
        print("Error en login:", e)
        return None

from utils.db_helpers import execute_sp

def registrar_repartidor(data):
    parametros = (
        data["nombre"],
        data['licencia'],
        data["telefono"],
        data["usuario"],
        data["contrasena"],
        data["rol"]
    )
    return execute_sp("sp_registrar_repartidor", parametros)