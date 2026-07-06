from flask import Flask, jsonify

app = Flask(__name__)


@app.route("/")
def index():
    return jsonify({
        "message": "Task Manager SAST API",
        "focus": "SAST with Bandit in DevSecOps pipeline"
    }), 200


@app.route("/health")
def health():
    return jsonify({
        "status": "ok",
        "service": "task-manager-sast"
    }), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
