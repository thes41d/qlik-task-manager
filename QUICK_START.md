# Quick Start Guide - Qlik POC

This is a simple proof of concept for managing Qlik tasks with Ansible. Endpoints are created and managed through the QEM UI.

## ⚡ 5-Minute Setup

### 1. Install Dependencies
```bash
./scripts/setup.sh
```

### 2. Set Your QEM Credentials
```bash
# Generic environment variables (GitLab CI/CD sets these per environment)
export QEM_HOST="qem.company.com"
export QEM_USER="your-username"
export QEM_PASSWORD="your-password"
export QEM_DOMAIN="COMPANY"
```

### 3. Import Tasks from Qlik UI
```bash
# Import from UAT (this gets tasks you created in Qlik UI)
ansible-playbook playbooks/import-tasks.yml -e environment=uat
```

### 4. Deploy Tasks
```bash
# Deploy to UAT
ansible-playbook playbooks/deploy-tasks.yml -e environment=uat

# Deploy to Production (after testing)
ansible-playbook playbooks/deploy-tasks.yml -e environment=prd
```

## 🔧 Basic Workflow

1. **Create endpoints in Qlik UI** (UAT environment)
2. **Create tasks in Qlik UI** using the endpoints
3. **Import tasks to code**: `ansible-playbook playbooks/import-tasks.yml -e environment=uat`
4. **Review the JSON files** in `tasks/` folder
5. **Commit to Git**: `git add tasks/ && git commit -m "Import new tasks"`
6. **Push to main** - automatically deploys to UAT
7. **Create release tag** - automatically deploys to PRD

## 📁 What Gets Created

- `tasks/*.json` - Your task definitions (imported from Qlik UI)
- Git history tracks all changes
- Endpoints remain in QEM UI (not version controlled)

## 🆘 Troubleshooting

**Connection issues:**
- Check your environment variables: `echo $QEM_HOST`
- Verify QEM is accessible: `ping $QEM_HOST`

**No tasks imported:**
- Make sure tasks exist in your QEM environment
- Make sure endpoints are created in QEM UI first
- Check if the server names in `environments/uat.yml` match your actual servers

**Deployment errors:**
- Verify the Qlik Ansible collection is installed: `ansible-galaxy collection list | grep qlik`
- Check that target servers exist in QEM

## 💡 Tips

- Always import from UAT first
- Review JSON files before committing to Git
- Test in UAT before deploying to Production
- Use meaningful Git commit messages for tracking changes

That's it! You now have a simple GitOps workflow for Qlik endpoints and tasks.
