FROM ubuntu:24.04

LABEL maintainer="cbwinslow" \
      description="Docker tools container with comprehensive Docker ecosystem tools"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/dockertool
ENV PATH=$HOME/.local/bin:$PATH
ENV DOCKER_BUILDKIT=1
ENV COMPOSE_DOCKER_CLI_BUILD=1

# Create non-root user
RUN groupadd -r dockertool && useradd -r -g dockertool -d $HOME -s /bin/bash dockertool

# Install system dependencies
RUN apt-get update && apt-get install -y \
    # Essential packages
    curl \
    wget \
    git \
    vim \
    nano \
    htop \
    unzip \
    zip \
    tar \
    sudo \
    locales \
    apt-transport-https \
    ca-certificates \
    gnupg \
    software-properties-common \
    # For Docker tools
    build-essential \
    g++ \
    gcc \
    make \
    # For various tools
    python3 \
    python3-pip \
    python3-venv \
    python3-dev \
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    # For configuration
    jq \
    yq \
    tree \
    rsync \
    # For security tools
    gnupg-agent \
    # For Docker client tools
    ca-certificates \
    # For JSON processing
    jq \
    # For YAML processing
    yq \
    # For various Docker ecosystem tools
    golang-go \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create directories
RUN mkdir -p $HOME/.docker \
           $HOME/.docker/cli-plugins \
           $HOME/projects \
           $HOME/dockerfiles \
           $HOME/compose-files \
           $HOME/helm-charts \
           $HOME/k8s-manifests \
           $HOME/terraform \
           $HOME/logs

# Install Docker CLI
RUN curl -fsSL https://get.docker.com -o get-docker.sh && \
    sh get-docker.sh && \
    rm get-docker.sh

# Install Docker Compose v2 as CLI plugin
RUN mkdir -p /home/dockertool/.docker/cli-plugins && \
    curl -fsSL "https://github.com/docker/compose/releases/latest/download/docker-compose-linux-$(uname -m)" -o /home/dockertool/.docker/cli-plugins/docker-compose && \
    chmod +x /home/dockertool/.docker/cli-plugins/docker-compose

# Install additional Docker CLI plugins
# Docker Buildx for advanced build capabilities
RUN curl -fsSL "https://github.com/docker/buildx/releases/latest/download/buildx-linux-$(uname -m)" -o /tmp/buildx && \
    chmod +x /tmp/buildx && \
    mv /tmp/buildx /home/dockertool/.docker/cli-plugins/docker-buildx

# Docker Scan for security scanning
RUN curl -fsSL "https://github.com/docker/docker.github.io/releases/latest/download/docker-scan-linux-$(uname -m)" -o /tmp/docker-scan && \
    chmod +x /tmp/docker-scan && \
    mv /tmp/docker-scan /home/dockertool/.docker/cli-plugins/docker-scan

