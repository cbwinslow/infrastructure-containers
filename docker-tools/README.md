# Docker Tools Container

## Overview

The Docker Tools container includes a comprehensive collection of tools for Docker development, container management, security scanning, and orchestration.

## Included Tools

### 1. Core Docker Tools
- **Docker CLI**: Docker Engine client
- **Docker Compose**: Multi-container orchestration
- **Docker Buildx**: Next-generation build tool with BuildKit
- **Docker Scan**: Security scanning (via plugin)

### 2. Container Security Tools
- **Trivy**: Comprehensive vulnerability scanner for containers and code
- **Docker Bench for Security**: Docker security benchmark tool
- **DockerSlim**: Container optimization and security tool
- **Docker Security Scanning**: Built-in security scanning

### 3. Dockerfile Tools
- **Hadolint**: Dockerfile linter with best practices
- **Dockerfile Lint**: Additional Dockerfile validation

### 4. Image Analysis Tools
- **Dive**: Interactive image analysis tool
- **Crane**: Google's container tool for image manipulation
- **Skopeo**: Container image inspection and copying
- **Docker-Squash**: Image layer optimization

### 5. Container Alternatives
- **Podman**: Rootless container engine
- **Containerd**: Container runtime
- **Runc**: Low-level container runtime

### 6. Kubernetes Tools
- **Kubectl**: Kubernetes command-line tool
- **Helm**: Kubernetes package manager
- **Kind**: Kubernetes in Docker
- **Minikube**: Local Kubernetes
- **Kompose**: Docker Compose to Kubernetes converter

### 7. Development Tools
- **Okteto**: Kubernetes native development platform
- **Python Docker SDK**: Python interface for Docker
- **Docker Compose Viz**: Docker Compose visualization
- **Docker Map**: Container mapping and visualization

## Usage Examples

### Basic Usage
```bash
# Run the container with Docker socket access
docker run -it -v /var/run/docker.sock:/var/run/docker.sock docker-tools

# Or with volume mounting for persistent work
docker run -it -v /var/run/docker.sock:/var/run/docker.sock -v $(pwd):/home/dockertool/projects docker-tools
```

### Using Docker Commands
```bash
# Test Docker functionality
docker run hello-world

# Build an image with Buildx (multi-platform)
docker buildx build --platform linux/amd64,linux/arm64 -t myapp:latest .

# Run security scan on an image
trivy image myapp:latest

# Lint a Dockerfile
hadolint Dockerfile

# Analyze image layers
dive myapp:latest
```

### Docker Compose Usage
```bash
# Use Docker Compose
docker-compose up -d

# Build with BuildKit
DOCKER_BUILDKIT=1 docker-compose build

# Use Docker Compose V2 features
docker compose up -d  # Note: no hyphen
```

### Security Scanning
```bash
# Scan container image for vulnerabilities
trivy image nginx:latest

# Scan Dockerfile for best practices
hadolint Dockerfile

# Scan running container
docker scan myapp:latest

# Use DockerSlim to optimize image
docker-slim build --target myapp:latest
```

## Configuration

### Docker Configuration
```json
{
    "experimental": "enabled",
    "features": {
        "buildkit": true
    },
    "stackOrchestrator": "swarm"
}
```

### Common Docker Environment Variables
```bash
# Docker BuildKit
export DOCKER_BUILDKIT=1
export COMPOSE_DOCKER_CLI_BUILD=1

# Docker registry
export DOCKER_REGISTRY=registry.hub.docker.com

# Security options
export DOCKER_CONTENT_TRUST=1
```

### Volume Mounts
```yaml
volumes:
  - /var/run/docker.sock:/var/run/docker.sock  # For Docker commands
  - ./projects:/home/dockertool/projects       # For development
  - ./dockerfiles:/home/dockertool/dockerfiles # For Dockerfiles
  - ./compose-files:/home/dockertool/compose-files # For Compose files
  - ./logs:/home/dockertool/logs              # For logs
```

## Advanced Features

### Multi-platform Builds
```bash
# Build for multiple architectures
docker buildx build --platform linux/amd64,linux/arm64,linux/arm/v7 -t myapp:latest .

# Create persistent builder
docker buildx create --name mybuilder --use --bootstrap
```

### Security Scanning Pipeline
```bash
# Complete security pipeline
hadolint Dockerfile  # Lint Dockerfile
docker build -t myapp:latest .  # Build image
trivy image myapp:latest  # Scan image
dive myapp:latest  # Analyze layers
docker-slim build --target myapp:latest  # Optimize
```

