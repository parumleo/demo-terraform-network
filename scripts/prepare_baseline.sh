#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if [[ -f terraform.tfstate ]] || [[ -f terraform.tfstate.backup ]]; then
  echo "Local Terraform state detected. Do not rerun against a populated environment." >&2
  exit 1
fi

if [[ ! -f security-groups.tf ]]; then
  echo "Missing security-groups.tf" >&2
  exit 1
fi

cp security-groups.tf setup/security-groups.pending.tf
cleanup() {
  cp setup/security-groups.pending.tf security-groups.tf
}
trap cleanup EXIT

cp setup/security-groups.baseline.tf security-groups.tf
terraform init
terraform fmt
terraform validate

echo "About to create TWO billable EC2 instances, security groups and IAM resources."
echo "Use a disposable AWS account with a default VPC. Type DEPLOY to continue:"
read -r answer
[[ "$answer" == "DEPLOY" ]] || exit 1

terraform apply
echo "Baseline deployed. The pending, failing network update will be restored."
echo "Wait for the EC2 instances to register in Systems Manager before recording."
