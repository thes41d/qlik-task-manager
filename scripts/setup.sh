#!/bin/bash

# Setup script for Qlik Enterprise Manager POC
# This script installs dependencies and prepares the environment

set -e

echo "🚀 Setting up Qlik Enterprise Manager POC Environment"
echo "=================================================="

# Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is required but not installed. Please install Python 3.7+"
    exit 1
fi

# Check if pip is installed
if ! command -v pip3 &> /dev/null; then
    echo "❌ pip3 is required but not installed. Please install pip3"
    exit 1
fi

echo "✅ Python 3 found: $(python3 --version)"

# Install Ansible if not present
if ! command -v ansible &> /dev/null; then
    echo "📦 Installing Ansible..."
    pip3 install ansible
else
    echo "✅ Ansible found: $(ansible --version | head -n1)"
fi

# Install Ansible collections
echo "📦 Installing Qlik Enterprise Manager Ansible collection..."
ansible-galaxy collection install qlik.enterprise_manager --force

echo ""
echo "✅ Setup completed successfully!"
echo ""
echo "📋 Next steps:"
echo "1. Set your environment variables (GitLab CI/CD will set these per environment):"
echo "   export QEM_HOST='qem.company.com'"
echo "   export QEM_USER='your-username'"
echo "   export QEM_PASSWORD='your-password'"
echo "   export QEM_DOMAIN='COMPANY'"
echo ""
echo "2. Test the connection:"
echo "   ansible-playbook playbooks/import-endpoints.yml -e environment=uat"
echo ""
echo "🎉 Ready to use!"
