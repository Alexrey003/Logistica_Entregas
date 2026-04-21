# DEPENDENCIAS
from flask import Flask, render_template
from flask_cors import CORS
from config.db import conexion_db
from routes.clientes_routes import cliente_bp
from routes.repartidores_routes import repartidor_bp
from routes.pedidos_routes import pedido_bp

app = Flask(__name__)
CORS(app)

app.register_blueprint(cliente_bp)
app.register_blueprint(repartidor_bp)
app.register_blueprint(pedido_bp)

@app.route('/')
def home():
    return render_template("login.html")

@app.route('/dashboard_admin')
def dashboard():
    return render_template("dashboard_admin.html")

@app.route('/dashboard_repartidor')
def dashboard_repartidor():
    return render_template("dashboard_repartidor.html")

@app.route('/login_cliente')
def login_cliente():
    return render_template("login_cliente.html")

@app.route('/dashboard_cliente')
def dashboard_cliente():
    return render_template("dashboard_cliente.html")

@app.route('/registro_cliente')
def registro_cliente():
    return render_template("registro_cliente.html")

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
    
