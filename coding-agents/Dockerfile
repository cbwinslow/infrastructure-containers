FROM ubuntu:24.04

LABEL maintainer="cbwinslow" \
      description="Coding terminal agents container with Cursor, Cline, Continue, and other AI coding tools"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/coder
ENV PATH=$HOME/.local/bin:$PATH
ENV NODE_ENV=development

# Create non-root user
RUN groupadd -r coder && useradd -r -g coder -d $HOME -s /bin/bash coder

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
    # For Node.js and development
    nodejs \
    npm \
    build-essential \
    g++ \
    gcc \
    make \
    pkg-config \
    # For Python development
    python3 \
    python3-pip \
    python3-venv \
    python3-dev \
    # For Go development
    golang-go \
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    # For configuration and processing
    jq \
    yq \
    tree \
    rsync \
    # For various tools
    libx11-dev \
    libxkbfile-dev \
    libsecret-1-dev \
    libxss-dev \
    libgtk-3-dev \
    libnss3-dev \
    libasound2-dev \
    # For terminal tools
    cmake \
    ninja-build \
    file \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create directories
RUN mkdir -p $HOME/.local/share \
           $HOME/projects \
           $HOME/code-workspace \
           $HOME/ai-configs \
           $HOME/extensions \
           $HOME/logs

# Install Node.js packages globally that are needed for coding tools
RUN npm install -g \
    # Package managers
    npm@latest \
    npx \
    yarn \
    pnpm \
    # Development tools
    typescript \
    ts-node \
    nodemon \
    pm2 \
    serve \
    http-server \
    # VS Code extensions manager
    vsce \
    # Code formatting
    prettier \
    # Linting
    eslint \
    # Language servers
    typescript-language-server \
    bash-language-server \
    dockerfile-language-server-nodejs \
    yaml-language-server \
    # For coding tools
    @vscode/vscode-languagedrops \
    && npm cache clean --force

# Install Python packages for development
RUN pip3 install \
    # Code analysis
    black \
    flake8 \
    isort \
    autopep8 \
    # Language servers
    python-lsp-server[all] \
    yapf \
    # Development tools
    jupyter \
    jupyterlab \
    ipykernel \
    # For AI coding tools
    openai \
    anthropic \
    langchain \
    llama-index \
    # For configuration
    python-dotenv \
    pyyaml \
    toml \
    # For testing
    pytest \
    pytest-asyncio \
    mock \
    # For documentation
    sphinx \
    sphinx-rtd-theme \
    && rm -rf ~/.cache/pip

# Install Cline (AI coding assistant CLI tool)
RUN npm install -g @coderabbitai/cline

# Install Cursor as a VS Code fork (using code-server as base)
RUN npm install -g code-server

# Install Continue (AI pair programming tool)
RUN pip3 install continue

# Install Tabby (self-hosted AI coding assistant)
RUN npm install -g @tabbyml/tabby

# Install Codeium (AI-powered code acceleration)
RUN npm install -g @codeium/commander

# Install code-auto-comment (for auto-comment generation)
RUN npm install -g code-auto-comment

# Install Aider (AI pair programming in your terminal)
RUN pip3 install aider-chat

# Install GPT Engineer (automatic programming agent)
RUN pip3 install gpt-engineer

# Install Aider CLI for AI coding assistance
RUN pip3 install aider-chat

# Install additional AI coding tools
RUN pip3 install \
    # Semantic search for code
    semantic-code-search \
    # Code documentation
    automanual \
    # Code generation
    gpt-code-ui \
    # For code analysis
    tree-sitter \
    tree-sitter-cli \
    && rm -rf ~/.cache/pip

