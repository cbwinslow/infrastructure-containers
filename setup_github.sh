#!/bin/bash

# Infrastructure Containers GitHub Setup Script

set -e  # Exit on any error

echo "🚀 Setting up Infrastructure Containers repository on GitHub..."

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install git first."
    exit 1
fi

# Check if we're in the right directory
if [ ! -f "README.md" ] || [ ! -d "dev-tools" ] || [ ! -d "monitoring" ] || [ ! -d "automation" ]; then
    echo "❌ Not in the Infrastructure Containers root directory."
    echo "Please run this script from the containers directory."
    exit 1
fi

# Initialize git repository if not already initialized
if [ ! -d ".git" ]; then
    echo "📝 Initializing git repository..."
    git init
    git config --local user.name "cbwinslow"
    git config --local user.email "blaine.winslow@gmail.com"
fi

# Add all files to git
echo "📦 Adding all files to git..."
git add .

# Create initial commit
echo " committing changes..."
git commit -m " feat: Initial commit - Infrastructure Containers

This commit includes:

- Development tools container with AI agents, code-server, package managers
- Monitoring stack container with Grafana, Prometheus, Loki, Netdata
- Automation container with n8n, Flowise, Graphite, Dify
- Comprehensive documentation (README, agents.md, qwen.md, project_summary.md)
- Docker Compose orchestration
- Configuration files and best practices
- Issue templates and contribution guidelines" || echo "Using existing commit"

# Prompt for GitHub repository name
read -p "Enter the GitHub repository name (or press Enter for 'infrastructure-containers'): " repo_name
repo_name=${repo_name:-infrastructure-containers}

# Create GitHub repository using GitHub CLI or curl
if command -v gh &> /dev/null; then
    echo "🐙 Creating GitHub repository using GitHub CLI..."
    gh repo create "$repo_name" --public --description "A comprehensive collection of Docker containers for modern infrastructure needs, including development tools, monitoring, automation, and AI agents"
elif command -v curl &> /dev/null; then
    echo "🌐 Creating GitHub repository using curl..."
    read -p "Enter your GitHub personal access token: " -s token
    echo
    curl -X POST \
        -H "Authorization: token $token" \
        -H "Accept: application/vnd.github.v3+json" \
        https://api.github.com/user/repos \
        -d "{\"name\":\"$repo_name\",\"description\":\"A comprehensive collection of Docker containers for modern infrastructure needs, including development tools, monitoring, automation, and AI agents\",\"private\":false,\"auto_init\":false}"
else
    echo "❌ GitHub CLI (gh) or curl not found. Please create the repository manually on GitHub."
    echo "Then run: git remote add origin https://github.com/cbwinslow/$repo_name.git"
    exit 1
fi

# Add remote origin
echo "🔗 Adding remote origin..."
git remote add origin "https://github.com/cbwinslow/$repo_name.git" 2>/dev/null || git remote set-url origin "https://github.com/cbwinslow/$repo_name.git"

# Push to GitHub
echo "📤 Pushing to GitHub..."
git branch -M main
git push -u origin main

echo "✅ Repository successfully created and pushed to GitHub!"
echo "🌐 Repository URL: https://github.com/cbwinslow/$repo_name"

# Create additional GitHub configurations
echo "⚙️ Setting up GitHub repository configurations..."

# Create .github/FUNDING.yml
mkdir -p .github
cat > .github/FUNDING.yml << 'EOF'
github: [cbwinslow]
patreon: # Replace with a single Patreon username
open_collective: # Replace with a single Open Collective username
ko_fi: # Replace with a single Ko-fi username
tidelift: # Replace with a single Tidelift platform-name/package-name e.g., npm/babel
community_bridge: # Replace with a single Community Bridge project-name e.g., cloud-foundry
liberapay: # Replace with a single Liberapay username
issuehunt: # Replace with a single IssueHunt username
otechie: # Replace with a single Otechie username
custom: ['https://www.buymeacoffee.com/cbwinslow']
EOF

# Create .github/dependabot.yml for dependency updates
cat > .github/dependabot.yml << 'EOF'
version: 2
updates:
  - package-ecosystem: "docker"
    directory: "/dev-tools"
    schedule:
      interval: "weekly"
  - package-ecosystem: "docker"
    directory: "/monitoring"
    schedule:
      interval: "weekly"
  - package-ecosystem: "docker"
    directory: "/automation"
    schedule:
      interval: "weekly"
  - package-ecosystem: "github-actions"
    directory: "/"
    schedule:
      interval: "weekly"
EOF

echo "🎉 Setup complete! The repository has been created on GitHub and configuration files have been added locally."

# Provide next steps
echo ""
echo "📋 Next steps:"
echo "1. Check your GitHub repository: https://github.com/cbwinslow/$repo_name"
echo "2. Review and customize the configurations as needed"
echo "3. Consider enabling branch protection rules"
echo "4. Set up any CI/CD workflows you need"

exit 0