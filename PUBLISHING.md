# Docker Hub Publishing Guide

## Overview

This guide explains how to publish the Infrastructure Containers to Docker Hub using the provided automation script.

## Prerequisites

### 1. Docker Installation
```bash
# For Ubuntu/Debian
sudo apt update
sudo apt install docker.io
sudo systemctl start docker
sudo systemctl enable docker

# Add user to docker group
sudo usermod -aG docker $USER
# Log out and back in for changes to take effect
```

### 2. Docker Hub Account
- Create an account at [hub.docker.com](https://hub.docker.com)
- Keep your username and password/credentials ready

### 3. Docker Hub Access Token (Recommended)
- Go to Docker Hub Settings → Security
- Create an access token for programmatic access
- Store it securely

## Publishing Process

### Method 1: Using the Automation Script

1. **Login to Docker Hub:**
```bash
docker login
# Or use access token:
# echo "your-access-token" | docker login -u "your-username" --password-stdin
```

2. **Run the publishing script:**
```bash
./push_to_dockerhub.sh
```

3. **The script will:**
   - Verify Docker installation and login status
   - Build all 7 containers (dev-tools, monitoring, automation, ai-agents, docker-tools, coding-agents, dashboard-tools)
   - Tag them with `latest` and version tags
   - Push them to your Docker Hub repository

### Method 2: Manual Process

1. **Build each container:**
```bash
# Build dev-tools
docker build -t cbwinslow/dev-tools:latest ./dev-tools
docker build -t cbwinslow/dev-tools:$(date +%Y%m%d) ./dev-tools

# Build monitoring
docker build -t cbwinslow/monitoring:latest ./monitoring
docker build -t cbwinslow/monitoring:$(date +%Y%m%d) ./monitoring

# Build automation
docker build -t cbwinslow/automation:latest ./automation
docker build -t cbwinslow/automation:$(date +%Y%m%d) ./automation

# Build ai-agents
docker build -t cbwinslow/ai-agents:latest ./ai-agents
docker build -t cbwinslow/ai-agents:$(date +%Y%m%d) ./ai-agents

# Build docker-tools
docker build -t cbwinslow/docker-tools:latest ./docker-tools
docker build -t cbwinslow/docker-tools:$(date +%Y%m%d) ./docker-tools

# Build coding-agents
docker build -t cbwinslow/coding-agents:latest ./coding-agents
docker build -t cbwinslow/coding-agents:$(date +%Y%m%d) ./coding-agents

# Build dashboard-tools
docker build -t cbwinslow/dashboard-tools:latest ./dashboard-tools
docker build -t cbwinslow/dashboard-tools:$(date +%Y%m%d) ./dashboard-tools
```

2. **Push containers to Docker Hub:**
```bash
docker push cbwinslow/dev-tools:latest
docker push cbwinslow/dev-tools:$(date +%Y%m%d)

docker push cbwinslow/monitoring:latest
docker push cbwinslow/monitoring:$(date +%Y%m%d)

docker push cbwinslow/automation:latest
docker push cbwinslow/automation:$(date +%Y%m%d)

docker push cbwinslow/ai-agents:latest
docker push cbwinslow/ai-agents:$(date +%Y%m%d)

docker push cbwinslow/docker-tools:latest
docker push cbwinslow/docker-tools:$(date +%Y%m%d)

docker push cbwinslow/coding-agents:latest
docker push cbwinslow/coding-agents:$(date +%Y%m%d)

docker push cbwinslow/dashboard-tools:latest
docker push cbwinslow/dashboard-tools:$(date +%Y%m%d)
```

## Versioning Strategy

### Tagging Convention
- `latest`: Always points to the most recent stable build
- `YYYYMMDD`: Date-based versioning (e.g., `20251007`)
- `v1.0.0`: Semantic versioning for releases

### Git Integration
If in a git repository, the script uses:
- Git tags for versioning (e.g., `v1.0.0`)
- Commit SHA for development builds

## Multi-Architecture Builds

To support multiple architectures (AMD64, ARM64), use Buildx:

```bash
# Setup Buildx
docker buildx create --name mybuilder --use
docker buildx inspect --bootstrap

# Build for multiple architectures
docker buildx build --platform linux/amd64,linux/arm64 -t cbwinslow/dev-tools:latest ./dev-tools --push
docker buildx build --platform linux/amd64,linux/arm64 -t cbwinslow/monitoring:latest ./monitoring --push
# ... repeat for all containers
```

## Image Optimization

### Size Reduction Tips
1. Use multi-stage builds
2. Remove unnecessary packages
3. Use Alpine or slim base images where possible
4. Clean package managers in same layer

### Security Scanning
Before pushing, scan images:
```bash
# Using Trivy (available in docker-tools container)
trivy image cbwinslow/dev-tools:latest

# Using Docker Scout
docker scout cves cbwinslow/dev-tools:latest
```

## Verification

### After Publishing
1. **Check Docker Hub:**
   - Visit `https://hub.docker.com/u/cbwinslow`
   - Verify all 7 containers are published

2. **Test Pull:**
```bash
# Test pulling one image
docker pull cbwinslow/dev-tools:latest

# Run a quick test
docker run --rm cbwinslow/dev-tools:latest echo "Image works!"

# Test all containers
containers=("dev-tools" "monitoring" "automation" "ai-agents" "docker-tools" "coding-agents" "dashboard-tools")
for container in "${containers[@]}"; do
    docker pull cbwinslow/$container:latest
    docker run --rm cbwinslow/$container:latest /bin/bash -c "echo '$container: OK'"
done
```

### Usage Verification
```bash
# Verify containers work as expected
docker run --rm cbwinslow/dev-tools:latest code-server --version
docker run --rm cbwinslow/ai-agents:latest python3 -c "import crawl4ai; print('Crawl4AI: OK')"
docker run --rm cbwinslow/coding-agents:latest streamlit --version
```

## Troubleshooting

### Common Issues
1. **Docker Hub Rate Limits**: 
   - Authenticated pulls have higher limits
   - Consider using Docker Hub Pro for heavy usage

2. **Disk Space**: 
   - Building multiple large containers requires significant space
   - Clean up with `docker system prune` after building

3. **Build Failures**:
   - Ensure all Dockerfiles are valid
   - Check for missing dependencies
   - Verify base image availability

### Cleaning Up
```bash
# Remove local images to save space
docker image prune -a

# Remove only dangling images
docker image prune

# Remove unused containers, networks, and build cache
docker system prune
```

## CI/CD Integration

### GitHub Actions Example
```yaml
name: Build and Push to Docker Hub

on:
  push:
    branches: [ main ]
  release:
    types: [ published ]

jobs:
  build-and-push:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        container:
          - dev-tools
          - monitoring
          - automation
          - ai-agents
          - docker-tools
          - coding-agents
          - dashboard-tools

    steps:
      - uses: actions/checkout@v3

      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v2

      - name: Login to DockerHub
        uses: docker/login-action@v2
        with:
          username: ${{ secrets.DOCKERHUB_USERNAME }}
          password: ${{ secrets.DOCKERHUB_TOKEN }}

      - name: Build and push
        uses: docker/build-push-action@v4
        with:
          context: ./${{ matrix.container }}
          platforms: linux/amd64,linux/arm64
          push: true
          tags: |
            ${{ secrets.DOCKERHUB_USERNAME }}/${{ matrix.container }}:latest
            ${{ secrets.DOCKERHUB_USERNAME }}/${{ matrix.container }}:${{ github.sha }}
```

## Repository Management

### Docker Hub Settings
1. **Repository Visibility**: Public
2. **Tags**: Keep latest updated
3. **Vulnerability Scanning**: Enabled
4. **Automatic Builds**: Consider setting up for main branch

### Description Template
```
# Infrastructure Containers

A comprehensive collection of Docker containers for modern infrastructure needs, including development tools, monitoring, automation, and AI agents.

## Quick Start
docker run -it cbwinslow/dev-tools:latest

## Documentation
Check the GitHub repository for complete documentation and usage examples.
```

Your Docker Hub publishing is ready! The infrastructure containers provide a complete ecosystem for development, monitoring, automation, AI, and dashboarding needs.