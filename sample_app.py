from flask import Flask

app = Flask(__name__)

@app.route("/")
def main():
    return "<h1>¡Página web de muestra funcionando para la Evaluación 2!</h1><p>Desplegado con Docker y Jenkins en el puerto 9999.</p>\n"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=9999)
