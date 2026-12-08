import os
import socket
import time
from flask import Flask, jsonify, Response
from prometheus_client import Counter, Histogram, generate_latest, CONTENT_TYPE_LATEST

app = Flask(__name__)

TASKS_TOTAL = Counter(
    "agent_tasks_total",
    "Total AI tasks executed by the sandbox",
    ["task_id", "status"]
)
TASK_DURATION = Histogram(
    "agent_task_duration_seconds",
    "Duration of AI task execution in seconds"
)

@app.route("/health")
def health():
    return jsonify({"status": "healthy", "sandbox": socket.gethostname()}), 200

@app.route("/run-task")
def run_task():
    start = time.time()
    task_id = os.getenv("TASK_ID", "demo-task-001")
    TASKS_TOTAL.labels(task_id=task_id, status="completed").inc()
    TASK_DURATION.observe(time.time() - start)
    return jsonify({
        "task_id": task_id,
        "user_uid": os.getuid(),
        "status": "completed",
        "message": "AI code execution finished safely inside isolated sandbox."
    }), 200

@app.route("/metrics")
def metrics():
    return Response(generate_latest(), mimetype=CONTENT_TYPE_LATEST)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
