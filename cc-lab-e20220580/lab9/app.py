
from flask import Flask
from datetime import datetime, timezone
import socket

app = Flask(__name__)


@app.route("/")
def home():
    return {
        "application": "ECS Demo Application",
        "hostname": socket.gethostname(),
        "message": "Hello from Amazon ECS!",
        "status": "running",
        "timestamp": datetime.now(timezone.utc).isoformat()
    }


@app.route("/health")
def health():
    return {
        "status": "healthy"
    }


@app.route("/info")
def info():
    return {
        "application": "ECS Demo",
        "container": socket.gethostname(),
        "platform": "AWS Fargate",
        "port": 5000
    }


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
