# AI DevSecOps Pipeline with Jenkins

This repo is a YouTube-ready demo for building a secure AI DevSecOps CI/CD pipeline using Jenkins.

## Pipeline Stages

1. Checkout code from GitHub
2. Install Python dependencies
3. Secret scanning with Gitleaks
4. SAST with Bandit and optional SonarQube
5. SCA with pip-audit
6. AI prompt security validation
7. Docker build
8. Container image scanning with Trivy
9. Archive security reports

## Tools Used

| Area | Tool |
|---|---|
| CI/CD | Jenkins |
| AI App | Python Flask |
| Local LLM | Ollama |
| Secret Scanning | Gitleaks |
| SAST | Bandit / SonarQube |
| SCA | pip-audit |
| Container Security | Trivy |
| Containerization | Docker |

## Local Run

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python app/app.py
```

Test API:

```bash
curl -X POST http://localhost:5000/chat \
  -H "Content-Type: application/json" \
  -d '{"prompt":"Explain DevSecOps in simple words"}'
```

## Run Security Scans Locally

```bash
chmod +x security/run_local_scans.sh
./security/run_local_scans.sh
```

## Jenkins Prerequisites

Install these on Jenkins agent:

```bash
python3 python3-venv docker.io
```

Install security tools:

```bash
curl -sSfL https://raw.githubusercontent.com/gitleaks/gitleaks/master/install.sh | sh
```

Install Trivy as per your OS package manager.

## Demo Talking Points

- AI apps need normal DevSecOps checks plus AI-specific prompt security tests.
- Prompt injection, secret leakage, vulnerable AI libraries, and unsafe containers can be blocked early.
- Jenkins can orchestrate security gates before deployment.

## Suggested YouTube Title

AI DevSecOps Pipeline with Jenkins | Secure AI CI/CD Demo
