#!/usr/bin/env bash
set -euo pipefail
mkdir -p reports

echo "[1/4] Python SAST with Bandit"
bandit -r app -f json -o reports/bandit-report.json || true

echo "[2/4] Python dependency scan with pip-audit"
pip-audit -r requirements.txt -f json -o reports/pip-audit-report.json || true

echo "[3/4] Prompt security tests"
python security/prompt_security_test.py || true

echo "[4/4] Docker image scan with Trivy"
docker build -t ai-devsecops-jenkins-demo:latest .
trivy image --format json --output reports/trivy-image-report.json ai-devsecops-jenkins-demo:latest || true

echo "Reports saved in reports/"
