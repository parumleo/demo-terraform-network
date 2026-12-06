#!/bin/bash
set -euo pipefail
cat >/opt/demo-worker.py <<'PY'
from http.server import BaseHTTPRequestHandler, HTTPServer

class WorkerHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            body = b'{"service":"worker","status":"ok"}\n'
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)
        else:
            self.send_error(404)

HTTPServer(("0.0.0.0", 9090), WorkerHandler).serve_forever()
PY
cat >/etc/systemd/system/demo-worker.service <<'UNIT'
[Unit]
Description=demo training worker health endpoint
After=network-online.target
Wants=network-online.target
[Service]
ExecStart=/usr/bin/python3 /opt/demo-worker.py
Restart=always
RestartSec=2
[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable --now demo-worker.service
