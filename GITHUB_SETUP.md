# GitHub Repository Setup Instructions

## Automated Setup (Recommended)

If you have the GitHub CLI installed, you can run:

```bash
# Make sure you're authenticated with GitHub CLI
gh auth login

# Run the setup script
./setup_github.sh
```

## Manual Setup

If you prefer to set up manually, follow these steps:

### 1. Create GitHub Repository
1. Go to [https://github.com/new](https://github.com/new)
2. Repository name: `infrastructure-containers` (or your preferred name)
3. Description: "A comprehensive collection of Docker containers for modern infrastructure needs, including development tools, monitoring, automation, and AI agents"
4. Make it Public
5. Do NOT initialize with README, .gitignore, or license (we already have these)

### 2. Add Remote and Push
```bash
# Add the remote origin
git remote add origin https://github.com/cbwinslow/infrastructure-containers.git

# Push all branches and tags
git branch -M main
git push -u origin main
```

### 3. Add GitHub Configuration Files

After pushing, create the following configuration files in your repository:

#### .github/FUNDING.yml
```yaml
github: [cbwinslow]
custom: ['https://www.buymeacoffee.com/cbwinslow']
```

#### .github/dependabot.yml
```yaml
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
```

## Post-Setup Configuration

### 1. Set up Branch Protection
- Go to Settings → Branches → Add rule
- Pattern: `main`
- Check: "Require pull request reviews before merging"
- Check: "Require status checks to pass before merging"

### 2. Enable GitHub Pages (Optional)
- Go to Settings → Pages
- Source: Deploy from a branch
- Branch: `main`, folder: `/ (root)`
- This will serve your README.md as the project homepage

### 3. Set up Repository Topics
Add these topics to your repository:
- `docker`
- `containers`
- `infrastructure`
- `ai`
- `automation`
- `monitoring`
- `development-tools`
- `devops`
- `kubernetes`

## Verification

After setup, verify everything is working:

```bash
# Clone the repository to a new location to verify
mkdir test-clone
cd test-clone
git clone https://github.com/cbwinslow/infrastructure-containers.git
cd infrastructure-containers

# Verify the structure
ls -la
docker-compose build
```

## Next Steps

1. **Customize**: Update descriptions, add your own branding
2. **Security**: Set up security alerts in repository Settings
3. **Insights**: Review repository insights and traffic
4. **Documentation**: Consider adding more detailed guides
5. **Issues**: Enable issue templates and configure issue automation

## Troubleshooting

### If you get authentication errors:
```bash
# Check your git credentials
git remote -v

# If needed, update credentials
git remote set-url origin https://github.com/cbwinslow/infrastructure-containers.git
```

### If the push fails:
```bash
# Make sure there are no local conflicts
git pull origin main --rebase
git push origin main
```

Your GitHub repository is now ready to use! 🎉