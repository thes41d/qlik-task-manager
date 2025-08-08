# Release Workflow Guide

This guide explains how to create releases and deploy to production using Git tags.

## 🎯 Overview

**Production deployments only happen when you create a release tag.** This ensures:
- ✅ Production deployments are intentional and controlled
- ✅ Full traceability of what's deployed to production  
- ✅ Easy rollback to any previous release
- ✅ Clear versioning of your Qlik infrastructure

## 🔄 Complete Workflow

### 1. Development & Testing
```bash
# Work on feature branch
git checkout -b feature/new-customer-endpoint

# Make changes, import endpoints, etc.
ansible-playbook playbooks/import-endpoints.yml -e environment=uat
git add endpoints/
git commit -m "Add new customer endpoint"
git push origin feature/new-customer-endpoint

# GitLab runs: 🔍 Validation only (on any branch push)

# Create merge request
# GitLab runs: 🔍 Validation only (on MR creation)
```

### 2. Integration & UAT Testing
```bash
# Merge to main branch
git checkout main
git merge feature/new-customer-endpoint
git push origin main

# GitLab automatically runs:
# 1. 🔍 Validation
# 2. 🔧 Deploy to UAT
```

### 3. Production Release
```bash
# Create and push a release tag
git tag v1.0.0 -m "Release v1.0.0: Add customer endpoints"
git push origin v1.0.0

# GitLab automatically runs:
# 🚀 Deploy to Production (no manual approval needed!)
```

## 🏷️ Versioning Strategy

### Semantic Versioning (Recommended)
```bash
v1.0.0    # Major.Minor.Patch
v1.0.1    # Bug fixes
v1.1.0    # New features
v2.0.0    # Breaking changes
```

### Examples
```bash
# First release
git tag v1.0.0 -m "Initial Qlik infrastructure deployment"

# Add new endpoints
git tag v1.1.0 -m "Add customer and order endpoints"

# Fix endpoint configuration
git tag v1.1.1 -m "Fix Oracle connection timeout settings"

# Major infrastructure change
git tag v2.0.0 -m "Migrate to new Kafka cluster"
```

## 🚀 Creating Releases

### Method 1: Command Line (Recommended)
```bash
# Create annotated tag with message
git tag v1.0.0 -m "Release v1.0.0: Add customer data endpoints"

# Push tag to trigger production deployment
git push origin v1.0.0
```

### Method 2: GitLab UI
1. Go to **Repository** > **Tags**
2. Click **New tag**
3. Enter tag name: `v1.0.0`
4. Select target branch: `main`
5. Add release notes
6. Click **Create tag**

### Method 3: GitLab Releases
1. Go to **Deployments** > **Releases**
2. Click **New release**
3. Enter tag name: `v1.0.0`
4. Add release title and description
5. Click **Create release**

## 📊 What Happens When You Create a Tag

### Automatic Production Deployment
```
🏷️ Tag Created (v1.0.0)
    ↓
🔍 GitLab detects tag matching /^v\d+\.\d+\.\d+$/
    ↓  
🚀 Production deployment job triggered automatically
    ↓
📊 Ansible deploys endpoints and tasks to production
    ↓
✅ Production updated with release v1.0.0
```

### Pipeline Execution
```yaml
# This rule in .gitlab-ci.yml triggers production deployment
rules:
  - if: $CI_COMMIT_TAG =~ /^v\d+\.\d+\.\d+$/  # v1.0.0, v2.1.3, etc.
```

## 🔄 Rollback Process

### Rolling Back to Previous Release
```bash
# Find previous releases
git tag --sort=-version:refname | head -5

# Create rollback release
git tag v1.0.2 v1.0.1^{} -m "Rollback to v1.0.1 - fix production issue"
git push origin v1.0.2

# Or rollback by re-tagging
git tag -d v1.0.0                    # Delete locally
git push origin :refs/tags/v1.0.0    # Delete remotely
git tag v1.0.0 <previous-commit>     # Re-tag to previous commit
git push origin v1.0.0               # Triggers re-deployment
```

## 📋 Release Checklist

### Before Creating Release
- [ ] All changes tested in UAT
- [ ] UAT deployment successful  
- [ ] Code reviewed and approved
- [ ] Breaking changes documented
- [ ] Database migrations (if any) planned

### Creating Release
- [ ] Choose appropriate version number
- [ ] Add meaningful release message
- [ ] Verify target branch is `main`
- [ ] Tag follows format: `v1.2.3`

### After Release
- [ ] Monitor production deployment
- [ ] Verify endpoints and tasks deployed correctly
- [ ] Run smoke tests
- [ ] Update documentation if needed
- [ ] Communicate release to stakeholders

## 🔍 Monitoring Releases

### GitLab UI
1. **CI/CD > Pipelines** - See all pipeline executions
2. **Deployments > Environments** - See production deployment status
3. **Repository > Tags** - See all releases
4. **Deployments > Releases** - See release notes

### Command Line
```bash
# See recent tags
git tag --sort=-version:refname | head -10

# See what changed in a release
git log v1.0.1..v1.0.2 --oneline

# See current production version
git describe --tags --abbrev=0
```

## ✅ Best Practices

### Versioning
- ✅ Use semantic versioning (v1.2.3)
- ✅ Tag from `main` branch only
- ✅ Add meaningful release messages
- ✅ Don't delete tags (use new versions instead)

### Release Process
- ✅ Test thoroughly in UAT first
- ✅ Coordinate with team for major releases
- ✅ Monitor production after deployment
- ✅ Keep release notes updated

### Emergency Releases
- ✅ Have rollback plan ready
- ✅ Create hotfix branches for urgent fixes
- ✅ Still follow the tag-based deployment process
- ✅ Document the emergency process

## 🚨 Troubleshooting

### Tag Didn't Trigger Deployment
- Check tag format matches: `v1.2.3` (not `1.2.3` or `version-1.2.3`)
- Verify tag was pushed: `git push origin v1.0.0`
- Check GitLab pipeline logs for errors
- Ensure production environment variables are set

### Deployment Failed
- Check GitLab pipeline logs
- Verify QEM connectivity from GitLab runners
- Check environment-specific variables
- Verify Qlik servers are accessible

### Need to Rollback
- Create new tag pointing to previous good commit
- Don't delete existing tags (breaks audit trail)
- Test rollback in UAT environment first if possible

---

**🎉 This release workflow gives you complete control over production deployments while maintaining automation and audit trails!**
