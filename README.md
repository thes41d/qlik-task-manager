# Qlik Enterprise Manager - Simple POC

A simple proof of concept for managing Qlik Replicate endpoints and tasks using Ansible and GitOps principles.

## 🎯 Overview

This POC demonstrates:
- Import tasks from Qlik UI into code (endpoints are created in UI)
- Deploy tasks to UAT and PRD environments 
- Simple GitOps workflow with version control

## 📁 Project Structure

```
qlik-with-ansible/
├── README.md              # This file
├── ansible.cfg            # Ansible configuration  
├── requirements.yml       # Dependencies
├── environments/          # Environment configs
│   ├── uat.yml            # UAT environment
│   └── prd.yml            # PRD environment
├── tasks/                 # Task definitions (imported from Qlik UI)
│   └── examples/          # Example tasks
├── playbooks/             # Ansible playbooks
│   ├── import-tasks.yml       # Import tasks from Qlik UI
│   └── deploy-tasks.yml       # Deploy tasks
└── scripts/               # Utility scripts
    └── setup.sh           # Environment setup
```

## 🚀 Quick Start

### 1. Setup Environment

```bash
# Install dependencies
./scripts/setup.sh

# Configure your QEM credentials (GitLab CI/CD will set these per environment)
export QEM_HOST="qem.company.com"
export QEM_USER="your-username"
export QEM_PASSWORD="your-password"
export QEM_DOMAIN="COMPANY"
```

### 2. Import Tasks from Qlik UI

```bash
# Import all tasks from UAT environment
ansible-playbook playbooks/import-tasks.yml -e environment=uat

# Review imported tasks
ls tasks/
```

### 3. Deploy to Environments

```bash
# Deploy tasks to UAT
ansible-playbook playbooks/deploy-tasks.yml -e environment=uat

# Deploy tasks to PRD (after review)
ansible-playbook playbooks/deploy-tasks.yml -e environment=prd
```

## 🔧 Workflow

1. **Create endpoints** in Qlik UI (UAT environment)
2. **Design tasks** in Qlik UI using the endpoints
3. **Import task definitions** using the import playbook
4. **Commit** definitions to Git for version control
5. **Push to main** - automatically deploys to UAT for testing
6. **Create release tag** (v1.0.0) - automatically deploys to PRD

## 📚 Documentation

- `environments/`: Environment-specific configurations
- `tasks/`: JSON task definitions (imported from Qlik UI)
- `playbooks/`: Ansible automation scripts

## ⚡ Key Features

- ✅ Import tasks directly from Qlik UI (endpoints created in UI)
- ✅ Simple UAT → PRD promotion
- ✅ Git-based version control
- ✅ Environment-specific configurations
- ✅ Easy rollback via Git
