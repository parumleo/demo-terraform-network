#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
REGION=$(terraform output -raw region)
APP_ID=$(terraform output -raw app_instance_id)
WORKER_IP=$(terraform output -raw worker_private_ip)

echo "App: $APP_ID | Worker private IP: $WORKER_IP | Region: $REGION"
echo "Starting Session Manager on the app; run the curl command shown below."
echo "Inside the instance: curl -i --connect-timeout 3 --max-time 8 http://$WORKER_IP:9090/health"
aws ssm start-session --region "$REGION" --target "$APP_ID"
