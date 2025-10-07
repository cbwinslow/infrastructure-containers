#!/bin/bash
set -e

echo "Starting Docker Tools Container..."
echo "Available tools: Docker, Docker Compose, Podman, Trivy, Hadolint, Dive, DockerSlim, Kubernetes tools"

# Initialize Docker configuration
if [ ! -d "$HOME/.docker" ]; then
    mkdir -p "$HOME/.docker"
    cat > "$HOME/.docker/config.json" << EOF
{
    "experimental": "enabled",
    "features": {
        "buildkit": true
    },
    "stackOrchestrator": "swarm"
}
EOF
fi

# Test if Docker tools are available
echo "Testing Docker tools availability..."
docker --version 2>/dev/null && echo "✓ Docker available" || echo "⚠ Docker may not be available"
docker-compose --version 2>/dev/null && echo "✓ Docker Compose available" || echo "⚠ Docker Compose may not be available"
trivy --version 2>/dev/null && echo "✓ Trivy available" || echo "⚠ Trivy may not be available"
hadolint --help 2>/dev/null && echo "✓ Hadolint available" || echo "⚠ Hadolint may not be available"

# Create a simple test script
cat > "$HOME/test_docker_tools.sh" << 'EOF'
#!/bin/bash
echo "Docker Tools Test Results:"
echo "========================="

# Test Docker
if command -v docker &> /dev/null; then
    echo "✓ Docker: $(docker --version)"
    # Test basic functionality
    docker version > /dev/null 2>&1 && echo "  ✓ Docker daemon connection working" || echo "  ⚠ Docker daemon may not be accessible"
else
    echo "✗ Docker: Not found"
fi

# Test Docker Compose
if command -v docker-compose &> /dev/null; then
    echo "✓ Docker Compose: $(docker-compose --version)"
else
    echo "✗ Docker Compose: Not found"
fi

# Test Docker Buildx
if command -v docker &> /dev/null; then
    docker buildx version > /dev/null 2>&1 && echo "✓ Docker Buildx: Available" || echo "⚠ Docker Buildx: Not working"
fi

# Test Trivy
if command -v trivy &> /dev/null; then
    echo "✓ Trivy: $(trivy --version | head -n1)"
else
    echo "✗ Trivy: Not found"
fi

# Test Hadolint
if command -v hadolint &> /dev/null; then
    echo "✓ Hadolint: Available"
else
    echo "✗ Hadolint: Not found"
fi

# Test Dive
if command -v dive &> /dev/null; then
    echo "✓ Dive: Available"
else
    echo "✗ Dive: Not found"
fi

# Test other tools
echo ""
echo "Other tools:"
command -v podman &> /dev/null && echo "✓ Podman: $(podman --version)"
command -v crane &> /dev/null && echo "✓ Crane: Available"
command -v skopeo &> /dev/null && echo "✓ Skopeo: Available"
command -v kubectl &> /dev/null && echo "✓ Kubectl: $(kubectl version --client --output=yaml 2>/dev/null | grep gitVersion | head -n1)"
command -v helm &> /dev/null && echo "✓ Helm: $(helm version --short)"
command -v kind &> /dev/null && echo "✓ Kind: Available"

echo "========================="
echo "Note: Docker daemon access requires host Docker socket mounting"
echo "Mount /var/run/docker.sock:/var/run/docker.sock to use Docker commands"
EOF

chmod +x "$HOME/test_docker_tools.sh"

echo "Run '$HOME/test_docker_tools.sh' to verify all tools are working"
echo "Docker tools container is ready for container development!"

# Show available tools summary
echo ""
echo "Key Tools Available:"
echo "- Docker Engine client tools"
echo "- Docker Compose v2"
echo "- Docker Buildx (for advanced builds)"
echo "- Trivy (security scanner)"
echo "- Hadolint (Dockerfile linter)"
echo "- Dive (image analyzer)"
echo "- DockerSlim (image optimization)"
echo "- Podman (alternative container engine)"
echo "- Kubernetes tools (kubectl, helm, kind)"
echo "- Crane and Skopeo (image utilities)"

# Allow the container to run with custom commands
exec "$@"