from flask import Blueprint, request, jsonify
from services.repartidores_service import login_repartidor, registrar_repartidor

repartidor_bp = Blueprint('repartidores', __name__)

@repartidor_bp.route('/login', methods=['POST'])
def login():
    data = request.json

    if "usuario" not in data or "password" not in data:
        return jsonify({"error": "Faltan datos"}), 400

    repartidor = login_repartidor(data)

    if repartidor:
        return jsonify({
            "mensaje": "Login exitoso",
            "usuario": repartidor
        }), 200
    else:
        return jsonify({"error": "Credenciales incorrectas"}), 401

@repartidor_bp.route('/repartidores', methods=['POST'])
def crear_repartidor():
    data = request.json

    required = ["nombre", "licencia", "telefono", "usuario", "contrasena", "rol"]

    for field in required:
        if field not in data:
            return jsonify({"error": f"Falta {field}"}), 400

    resultado = registrar_repartidor(data)

    if resultado:
        return jsonify({"mensaje": "Repartidor creado"}), 200
    else:
        return jsonify({"error": "Error al crear"}), 500