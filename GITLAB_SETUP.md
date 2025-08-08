# GitLab CI/CD Setup Guide

This guide explains how to set up GitLab CI/CD with the generic environment variables for your Qlik POC.

## 🎯 Overview

The POC uses **generic environment variables** (`QEM_HOST`, `QEM_USER`, etc.) that GitLab CI/CD sets differently for each environment. This approach is perfect for GitLab environments.

## 🔧 GitLab Environment Variables Setup

### 1. Navigate to Project Settings
1. Go to your GitLab project
2. Navigate to **Settings** > **CI/CD** 
3. Expand **Variables** section

### 2. Set Environment-Specific Variables

**For UAT Environment:**
```
Variable Name: UAT_QEM_HOST
Value: qem-uat.company.com
Environment: uat
Masked: No

Variable Name: UAT_QEM_USER  
Value: your-uat-username
Environment: uat
Masked: No

Variable Name: UAT_QEM_PASSWORD
Value: your-uat-password
Environment: uat
Masked: Yes (✅ Check this!)

Variable Name: UAT_QEM_DOMAIN
Value: COMPANY
Environment: uat
Masked: No
```

**For Production Environment:**
```
Variable Name: PRD_QEM_HOST
Value: qem-prd.company.com
Environment: production
Masked: No

Variable Name: PRD_QEM_USER
Value: your-prd-username
Environment: production
Masked: No

Variable Name: PRD_QEM_PASSWORD
Value: your-prd-password
Environment: production
Masked: Yes (✅ Check this!)

Variable Name: PRD_QEM_DOMAIN
Value: COMPANY
Environment: production
Masked: No
```

### 3. How It Works

In the CI/CD pipeline (`.gitlab-ci.yml`), the variables are mapped like this:

```yaml
# UAT Job
variables:
  QEM_HOST: $UAT_QEM_HOST           # GitLab maps UAT values
  QEM_USER: $UAT_QEM_USER
  QEM_PASSWORD: $UAT_QEM_PASSWORD
  QEM_DOMAIN: $UAT_QEM_DOMAIN

# Production Job  
variables:
  QEM_HOST: $PRD_QEM_HOST           # GitLab maps PRD values
  QEM_USER: $PRD_QEM_USER
  QEM_PASSWORD: $PRD_QEM_PASSWORD
  QEM_DOMAIN: $PRD_QEM_DOMAIN
```

## 🚀 Pipeline Flow

### Push to Any Branch (feature/*, bugfix/*, etc.)
```
📋 Push → 🔍 Validate Only
```

### Merge Request
```
🔀 MR Created → 🔍 Validate Only
```

### Push to Main Branch (after merge)
```
📋 Push to main → 🔍 Validate → 🔧 Deploy UAT
```

### Release Deployment
```
🏷️ Create Tag (v1.0.0) → 🚀 Deploy PRD Automatically
```

### Manual Import
```
🖱️ Manual Trigger → 📥 Import from Qlik UI → 💾 Save as Artifacts
```

## 📋 Setting Up Environments in GitLab

### 1. Create Environments
1. Go to **Deployments** > **Environments**
2. Create two environments:
   - `uat` with URL: `https://qem-uat.company.com`
   - `production` with URL: `https://qem-prd.company.com`

### 2. Environment Protection (Optional)
For the `production` environment:
- **Protected**: Yes
- **Allowed to Deploy**: Maintainer role only
- **Deployment approval**: Required

## 🔐 Security Best Practices

### Variable Security
- ✅ **Always mask passwords** (`QEM_PASSWORD` variables)
- ✅ **Scope variables to environments** (not global)
- ✅ **Use protected variables** for sensitive data
- ✅ **Limit access** to maintainers only for production

### Environment Protection
- ✅ **Manual approval** for production deployments
- ✅ **Protected branches** (main branch protected)
- ✅ **Role-based access** (developers can't deploy to prod directly)

## 📊 Example Pipeline Execution

### Development Flow
```bash
# Developer commits code
git add endpoints/new-endpoint.json
git commit -m "Add customer database endpoint"
git push origin feature/customer-endpoint

# GitLab runs validation only (feature branch)
```

### Deployment Flow  
```bash
# Merge to main branch
git checkout main
git merge feature/customer-endpoint
git push origin main

# GitLab automatically:
# 1. ✅ Validates syntax
# 2. 🔧 Deploys to UAT (uses UAT_* variables → QEM_* variables)
```

### Release Flow
```bash
# Create a release tag
git tag v1.0.0
git push origin v1.0.0

# GitLab automatically:
# 1. 🚀 Deploys to Production (uses PRD_* variables → QEM_* variables)
```

### Manual Import Flow
```bash
# In GitLab UI:
# 1. Go to CI/CD → Pipelines
# 2. Click "Run Pipeline" 
# 3. Trigger "import-endpoints" job manually
# 4. Download artifacts (new endpoint JSON files)
# 5. Commit the new files to Git
```

## ✅ Benefits of This Approach

### For DevOps
- **Environment isolation** - Each environment has its own credentials
- **Security** - Passwords are masked and scoped
- **Flexibility** - Easy to add new environments
- **Audit trail** - GitLab tracks all deployments

### For Developers
- **Simple** - Same commands work everywhere
- **Safe** - Can't accidentally deploy to wrong environment
- **Fast** - No credential management needed
- **Familiar** - Standard GitLab CI/CD patterns

### For Operations
- **Controlled** - Production requires approval
- **Monitored** - All deployments logged
- **Rollback** - Easy to revert via Git
- **Consistent** - Same process every time

## 🆘 Troubleshooting

### Common Issues

**Variables not found:**
- Check variable names match exactly (case-sensitive)
- Ensure variables are scoped to correct environment
- Verify environment names match in pipeline and settings

**Permission denied:**
- Check if user has access to environment
- Verify protected environment settings
- Ensure variables are not protected if user isn't maintainer

**Connection failures:**
- Verify QEM hosts are accessible from GitLab runners
- Check if passwords are masked correctly (no extra spaces)
- Test credentials manually first

### Testing Variables
You can test if variables are set correctly by adding this to your pipeline:

```yaml
test-variables:
  script:
    - echo "QEM Host: $QEM_HOST"
    - echo "QEM User: $QEM_USER"
    - echo "QEM Domain: $QEM_DOMAIN"
    - echo "Password set: $(if [ -n "$QEM_PASSWORD" ]; then echo 'Yes'; else echo 'No'; fi)"
```

This setup gives you a robust, secure, and scalable GitLab CI/CD pipeline for your Qlik infrastructure! 🎉