# Install Podman as alternative container tool
RUN apt-get update && \
    apt-get install -y podman && \
    rm -rf /var/lib/apt/lists/*

# Install containerd and related tools
RUN apt-get update && \
    apt-get install -y containerd.io runc && \
    rm -rf /var/lib/apt/lists/*

# Install Docker-related Python tools
RUN pip3 install \
    # Docker management
    docker \
    docker-compose \
    # Container security
    docker-squash \
    # Dockerfile linter
    dockerfile \
    # Container analysis
    dive \
    # Docker image management
    python-on-whales \
    # For Docker registries
    requests \
    urllib3 \
    # Configuration management
    python-dotenv \
    pyyaml \
    toml \
    # JSON processing
    orjson \
    # Async tools for Docker operations
    aiohttp \
    asyncio \
    # Testing tools
    pytest \
    pytest-asyncio \
    mock \
    # For various Docker ecosystem tools
    click \
    typer \
    && rm -rf ~/.cache/pip

# Install additional container tools
# Install Hadolint (Dockerfile linter) - as a binary
RUN curl -fsSL https://github.com/hadolint/hadolint/releases/latest/download/hadolint-Linux-x86_64 -o /usr/local/bin/hadolint && \
    chmod +x /usr/local/bin/hadolint

# Install Dive (container image analyzer) - as a binary
RUN curl -fsSL https://github.com/wagoodman/dive/releases/latest/download/dive_linux_amd64.tar.gz -o /tmp/dive.tar.gz && \
    cd /tmp && \
    tar -xzf dive.tar.gz && \
    chmod +x dive && \
    mv dive /usr/local/bin/dive && \
    rm /tmp/dive.tar.gz

# Install Trivy (security scanner) - as a binary
RUN curl -fsSL https://github.com/aquasecurity/trivy/releases/latest/download/trivy_$(curl -fsSL https://api.github.com/repos/aquasecurity/trivy/releases/latest | jq -r '.tag_name' | sed 's/v//')/trivy_$(curl -fsSL https://api.github.com/repos/aquasecurity/trivy/releases/latest | jq -r '.tag_name' | sed 's/v//')_Linux-64bit.tar.gz -o /tmp/trivy.tar.gz && \
    cd /tmp && \
    tar -xzf trivy.tar.gz && \
    chmod +x trivy && \
    mv trivy /usr/local/bin/trivy && \
    rm /tmp/trivy.tar.gz

# Install DockerSlim for container optimization
RUN curl -fsSL https://github.com/docker-slim/docker-slim/releases/latest/download/dist_linux.tar.gz -o /tmp/docker-slim.tar.gz && \
    cd /tmp && \
    tar -xzf docker-slim.tar.gz && \
    chmod +x ./dist_linux/docker-slim* && \
    mv ./dist_linux/docker-slim* /usr/local/bin/ && \
    rm -rf /tmp/dist_linux /tmp/docker-slim.tar.gz

# Install Kompose (Docker Compose to Kubernetes converter)
RUN curl -fsSL https://github.com/kubernetes/kompose/releases/latest/download/kompose-linux-amd64 -o /tmp/kompose && \
    chmod +x /tmp/kompose && \
    mv /tmp/kompose /usr/local/bin/kompose

# Install Skopeo (container image inspection)
RUN apt-get update && \
    apt-get install -y skopeo && \
    rm -rf /var/lib/apt/lists/*

# Install crane (Google's container tool)
RUN curl -fsSL https://github.com/google/go-containerregistry/releases/latest/download/go-containerregistry_Linux_x86_64.tar.gz -o /tmp/crane.tar.gz && \
    cd /tmp && \
    tar -xzf crane.tar.gz && \
    chmod +x crane && \
    mv crane /usr/local/bin/crane && \
    rm /tmp/crane.tar.gz

# Install Docker Bench for Security
RUN git clone https://github.com/docker/docker-bench-security /tmp/docker-bench-security && \
    cd /tmp/docker-bench-security && \
    cp docker-bench-security.sh /usr/local/bin/docker-bench-security && \
    chmod +x /usr/local/bin/docker-bench-security && \
    rm -rf /tmp/docker-bench-security

# Install additional Docker ecosystem tools
# Install Okteto (Kubernetes development platform)
RUN curl -fsSL https://get.okteto.com -o /tmp/okteto.sh && \
    chmod +x /tmp/okteto.sh && \
    sh /tmp/okteto.sh && \
    rm /tmp/okteto.sh

# Install Rancher Desktop CLI (if available)
# Install Kitematic (Docker GUI - simplified approach)
RUN npm install -g dockerfile-utils 2>/dev/null || echo "npm not available, skipping dockerfile-utils"

# Install container management Python tools
RUN pip3 install \
    # Docker registry tools
    docker-registry-client \
    # Docker image analysis
    docker-explorer \
    # Container security
    docker-compose-viz \
    # Docker utilities
    docker-map \
    # For Docker automation
    docker-compose-script \
    && rm -rf ~/.cache/pip

# Install additional useful CLI tools for container development
RUN apt-get update && \
    apt-get install -y \
    # File and text utilities
    bat \
    ripgrep \
    fd-find \
    exa \
    fzf \
    zoxide \
    direnv \
    # Version control
    git-lfs \
    # Network tools
    netcat-openbsd \
    socat \
    && rm -rf /var/lib/apt/lists/*

# Install Kubernetes tools (for Docker Desktop integration)
# Install kubectl
RUN curl -fsSL -o /tmp/kubectl https://dl.k8s.io/release/$(curl -fsSL https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl && \
    chmod +x /tmp/kubectl && \
    mv /tmp/kubectl /usr/local/bin/kubectl

# Install Helm (Kubernetes package manager)
RUN curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# Install kind (Kubernetes in Docker)
RUN curl -fsSL https://kind.sigs.k8s.io/dl/v0.20.0/kind-linux-amd64 -o /tmp/kind && \
    chmod +x /tmp/kind && \
    mv /tmp/kind /usr/local/bin/kind

# Install Minikube
RUN curl -fsSL https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64 -o /tmp/minikube && \
    chmod +x /tmp/minikube && \
    mv /tmp/minikube /usr/local/bin/minikube

# Install additional Docker-related Node.js tools
RUN npm install -g \
    # Docker Compose tools
    docker-compose-cli \
    # Dockerfile tools
    dockerfile-lint \
    # Docker image tools
    docker-image-size \
    # Docker security
    docker-security \
    # Docker utilities
    docker-utils \
    && npm cache clean --force

# Set up Docker configuration
RUN mkdir -p $HOME/.docker && \
    cat > $HOME/.docker/config.json << EOF
{
    "experimental": "enabled",
    "features": {
        "buildkit": true
    },
    "credsStore": "desktop",
    "stackOrchestrator": "swarm"
}
EOF

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set working directory
WORKDIR $HOME

# Switch to non-root user
USER dockertool

# Expose common ports for Docker development
EXPOSE 2376 8080 9000

# Create a startup script that shows what's available
RUN echo '#!/bin/bash\nset -e\n\necho "Docker Tools Container Started"\necho "Available tools: $(docker --version 2>/dev/null && echo "Docker"), $(docker-compose --version 2>/dev/null && echo "Docker Compose"), $(trivy --version 2>/dev/null && echo "Trivy"), $(hadolint --help 2>/dev/null && echo "Hadolint")"\necho "To test Docker: docker run hello-world"\necho "To test Docker Compose: docker-compose --version"\necho "To run security scan: trivy image your-image"\necho "To lint Dockerfile: hadolint Dockerfile"\nexec "$@"' > /usr/local/bin/container-info.sh && \
    chmod +x /usr/local/bin/container-info.sh

# Default command
CMD ["/bin/bash", "-c", "/usr/local/bin/container-info.sh && exec bash"]