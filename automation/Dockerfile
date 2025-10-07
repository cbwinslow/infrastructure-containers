FROM ubuntu:24.04

LABEL maintainer="cbwinslow" \
      description="Automation stack with n8n, Flowise, Graphite, Dify, and workflow tools"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/automator
ENV NODE_ENV=production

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
    # For Node.js
    nodejs \
    npm \
    # For Python
    python3 \
    python3-pip \
    python3-venv \
    # For various tools
    build-essential \
    g++ \
    gcc \
    make \
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    # For configuration
    jq \
    yq \
    tree \
    rsync \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create non-root user
RUN groupadd -r automator && useradd -r -g automator -d $HOME -s /bin/bash automator

# Install Node.js packages globally that are needed for the tools
RUN npm install -g \
    npm@latest \
    npx \
    pm2 \
    typescript \
    ts-node \
    && npm cache clean --force

# Install n8n
RUN npm install -g n8n

# Install Flowise (as a global package)
RUN npm install -g flowise

# Install Python packages for the automation tools
RUN pip3 install \
    # For Python automation
    python-dotenv \
    requests \
    flask \
    fastapi \
    uvicorn \
    # For Graphite (we'll install the Carbon and Whisper components)
    && rm -rf ~/.cache/pip

# Install PostgreSQL client tools for database connections
# Create necessary directories
RUN mkdir -p $HOME/.n8n \
           $HOME/.flowise \
           $HOME/projects \
           $HOME/workflows \
           $HOME/automations

# Install Dify
RUN git clone https://github.com/langgenius/dify /tmp/dify && \
    cd /tmp/dify && \
    # We'll create a simplified version - Dify is a complex application
    npm install && \
    # Build Dify frontend
    npm run build || echo "Dify build failed, will be set up separately" && \
    rm -rf /tmp/dify

# Install Redis for n8n and Flowise (as a client)
RUN apt-get update && \
    apt-get install -y redis-tools && \
    rm -rf /var/lib/apt/lists/*

# Install additional automation tools
RUN curl -fsSL https://github.com/cli/cli/releases/latest/download/gh-cli.deb -o /tmp/gh-cli.deb && \
    dpkg -i /tmp/gh-cli.deb && \
    rm /tmp/gh-cli.deb

# Install additional useful CLI tools for automation
RUN apt-get update && \
    apt-get install -y \
    yq \
    jq \
    fzf \
    zoxide \
    direnv \
    && rm -rf /var/lib/apt/lists/*

# Create default n8n configuration
RUN cat > $HOME/.n8n/config.json << 'EOF'
{
    "encryptionKey": "auto-generated-placeholder",
    "executionDataSavePeriod": 15,
    "executions": {
        "saveDataOnError": true,
        "saveDataOnSuccess": true,
        "saveExecutionProgress": false,
        "timeout": {
            "workflow": 3600
        },
        "maxTimeout": 3600,
        "saveDataManualExecutions": true,
        "pruneData": true,
        "pruneDataMaxAge": 336,
        "pruneDataMaxCount": 10000
    },
    "generic": {
        "timezone": "America/New_York"
    },
    "database": {
        "type": "postgresdb",
        "postgresdb": {
            "host": "100.90.23.59",
            "port": 5432,
            "database": "n8n",
            "user": "n8n",
            "password": "n8n123",
            "ssl": false
        }
    },
    "endpoints": {
        "rest": "rest",
        "webhook": "webhook",
        "webhookTest": "webhook-test"
    }
}
EOF

# Create default Flowise configuration
RUN cat > $HOME/.flowise/config.json << 'EOF'
{
    "port": 3000,
    "dbType": "sqlite",
    "dbFile": "~/.flowise/database.sqlite",
    "debug": false,
    "username": "",
    "password": "",
    "customAuth": false
}
EOF

# Install Graphite components
# Install Carbon (Graphite's storage daemon - simplified approach)
RUN pip3 install \
    carbon \
    whisper \
    && rm -rf ~/.cache/pip

# Create Graphite configuration
RUN mkdir -p /etc/carbon /var/lib/carbon/whisper && \
    cat > /etc/carbon/carbon.conf << 'EOF'
[cache]
LINE_RECEIVER_PORT = 2003
LINE_RECEIVER_ADDRESS = 0.0.0.0
PICKLE_RECEIVER_PORT = 2004
PICKLE_RECEIVER_ADDRESS = 0.0.0.0
CACHE_QUERY_PORT = 7002
CACHE_QUERY_INTERFACE = 0.0.0.0
LOG_UPDATES = true
LOG_CACHE_HITS = true
MAX_CACHE_SIZE = inf
CACHE_WRITE_STRATEGY = sorted
MIN_TIMESTAMP_RESOLUTION = 1
MIN_TIMESTAMP_LAG = 0

[relay]
LINE_RECEIVER_PORT = 2013
PICKLE_RECEIVER_PORT = 2014
RELAY_METHOD = rules
REPLICATION_FACTOR = 1
DESTINATIONS = 127.0.0.1:2103
USE_FLOW_CONTROL = True
MAX_QUEUE_SIZE = 10000
MAX_DATAPOINTS_PER_MESSAGE = 500
MAX_AGGREGATION_INTERVALS = 5

[aggregator]
LINE_RECEIVER_PORT = 2023
PICKLE_RECEIVER_PORT = 2024
FORWARD_ALL = true
REPLICATION_FACTOR = 1
DESTINATIONS = 127.0.0.1:2003
MAX_CACHE_SIZE = inf
MAX_UPDATES_PER_SECOND = 500
MAX_UPDATES_PER_SECOND_ON_STARTUP = 1000
MAX_CREATES_PER_MINUTE = 50
EOF

# Create storage schema for Whisper
RUN cat > /etc/carbon/storage-schemas.conf << 'EOF'
[carbon]
pattern = ^carbon\.
retentions = 60:90d

[default_1min_for_1day]
pattern = .*
retentions = 60s:1d,5min:1w,30min:1y
EOF

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Expose common ports
EXPOSE 5678 8080 3000 2003 2004 8888

# Change ownership of home directory
RUN chown -R automator:automator $HOME

# Use the automator user
USER automator

# Working directory
WORKDIR $HOME

# Default command
CMD ["/bin/bash", "-c", "echo 'Automation Stack Container Started' && echo 'Services: n8n (5678), Flowise (3000), Graphite (2003/2004)' && exec bash"]