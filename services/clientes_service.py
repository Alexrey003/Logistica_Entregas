from utils.db_helpers import execute_sp, fetch_all

def registrar_cliente(data):
    try:
        parametros = (
            data["nombre"],
            data["email"],
            data["telefono"],
            data["direccion"],
            data["tipo_documento"],
            data["numero_documento"]
        )
        
        resultado = execute_sp("sp_registrar_cliente", parametros)
        
        return resultado
    except Exception as e:
        print("Error en servicio registrar cliente: ", e)
        return None

def obtener_clientes():
    try:
        return fetch_all("sp_obtener_clientes")
    except Exception as e:
        print("Error obteniendo clientes:", e)
        return []

def registrar_cliente(data):
    parametros = (
        data["nombre"],
        data["email"],
        data["telefono"],
        data["direccion"],
        data["tipo_documento"],
        data["numero_documento"]
    )
    return execute_sp("sp_registrar_cliente", parametros)