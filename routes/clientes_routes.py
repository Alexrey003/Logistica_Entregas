from flask import Blueprint, request, jsonify
from services.clientes_service import registrar_cliente, obtener_clientes
from utils.db_helpers import execute_sp


cliente_bp = Blueprint('clientes', __name__)

@cliente_bp.route('/clientes', methods=['POST'])
def crear_cliente():
    data = request.json

    required = [
        "nombre",
        "email",
        "telefono",
        "direccion",
        "tipo_documento",
        "numero_documento"
    ]

    for field in required:
        if field not in data:
            return jsonify({"error": f"Falta {field}"}), 400

    registrar_cliente(data)

    return jsonify({"mensaje": "Cliente registrado"}), 201

@cliente_bp.route('/clientes', methods=['GET'])
def get_clientes():
    clientes = obtener_clientes()
    return jsonify(clientes), 200

@cliente_bp.route('/login_cliente', methods=['POST'])
def login_cliente():
    data = request.json

    resultado = execute_sp("sp_login_cliente", (
        data["nombre"],
        data["documento"]
    ))

    print("RESULTADO SP:", resultado)

    if resultado:
        cliente = resultado[0] if isinstance(resultado, list) else resultado

        return jsonify({
            "mensaje": "Login exitoso",
            "cliente": cliente
        }), 200
    else:
        return jsonify({"error": "Datos incorrectos"}), 401