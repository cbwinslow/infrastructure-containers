# GitLab Repository Setup Guide

## Automated Setup

### Prerequisites
1. GitLab account at [gitlab.com](https://gitlab.com) (or your self-hosted instance)
2. GitLab personal access token with `write_repository` scope
3. Git configured with your credentials

### Step 1: Create Repository via GitLab CLI (if available)
```bash
# Install GitLab CLI (lab) if not available
# For Ubuntu/Debian:
# curl -s https://packagecloud.io/install/repositories/zaquestion/lab/script.deb.sh | sudo bash
# sudo apt install lab

# Create repository
lab project create infrastructure-containers --public --description "A comprehensive collection of Docker containers for modern infrastructure needs, including development tools, monitoring, automation, and AI agents"
```

### Step 2: Manual Setup via Web Interface
1. Go to [https://gitlab.com](https://gitlab.com)
2. Click "New project" → "New project"
3. Project name: `infrastructure-containers`
4. Visibility level: Public (or your preferred level)
5. Initialize repository with: None (we'll push existing content)
6. Click "Create project"

### Step 3: Add Remote and Push
```bash
# Add GitLab remote (replace with your actual URL)
git remote add gitlab https://gitlab.com/cbwinslow/infrastructure-containers.git

# Push to GitLab
git push -u gitlab main
```

## GitLab CI/CD Setup

### .gitlab-ci.yml Configuration
Create `.gitlab-ci.yml` in your repository root:

```yaml
stages:
  - build
  - test
  - build-docker
  - deploy

variables:
  DOCKER_DRIVER: overlay2
  DOCKER_TLS_CERTDIR: "/certs"

before_script:
  - echo "Starting CI/CD pipeline for Infrastructure Containers"

build_dev_tools:
  stage: build
  script:
    - docker build -t $CI_REGISTRY_IMAGE/dev-tools:$CI_COMMIT_SHA ./dev-tools
    - docker tag $CI_REGISTRY_IMAGE/dev-tools:$CI_COMMIT_SHA $CI_REGISTRY_IMAGE/dev-tools:latest
  only:
    - main

build_monitoring:
  stage: build
  script:
    - docker build -t $CI_REGISTRY_IMAGE/monitoring:$CI_COMMIT_SHA ./monitoring
    - docker tag $CI_REGISTRY_IMAGE/monitoring:$CI_COMMIT_SHA $CI_REGISTRY_IMAGE/monitoring:latest
  only:
    - main

build_automation:
  stage: build
  script:
    - docker build -t $CI_REGISTRY_IMAGE/automation:$CI_COMMIT_SHA ./automation
    - docker tag $CI_REGISTRY_IMAGE/automation:$CI_COMMIT_SHA $CI_REGISTRY_IMAGE/automation:latest
  only:
    - main

docker_login:
  stage: build-docker
  before_script:
    - docker login -u $CI_REGISTRY_USER -p $CI_REGISTRY_PASSWORD $CI_REGISTRY
  script:
    - echo "Docker login successful"
  only:
    - main

push_dev_tools:
  stage: deploy
  before_script:
    - docker login -u $CI_REGISTRY_USER -p $CI_REGISTRY_PASSWORD $CI_REGISTRY
  script:
    - docker push $CI_REGISTRY_IMAGE/dev-tools:$CI_COMMIT_SHA
    - docker push $CI_REGISTRY_IMAGE/dev-tools:latest
  only:
    - main

push_monitoring:
  stage: deploy
  before_script:
    - docker login -u $CI_REGISTRY_USER -p $CI_REGISTRY_PASSWORD $CI_REGISTRY
  script:
    - docker push $CI_REGISTRY_IMAGE/monitoring:$CI_COMMIT_SHA
    - docker push $CI_REGISTRY_IMAGE/monitoring:latest
  only:
    - main

push_automation:
  stage: deploy
  before_script:
    - docker login -u $CI_REGISTRY_USER -p $CI_REGISTRY_PASSWORD $CI_REGISTRY
  script:
    - docker push $CI_REGISTRY_IMAGE/automation:$CI_COMMIT_SHA
    - docker push $CI_REGISTRY_IMAGE/automation:latest
  only:
    - main

# Security scanning
container_scanning:
  stage: test
  image: 
    name: registry.gitlab.com/security-products/container-scanning:latest
    entrypoint: [""]
  variables:
    DOCKER_IN_DOCKER: "true"
    CONTAINER_SCANNING_DISABLE_DIND: "1"
  script:
    - /analyze
  only:
    - main
```

### Required GitLab CI Variables:
- `CI_REGISTRY_USER`: Your GitLab username
- `CI_REGISTRY_PASSWORD`: Your GitLab personal access token
- `CI_REGISTRY`: Usually `registry.gitlab.com`

## GitLab Container Registry

### Using GitLab Container Registry
GitLab provides a built-in container registry for each project:

```bash
# Login to GitLab Container Registry
docker login registry.gitlab.com

# Build and tag for GitLab registry
docker build -t registry.gitlab.com/cbwinslow/infrastructure-containers/dev-tools:latest ./dev-tools

# Push to GitLab Container Registry
docker push registry.gitlab.com/cbwinslow/infrastructure-containers/dev-tools:latest
```

## GitLab Specific Features

### 1. Issue Boards
- Navigate to "Issues" → "Boards"
- Create Kanban boards for project management
- Set up issue templates (already configured)

### 2. Merge Requests
- Enable merge request templates
- Set up merge request approvals
- Configure protected branches

### 3. Wiki
- Create comprehensive documentation
- Link to README.md content
- Add detailed setup guides

### 4. Packages & Registries
- Container Registry for Docker images
- Maven, npm, PyPI, NuGet registries
- Conan, RubyGems, Composer registries

## Repository Configuration

### 1. Project Settings
- Go to Settings → General → Visibility, project features, permissions
- Enable: Issues, Merge requests, Wiki, Snippets, Container Registry
- Configure webhooks if needed

### 2. Protected Branches
- Go to Settings → Repository → Protected branches
- Protect `main` branch with:
  - Developers can merge
  - Maintainers can push
  - Require approval from specific users

### 3. Labels
Create these useful labels:
- `bug`, `enhancement`, `feature`, `documentation`
- `good first issue`, `help wanted`
- `docker`, `ai`, `monitoring`, `automation`

## GitLab Pages (Optional)
If you want to host documentation:

1. Create `.gitlab-ci.yml` with Pages job:
```yaml
pages:
  stage: deploy
  script:
    - mkdir public
    - cp README.md public/
    - cp -r docs/ public/ || echo "No docs directory"
  artifacts:
    paths:
      - public
  only:
    - main
```

2. Enable Pages in Settings → Pages

## Migration from GitHub to GitLab

If you want to migrate your existing GitHub repository:

```bash
# Clone from GitHub if not already done
git clone https://github.com/cbwinslow/infrastructure-containers.git
cd infrastructure-containers

# Add GitLab remote
git remote add gitlab https://gitlab.com/cbwinslow/infrastructure-containers.git

# Push all branches and tags
git push gitlab --all
git push gitlab --tags
```

## Troubleshooting

### Common GitLab Issues:
1. **Permission denied**: Verify your GitLab token has required scopes
2. **CI/CD pipeline fails**: Check runner availability and permissions
3. **Container registry access**: Ensure registry is enabled for project
4. **Webhook issues**: Check firewall settings for GitLab

### GitLab CLI Commands:
```bash
# Install GitLab CLI (lab)
# For Linux:
# curl -s https://api.github.com/repos/zaquestion/lab/releases/latest | grep browser_download_url | grep linux | cut -d '"' -f 4 | wget -i -
# tar -xf lab_*_Linux_x86_64.tar.gz
# sudo install lab /usr/local/bin/lab

# Check GitLab CLI setup
lab --version

# Test connection
lab project show
```

## Additional GitLab Configuration

### 1. Issue Templates
Your existing GitHub issue templates will work in GitLab as well.

### 2. Merge Request Templates
Create `.gitlab/merge_request_templates` directory with templates.

### 3. Custom Hooks (if self-hosted)
- Repository hooks
- System hooks
- Pipeline hooks

Your GitLab repository is now ready for use and CI/CD integration! 🚀