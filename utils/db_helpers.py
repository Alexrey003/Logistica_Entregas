from config.db import conexion_db

def execute_sp(nombre_sp, params=()):
    conn = conexion_db()
    cursor = conn.cursor()

    try:
        query = f"EXEC {nombre_sp} " + ",".join(["?"] * len(params))
        cursor.execute(query, params)

        resultados = []

        if cursor.description:  # 👈 SOLO si hay resultados
            columns = [column[0] for column in cursor.description]

            for row in cursor.fetchall():
                resultados.append(dict(zip(columns, row)))

        conn.commit()
        return resultados

    except Exception as e:
        print("Error ejecutando SP:", e)
        return None

    finally:
        cursor.close()
        conn.close()

def fetch_all(nombre_sp, parametros=()):
    try:
        conexion = conexion_db()
        cursor = conexion.cursor()

        placeholders = ",".join(["?"] * len(parametros))
        query = f"EXEC {nombre_sp} {placeholders}"

        cursor.execute(query, parametros)

        columnas = [column[0] for column in cursor.description]
        resultados = []

        for fila in cursor.fetchall():
            resultados.append(dict(zip(columnas, fila)))

        return resultados

    except Exception as e:
        print("Error en fetch_all:", e)
        return []

    finally:
        cursor.close()
        conexion.close()

def fetch_one(nombre_sp, parametros=()):
    try:
        conexion = conexion_db()
        cursor = conexion.cursor()

        placeholders = ",".join(["?"] * len(parametros))
        query = f"EXEC {nombre_sp} {placeholders}"

        cursor.execute(query, parametros)

        columnas = [column[0] for column in cursor.description]
        fila = cursor.fetchone()

        if fila:
            return dict(zip(columnas, fila))
        return None

    except Exception as e:
        print("Error en fetch_one:", e)
        return None

    finally:
        cursor.close()
        conexion.close()