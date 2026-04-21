from flask import Blueprint, jsonify, request
from services.pedidos_service import obtener_pedidos, proceso_completo, pedidos_por_repartidor, actualizar_estado_entrega
from utils.db_helpers import execute_sp


pedido_bp = Blueprint('pedidos', __name__)

@pedido_bp.route('/pedidos', methods=['GET'])
def get_pedidos():
    pedidos = obtener_pedidos()
    return jsonify(pedidos), 200



@pedido_bp.route('/proceso-completo', methods=['POST'])
def proceso_completo():
    try:
        data = request.json

        print("DATA RECIBIDA:", data)  

        resultado = execute_sp("sp_proceso_completo", (
            data["cliente_id"],
            data["direccion"],
            data["total"],
            data["metodo_pago"]
        ))

        print("RESULTADO SP:", resultado)  

        return jsonify({"mensaje": "Proceso completado"}), 200

    except Exception as e:
        print("ERROR EN PROCESO:", e)  
        return jsonify({"error": str(e)}), 500

@pedido_bp.route('/pedidos/repartidor/<int:id>', methods=['GET'])
def pedidos_repartidor(id):
    data = pedidos_por_repartidor(id)
    return jsonify(data)

@pedido_bp.route('/entregas/estado', methods=['PUT'])
def actualizar_estado():
    data = request.get_json()
    print("Data Recibida: ", data)

    entrega_id = data.get("entrega_id")
    estado = data.get("estado")

    resultado = actualizar_estado_entrega(entrega_id, estado)

    if resultado:
        return jsonify({"mensaje": "Estado actualizado"}), 200
    else:
        return jsonify({"error": "Error"}), 500
    
@pedido_bp.route('/pedidos/cliente/<int:id>', methods=['GET'])
def pedidos_cliente(id):
    resultado = execute_sp("sp_obtener_pedidos_cliente", (id,))
    return jsonify(resultado), 200