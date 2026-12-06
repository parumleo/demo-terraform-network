#!/bin/bash
set -euo pipefail
# No inbound listener needed: this instance initiates the worker request.
echo "demo application probe host initialized" > /etc/motd
