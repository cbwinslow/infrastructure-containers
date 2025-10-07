FROM ubuntu:24.04

LABEL maintainer="cbwinslow" \
      description="Development tools container with terminal agents, code editors, package managers, and AI tools"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/developer
ENV PATH=$HOME/.local/bin:$PATH

# Create non-root user
RUN groupadd -r developer && useradd -r -g developer -d $HOME -s /bin/bash developer

# Install base packages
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
    # For terminal tools
    build-essential \
    g++ \
    gcc \
    make \
    cmake \
    pkg-config \
    # For AI tools
    python3 \
    python3-pip \
    python3-venv \
    # For nodejs
    nodejs \
    npm \
    # For Go
    golang-go \
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    ssh \
    openssh-server \
    # Security tools
    ca-certificates \
    gnupg \
    lsb-release \
    # For various tools
    jq \
    yq \
    tree \
    rsync \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Install Node.js packages
RUN npm install -g \
    # Package managers
    npm@latest \
    npx \
    pnpm \
    yarn \
    # Development tools
    typescript \
    ts-node \
    nodemon \
    pm2 \
    serve \
    http-server \
    # AI/Code tools
    @vscode/vscode-languagedrops \
    && npm cache clean --force

# Install Bun
RUN curl -fsSL https://bun.sh/install | bash && \
    echo 'export BUN_INSTALL="$HOME/.bun"' >> $HOME/.bashrc && \
    echo 'export PATH="$HOME/.bun/bin:$PATH"' >> $HOME/.bashrc

# Install uv (Python package manager) - previously known as astra
RUN pip3 install uv

# Install code-server
RUN mkdir -p /tmp/codeserver && \
    cd /tmp/codeserver && \
    curl -fOL https://github.com/coder/code-server/releases/latest/download/code-server_amd64.deb && \
    dpkg -i code-server_amd64.deb && \
    rm -rf /tmp/codeserver

# Install Cursor (VSCode fork) - as a placeholder (would need to be downloaded separately)
# For now, we'll link VSCode as it's similar functionality
RUN ln -s /usr/bin/code /usr/local/bin/cursor 2>/dev/null || echo "VSCode not available, skipping cursor alias"

# Install terminal tools
# Install charm (terminal UI tools)
RUN curl -fsSL https://raw.githubusercontent.com/jorgebucaran/autopair.fish/master/functions/autopair.fish -o /tmp/autopair.fish 2>/dev/null || echo "Skipping autopair.fish"

# Install Ollama
RUN curl -fsSL https://ollama.ai/install.sh | sh

# Install LocalAI (as a binary)
RUN curl -fsSL https://github.com/go-skynet/LocalAI/releases/latest/download/local-ai_Linux_x86_64.tar.gz -o /tmp/local-ai.tar.gz && \
    tar -xzf /tmp/local-ai.tar.gz -C /usr/local/bin && \
    chmod +x /usr/local/bin/local-ai && \
    rm /tmp/local-ai.tar.gz

# Install LocalRecall (placeholder - would need specific installation)
# Install LocalAGI (placeholder - would need git clone and build)

# Install additional development tools
RUN curl -fsSL https://github.com/cli/cli/releases/latest/download/gh-cli.deb -o /tmp/gh-cli.deb && \
    dpkg -i /tmp/gh-cli.deb && \
    rm /tmp/gh-cli.deb

# Install Docker CLI (but not daemon - use host Docker)
RUN curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null && \
    apt-get update && \
    apt-get install -y docker-ce-cli && \
    rm -rf /var/lib/apt/lists/*

# Install Podman as alternative
RUN apt-get update && apt-get install -y podman && rm -rf /var/lib/apt/lists/*

# Install additional useful CLI tools
RUN apt-get update && \
    apt-get install -y \
    bat \
    ripgrep \
    fd-find \
    exa \
    fzf \
    zoxide \
    direnv \
    && rm -rf /var/lib/apt/lists/*

# Install Go tools
RUN go install golang.org/x/tools/gopls@latest && \
    go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest && \
    go install github.com/fatih/gomodifytags@latest

# Create directories
RUN mkdir -p $HOME/.local/share/code-server \
           $HOME/.config \
           $HOME/projects \
           $HOME/tools

# Install Python packages that are commonly used
RUN pip3 install \
    # Code analysis
    black \
    flake8 \
    isort \
    autopep8 \
    # AI/ML packages
    numpy \
    pandas \
    requests \
    # Development tools
    jupyter \
    flask \
    django \
    # For AI tools
    openai \
    langchain \
    transformers \
    torch \
    # Database tools
    psycopg2-binary \
    mysql-connector-python \
    # Testing tools
    pytest \
    pytest-cov \
    mock \
    # Web development
    beautifulsoup4 \
    scrapy \
    selenium \
    httpx \
    aiohttp \
    # JSON/Config tools
    pyyaml \
    toml \
    python-dotenv \
    # Async tools
    asyncio \
    && rm -rf ~/.cache/pip

# Copy custom tools and configurations
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set up code-server extensions
RUN code-server --install-extension ms-python.python \
    --install-extension ms-vscode.vscode-typescript-next \
    --install-extension ms-vscode.vscode-json \
    --install-extension bradlc.vscode-tailwindcss \
    --install-extension esbenp.prettier-vscode \
    --install-extension dbaeumer.vscode-eslint \
    --install-extension redhat.vscode-yaml \
    --install-extension ms-azuretools.vscode-docker \
    --install-extension golang.go \
    --install-extension github.copilot \
    --install-extension github.copilot-chat

# Create a simple startup script
RUN echo '#!/bin/bash\nset -e\n\necho "Development Tools Container Started"\necho "Available tools: $(which node), $(which python3), $(which code-server), $(which ollama), $(which local-ai), etc."\necho "To start code-server: code-server --bind-addr 0.0.0.0:8080 --auth none"\necho "To start Ollama: ollama serve"\necho "To start LocalAI: local-ai --config /path/to/config.yaml"\nexec "$@"' > /usr/local/bin/container-info.sh && \
    chmod +x /usr/local/bin/container-info.sh

# Set working directory
WORKDIR $HOME

# Switch to non-root user
USER developer

# Expose common ports
EXPOSE 8080 11434 8082

# Default command
CMD ["/bin/bash", "-c", "/usr/local/bin/container-info.sh && exec bash"]