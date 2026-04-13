#!/usr/bin/env bash
set -euo pipefail

echo "$(pwd) current Directory"
cd /home/vnc/self-healing-webapp-terraform/

echo "===> Init (no backend, no state changes)"
terraform init -backend=false -input=false -upgrade

echo "===> Format Code"
terraform fmt -recursive

echo "===> Format check"
terraform fmt -check -recursive

echo "===> Validated"
terraform validate

echo "===> Running terraform plan"
terraform plan

echo "===> Done"