# Install additional useful terminal coding tools
# Install ripgrep for fast searching
RUN apt-get update && \
    apt-get install -y ripgrep fd-find && \
    rm -rf /var/lib/apt/lists/*

# Install bat for better cat
RUN apt-get update && \
    apt-get install -y bat && \
    rm -rf /var/lib/apt/lists/*

# Install eza for better ls
RUN apt-get update && \
    apt-get install -y eza && \
    rm -rf /var/lib/apt/lists/*

# Install fzf for fuzzy finding
RUN git clone --depth 1 https://github.com/junegunn/fzf.git $HOME/.fzf && \
    $HOME/.fzf/install --bin

# Install zoxide for smart directory jumping
RUN curl -sS https://webinstall.dev/zoxide | bash -s -- --yes

# Install direnv for environment management
RUN apt-get update && \
    apt-get install -y direnv && \
    rm -rf /var/lib/apt/lists/*

# Set up code-server extensions directory
RUN mkdir -p $HOME/.local/share/code-server/extensions

# Install essential VS Code extensions for AI coding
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
    --install-extension github.copilot-chat \
    --install-extension continue.continue \
    --install-extension tabbyml.inline-chat \
    --install-extension codeium.codeium \
    --install-extension qwtel.inline-suggestions \
    --install-extension streetsidesoftware.code-spell-checker

# Set up Continue configuration
RUN mkdir -p $HOME/.continue \
    && cat > $HOME/.continue/config.json << 'EOF'
{
    "modelSettings": {
        "openai": {
            "model": "gpt-3.5-turbo",
            "apiBase": null,
            "apiKey": null,
            "maxTokens": null,
            "temperature": null
        }
    },
    "customCommands": [
        {
            "name": "docs",
            "prompt": "Write detailed documentation for the selected code including docstrings, type hints, and comments explaining the logic.",
            "description": "Generate documentation for selected code"
        },
        {
            "name": "test",
            "prompt": "Write comprehensive unit tests for the selected code using pytest, including edge cases and error handling.",
            "description": "Generate tests for selected code"
        },
        {
            "name": "refactor",
            "prompt": "Refactor the selected code to improve readability, performance, and maintainability while preserving functionality.",
            "description": "Refactor selected code"
        }
    ],
    "embeddingModel": {
        "model": "sentence-transformers/all-MiniLM-L6-v2",
        "apiBase": null,
        "apiKey": null
    },
    "telemetry": {
        "allowTelemetry": false
    }
}
EOF

# Set up Tabby configuration
RUN cat > $HOME/.tabby/config.toml << 'EOF'
[server]
host = "0.0.0.0"
port = 5000
model = "default"
device = "cpu"
parallelism = 1
context = 4096
chat = true

[api]
token = "your-token-here"
EOF

# Install additional coding utilities
RUN npm install -g \
    # Code analysis
    @commitlint/cli \
    @commitlint/config-conventional \
    # Git hooks
    husky \
    lint-staged \
    # Code generators
    yo \
    generator-code \
    # Documentation
    @compodoc/compodoc \
    # Testing
    jest \
    mocha \
    jasmine \
    # For web development
    webpack \
    vite \
    create-react-app \
    && npm cache clean --force

# Install GitHub CLI for version control
RUN curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | gpg --dearmor -o /usr/share/keyrings/githubcli-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | tee /etc/apt/sources.list.d/github-cli.list > /dev/null && \
    apt-get update && \
    apt-get install -y gh && \
    rm -rf /var/lib/apt/lists/*

# Set up Git configuration
RUN git config --global user.name "cbwinslow" && \
    git config --global user.email "blaine.winslow@gmail.com"

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set working directory
WORKDIR $HOME

# Switch to non-root user
USER coder

# Expose common ports for web interfaces
EXPOSE 8080 5000 8000

# Create a startup script that shows what's available
RUN echo '#!/bin/bash\nset -e\n\necho "Coding Terminal Agents Container Started"\necho "Available tools: $(code-server --version 2>/dev/null && echo "code-server"), $(cline --version 2>/dev/null && echo "Cline"), $(aider --help 2>/dev/null && echo "Aider"), $(tabby --help 2>/dev/null && echo "Tabby")"\necho "To start code-server: code-server --bind-addr 0.0.0.0:8080 --auth none /home/coder/code-workspace"\necho "To start Continue: continue-server"\necho "To use Aider: aider /path/to/code"\necho "To use Cline: cline <message>"\nexec "$@"' > /usr/local/bin/container-info.sh && \
    chmod +x /usr/local/bin/container-info.sh

# Default command
CMD ["/bin/bash", "-c", "/usr/local/bin/container-info.sh && exec bash"]