import os
import socket
from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/health")
def health():
    return jsonify({"status": "healthy", "sandbox": socket.gethostname()}), 200

@app.route("/run-task")
def run_task():
    task_id = os.getenv("TASK_ID", "demo-task-001")
    return jsonify({
        "task_id": task_id,
        "user_uid": os.getuid(),
        "status": "completed",
        "message": "AI code execution finished safely inside isolated sandbox."
    }), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