### Container Optimization
```bash
# Using DockerSlim
docker-slim build --target myapp:latest
docker-slim build --target myapp:latest --http-probe=false
docker-slim build --target myapp:latest --include-path /app/config

# Using Crane for image operations
crane pull nginx:latest nginx.tar
crane push myapp.tar registry/myapp:latest
crane manifest nginx:latest
```

## Testing

### Verify Installation
```bash
# Run test script
docker run --rm docker-tools /home/dockertool/test_docker_tools.sh

# Or test specific tools
docker run --rm docker-tools docker --version
docker run --rm docker-tools docker-compose --version
docker run --rm docker-tools trivy --version
docker run --rm docker-tools hadolint --help
```

### Interactive Testing
```bash
# Start container interactively
docker run -it docker-tools bash

# Test Docker connectivity (requires socket mount)
docker run -it -v /var/run/docker.sock:/var/run/docker.sock docker-tools bash

# Run specific tests
docker run -it docker-tools python3 -c "
import docker
print('Docker SDK available')
"
```

## Integration with Other Containers

### With Development Tools
- Share Docker socket for building
- Use common volume mounts
- Integrate with CI/CD pipelines

### With Monitoring
- Monitor container metrics
- Export logs to central systems
- Track build and deployment metrics

### With Automation
- n8n Docker triggers
- Flowise Docker integration nodes
- Automated security scanning workflows

## Best Practices

### Security
- Always mount Docker socket securely
- Use Docker Content Trust
- Scan images before running
- Limit container permissions
- Regular security updates

### Performance
- Use BuildKit for faster builds
- Multi-stage builds to reduce image size
- Use .dockerignore files
- Optimize layer caching
- Regular image cleanup

### Development
- Use development containers
- Version control for Dockerfiles
- Automated testing pipelines
- Consistent environment across teams
- Document build processes

## Docker Compose Examples

### Development Setup
```yaml
version: '3.8'

services:
  docker-tools:
    build: ./docker-tools
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
      - ./projects:/home/dockertool/projects
      - ./dockerfiles:/home/dockertool/dockerfiles
    environment:
      - DOCKER_BUILDKIT=1
      - COMPOSE_DOCKER_CLI_BUILD=1
    command: bash
```

### CI/CD Pipeline
```yaml
# Example GitHub Actions
docker-tools:
  image: docker-tools:latest
  volumes:
    - /var/run/docker.sock:/var/run/docker.sock
  steps:
    - name: Lint Dockerfile
      run: hadolint Dockerfile
    - name: Build image
      run: docker build -t myapp:${{ env.VERSION }} .
    - name: Scan image
      run: trivy image myapp:${{ env.VERSION }}
```

## Troubleshooting

### Common Issues
1. **Permission denied**: Mount Docker socket properly: `-v /var/run/docker.sock:/var/run/docker.sock`
2. **Buildx not working**: Ensure BuildKit is enabled: `DOCKER_BUILDKIT=1`
3. **Security scan fails**: Verify image availability and network connectivity
4. **Container won't start**: Check available disk space and memory

### Debugging Commands
```bash
# Check container logs
docker logs docker-tools-container

# Test Docker connectivity
docker run -v /var/run/docker.sock:/var/run/docker.sock docker-tools docker version

# Check available disk space
docker run docker-tools df -h

# Run with increased verbosity
docker run -e DOCKER_BUILDKIT=1 docker-tools docker build --progress=plain .
```

## Examples

### Complete Build and Scan Pipeline
```bash
#!/bin/bash
# build-and-scan.sh

set -e

IMAGE_NAME="myapp"
TAG="latest"

echo "Linting Dockerfile..."
hadolint Dockerfile

echo "Building image..."
docker build -t ${IMAGE_NAME}:${TAG} .

echo "Scanning image for vulnerabilities..."
trivy image ${IMAGE_NAME}:${TAG}

echo "Analyzing image layers..."
dive ${IMAGE_NAME}:${TAG} --source raw://$(docker save ${IMAGE_NAME}:${TAG} | gzip | base64 -w 0)

echo "Optimizing image..."
docker-slim build --target ${IMAGE_NAME}:${TAG}

echo "Build and scan complete!"
```

### Docker Compose Security Check
```bash
#!/bin/bash
# compose-security-check.sh

set -e

COMPOSE_FILE="docker-compose.yml"

echo "Validating Docker Compose file..."
docker-compose -f ${COMPOSE_FILE} config

echo "Building services..."
docker-compose -f ${COMPOSE_FILE} build

echo "Scanning all service images..."
for image in $(docker-compose -f ${COMPOSE_FILE} config | grep image: | awk '{print $2}'); do
    echo "Scanning ${image}..."
    trivy image ${image}
done

echo "Security check complete!"
```

This container provides a comprehensive environment for Docker development, security scanning, and container management.