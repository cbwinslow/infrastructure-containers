#!/bin/bash

# Docker Hub Push Script for Infrastructure Containers
# This script builds and pushes all containers to Docker Hub

set -e  # Exit on any error

echo "🚀 Building and Pushing Infrastructure Containers to Docker Hub..."

# Check if Docker is installed and running
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! docker info &> /dev/null; then
    echo "❌ Docker daemon is not running. Please start Docker daemon."
    exit 1
fi

# Check if user is logged in to Docker Hub
if ! docker info | grep -q "Username:"; then
    echo "🔒 Not logged in to Docker Hub. Please run: docker login"
    read -p "Do you want to login now? (y/n): " login_choice
    if [[ $login_choice =~ ^[Yy]$ ]]; then
        docker login
    else
        echo "❌ Please login to Docker Hub before running this script."
        exit 1
    fi
fi

# Get Docker Hub username
DOCKER_USERNAME=$(docker info --format '{{.Username}}' 2>/dev/null || echo "not_logged_in")
if [ "$DOCKER_USERNAME" = "not_logged_in" ]; then
    echo "❌ Could not determine Docker Hub username. Please login manually."
    exit 1
fi

echo "✅ Logged in as: $DOCKER_USERNAME"

# Container names and paths
declare -A CONTAINERS=(
    ["dev-tools"]="dev-tools"
    ["monitoring"]="monitoring"
    ["automation"]="automation"
    ["ai-agents"]="ai-agents"
    ["docker-tools"]="docker-tools"
    ["coding-agents"]="coding-agents"
    ["dashboard-tools"]="dashboard-tools"
)

# Get the current git tag or commit for versioning
GIT_VERSION=$(git describe --tags --always 2>/dev/null || echo "latest")
if [ "$GIT_VERSION" = "latest" ]; then
    # If not in a git repo, use a timestamp
    GIT_VERSION=$(date +%Y%m%d-%H%M%S)
fi

echo "📦 Using version: $GIT_VERSION"

# Function to build and push a container
build_and_push() {
    local name=$1
    local path=$2
    
    echo ""
    echo "=== Building $name ==="
    
    if [ ! -d "$path" ] || [ ! -f "$path/Dockerfile" ]; then
        echo "❌ Dockerfile not found in $path"
        return 1
    fi
    
    # Build the container
    echo "🔧 Building $name container..."
    docker build -t $DOCKER_USERNAME/$name:latest $path
    docker build -t $DOCKER_USERNAME/$name:$GIT_VERSION $path
    
    if [ $? -ne 0 ]; then
        echo "❌ Failed to build $name container"
        return 1
    fi
    
    # Push to Docker Hub
    echo "📤 Pushing $name container..."
    docker push $DOCKER_USERNAME/$name:latest
    docker push $DOCKER_USERNAME/$name:$GIT_VERSION
    
    if [ $? -ne 0 ]; then
        echo "❌ Failed to push $name container"
        return 1
    fi
    
    echo "✅ Successfully built and pushed $name"
    return 0
}

# Build and push each container
SUCCESS_COUNT=0
TOTAL_COUNT=${#CONTAINERS[@]}

for container_name in "${!CONTAINERS[@]}"; do
    container_path="${CONTAINERS[$container_name]}"
    
    if build_and_push "$container_name" "$container_path"; then
        ((SUCCESS_COUNT++))
    else
        echo "⚠️  Failed to build/push $container_name"
    fi
done

# Summary
echo ""
echo "=================="
echo "📊 BUILD SUMMARY:"
echo "=================="
echo "Total containers: $TOTAL_COUNT"
echo "Successfully built: $SUCCESS_COUNT"
echo "Failed: $((TOTAL_COUNT - SUCCESS_COUNT))"

if [ $SUCCESS_COUNT -eq $TOTAL_COUNT ]; then
    echo ""
    echo "🎉 All containers successfully built and pushed to Docker Hub!"
    echo ""
    echo "Available images:"
    for container_name in "${!CONTAINERS[@]}"; do
        echo "  - $DOCKER_USERNAME/$container_name:latest"
        echo "  - $DOCKER_USERNAME/$container_name:$GIT_VERSION"
    done
    echo ""
    echo "Pull commands:"
    for container_name in "${!CONTAINERS[@]}"; do
        echo "  docker pull $DOCKER_USERNAME/$container_name:latest"
    done
else
    echo ""
    echo "⚠️  Some containers failed to build or push."
    echo "Please check the logs above for details."
    exit 1
fi

# Test the images
echo ""
echo "🧪 Testing images (optional)..."
for container_name in "${!CONTAINERS[@]}"; do
    echo "Testing $DOCKER_USERNAME/$container_name:latest..."
    docker run --rm $DOCKER_USERNAME/$container_name:latest /bin/bash -c "echo 'Container $container_name is working correctly'" || echo "⚠️  Test failed for $container_name"
done

echo ""
echo "✅ Docker Hub upload process completed!"
exit 0