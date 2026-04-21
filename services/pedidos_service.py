from utils.db_helpers import fetch_all

def obtener_pedidos():
    return fetch_all("sp_obtener_pedidos")

from utils.db_helpers import execute_sp

def proceso_completo(data):
    parametros = (
        data["cliente_id"],
        data["direccion"],
        data["total"],
        data["metodo_pago"]
    )

    return execute_sp("sp_proceso_completo", parametros)

def pedidos_por_repartidor(repartidor_id):
    return fetch_all("sp_pedidos_por_repartidor", (repartidor_id,))

def actualizar_estado_entrega(entrega_id, estado):
    return execute_sp("sp_actualizar_estado_entrega", (entrega_id, estado))