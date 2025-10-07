# Docker Hub Setup Guide

## Automated Docker Hub Publishing

### Prerequisites
1. Docker Hub account at [hub.docker.com](https://hub.docker.com)
2. Docker installed and running on your system
3. Docker Hub access token (recommended) or password

### Step 1: Login to Docker Hub
```bash
# Using credentials directly (less secure)
docker login

# Using access token (recommended)
echo "your-access-token" | docker login -u "cbwinslow" --password-stdin
```

### Step 2: Build and Tag Images
```bash
# Build and tag dev-tools container
docker build -t cbwinslow/dev-tools:latest ./dev-tools
docker build -t cbwinslow/dev-tools:1.0.0 ./dev-tools  # with version

# Build and tag monitoring container
docker build -t cbwinslow/monitoring:latest ./monitoring
docker build -t cbwinslow/monitoring:1.0.0 ./monitoring

# Build and tag automation container
docker build -t cbwinslow/automation:latest ./automation
docker build -t cbwinslow/automation:1.0.0 ./automation
```

### Step 3: Push Images to Docker Hub
```bash
# Push dev-tools
docker push cbwinslow/dev-tools:latest
docker push cbwinslow/dev-tools:1.0.0

# Push monitoring
docker push cbwinslow/monitoring:latest
docker push cbwinslow/monitoring:1.0.0

# Push automation
docker push cbwinslow/automation:latest
docker push cbwinslow/automation:1.0.0
```

## Using Docker Hub Images

### Pull Images
```bash
# Pull specific images
docker pull cbwinslow/dev-tools:latest
docker pull cbwinslow/monitoring:latest
docker pull cbwinslow/automation:latest

# Or use in docker-compose.yml
```

### Docker Compose with Docker Hub Images
```yaml
version: '3.8'

services:
  dev-tools:
    image: cbwinslow/dev-tools:latest
    ports:
      - "8080:8080"
      - "11434:11434"
    volumes:
      - ./projects:/home/developer/projects
    networks:
      - infra-net

  monitoring:
    image: cbwinslow/monitoring:latest
    ports:
      - "3000:3000"
      - "9090:9090"
      - "3100:3100"
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
    networks:
      - infra-net

  automation:
    image: cbwinslow/automation:latest
    ports:
      - "5678:5678"
      - "3001:3000"
    volumes:
      - ./workflows:/home/automator/workflows
    networks:
      - infra-net

networks:
  infra-net:
    driver: bridge
```

## Multi-Platform Builds

### Build for Multiple Architectures
```bash
# Create a buildx builder
docker buildx create --name mybuilder --use
docker buildx inspect --bootstrap

# Build for multiple platforms
docker buildx build --platform linux/amd64,linux/arm64 -t cbwinslow/dev-tools:latest ./dev-tools --push
docker buildx build --platform linux/amd64,linux/arm64 -t cbwinslow/monitoring:latest ./monitoring --push
docker buildx build --platform linux/amd64,linux/arm64 -t cbwinslow/automation:latest ./automation --push
```

## Automated Builds Setup

### Using GitHub Actions for Automated Builds

Create `.github/workflows/docker.yml`:

```yaml
name: Docker Build and Push

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build-and-push:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        include:
          - name: dev-tools
            context: ./dev-tools
            image: cbwinslow/dev-tools
          - name: monitoring
            context: ./monitoring
            image: cbwinslow/monitoring
          - name: automation
            context: ./automation
            image: cbwinslow/automation

    steps:
      - name: Checkout
        uses: actions/checkout@v3

      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v2

      - name: Login to DockerHub
        uses: docker/login-action@v2
        with:
          username: ${{ secrets.DOCKERHUB_USERNAME }}
          password: ${{ secrets.DOCKERHUB_TOKEN }}

      - name: Docker meta
        id: meta
        uses: docker/metadata-action@v4
        with:
          images: ${{ matrix.image }}
          tags: |
            type=ref,event=branch
            type=ref,event=pr
            type=semver,pattern={{version}}
            type=semver,pattern={{major}}.{{minor}}
            type=sha,prefix=

      - name: Build and push
        uses: docker/build-push-action@v4
        with:
          context: ${{ matrix.context }}
          platforms: linux/amd64,linux/arm64
          push: ${{ github.event_name != 'pull_request' }}
          tags: ${{ steps.meta.outputs.tags }}
          labels: ${{ steps.meta.outputs.labels }}
```

### Required GitHub Secrets:
- `DOCKERHUB_USERNAME`: Your Docker Hub username
- `DOCKERHUB_TOKEN`: Your Docker Hub access token

## Image Optimization Tips

### 1. Multi-stage Builds
```dockerfile
# Example multi-stage optimization
FROM node:18-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production

FROM node:18-alpine AS runtime
WORKDIR /app
COPY --from=builder /app/node_modules ./node_modules
COPY . .
```

### 2. Use .dockerignore
Ensure your `.dockerignore` excludes unnecessary files:
```
node_modules
npm-debug.log
.git
.gitignore
README.md
.env
.dockerignore
*.md
```

### 3. Minimize Layers
- Combine RUN commands to reduce layers
- Use specific tags instead of `latest`
- Clean package manager cache in same layer

## Tagging Strategy

### Semantic Versioning
```
1.0.0 - Initial release
1.1.0 - New features added
1.1.1 - Bug fixes
2.0.0 - Major breaking changes
```

### Special Tags
- `latest` - Always points to the latest stable release
- `edge` - Points to the very latest build (including unstable)
- `dev` - Development builds
- `sha-<commit>` - Specific commit builds

## Docker Hub Repository Configuration

### 1. Description and Badges
Update your Docker Hub description with:
- Repository link: https://github.com/cbwinslow/infrastructure-containers
- Badges for status, pulls, stars
- Quick usage examples

### 2. Repository Settings
- Enable Content Trust for signed images
- Set up automated builds (if using Docker Hub autobuilds)
- Configure vulnerability scanning

## Troubleshooting

### Common Issues:
1. **Authentication failures**: Check `docker login` status
2. **Push permissions**: Verify account has push access
3. **Build failures**: Check Dockerfile syntax and base images
4. **Large image sizes**: Optimize Dockerfile and use multi-stage builds

### Commands to Diagnose:
```bash
# Check current login status
docker info | grep -i registry

# Verify image exists locally
docker images | grep cbwinslow

# Test pulling from your own registry
docker pull cbwinslow/dev-tools:latest
```

## Security Best Practices

1. **Scan images**: Use Docker Scout or similar tools
2. **Minimal base images**: Use `alpine` or `distroless` when possible
3. **Non-root users**: All containers should run as non-root
4. **Secrets management**: Don't hardcode credentials in images
5. **Regular updates**: Keep base images updated

Your Docker Hub images are now ready to be published and used! 🐳