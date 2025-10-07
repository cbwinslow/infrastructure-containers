FROM python:3.11-slim

LABEL maintainer="cbwinslow" \
      description="Llama Stack Server - Unified API layer for Llama models with Inference, RAG, Agents, Tools, Safety, Evals, and Telemetry"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/llama
ENV PATH=$HOME/.local/bin:$PATH
ENV PYTHONPATH=$HOME/llama-stack:$PYTHONPATH
ENV LLAMA_STACK_DISTRIBUTION=meta-reference

# Create non-root user
RUN groupadd -r llama && useradd -r -g llama -d $HOME -s /bin/bash llama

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
    # For Python/C++ compilation
    build-essential \
    g++ \
    gcc \
    make \
    pkg-config \
    # For AI processing
    python3-dev \
    # For CUDA support (if GPU available)
    pciutils \
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    # For various tools
    jq \
    yq \
    tree \
    rsync \
    # For model downloads
    aria2 \
    # For web processing
    libffi-dev \
    libssl-dev \
    # For audio/image processing
    libjpeg-dev \
    zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create directories
RUN mkdir -p $HOME/.llama-stack \
           $HOME/models \
           $HOME/data \
           $HOME/logs \
           $HOME/configs \
           $HOME/templates

# Install Python packages
RUN pip3 install --upgrade pip && \
    pip3 install \
    # Core Llama Stack
    llama_stack \
    llama-stack-client \
    # For model serving
    torch \
    torchvision \
    torchaudio \
    # For web APIs
    fastapi \
    uvicorn \
    pydantic \
    # For async processing
    asyncio \
    aiohttp \
    httpx \
    # For data processing
    pandas \
    numpy \
    scipy \
    # For configuration
    python-dotenv \
    pyyaml \
    toml \
    # For CLI tools
    click \
    typer \
    # For logging
    structlog \
    loguru \
    # For JSON processing
    orjson \
    # For web processing
    requests \
    beautifulsoup4 \
    lxml \
    # For database operations
    sqlalchemy \
    psycopg2-binary \
    # For security
    cryptography \
    pyjwt \
    # For testing
    pytest \
    pytest-asyncio \
    # For image processing
    pillow \
    opencv-python \
    # For audio processing
    pydub \
    librosa \
    # For text processing
    nltk \
    spacy \
    sentence-transformers \
    # For vector databases
    chromadb \
    weaviate-client \
    qdrant-client \
    # For model optimization
    optimum \
    onnx \
    onnxruntime \
    # For performance
    diskcache \
    # Additional AI libraries
    transformers \
    datasets \
    accelerate \
    && rm -rf ~/.cache/pip

# Download spaCy model
RUN python3 -c "import spacy; spacy.cli.download('en_core_web_sm")'

# Install additional tools that are useful for Llama Stack
RUN pip3 install \
    # For model quantization
    auto-gptq \
    # For model serving
    vllm \
    # For evaluation metrics
    evaluate \
    rouge-score \
    # For monitoring
    prometheus-client \
    # For distributed computing
    ray \
    && rm -rf ~/.cache/pip

# Install the Llama Stack CLI
RUN pip3 install llama_stack

# Set up default configurations
RUN cat > $HOME/.llama-stack/config.yaml << 'EOF'
# Llama Stack Server Configuration
server:
  host: 0.0.0.0
  port: 5000
  log_level: INFO

models:
  download_dir: /home/llama/models
  cache_dir: /home/llama/models/cache

api:
  inference: enabled
  rag: enabled
  agents: enabled
  tools: enabled
  safety: enabled
  evals: enabled
  telemetry: enabled

providers:
  inference: meta-reference
  memory: meta-reference
  safety: meta-reference
  agents: meta-reference
EOF

# Create a startup script for different templates
RUN cat > $HOME/start-server.sh << 'EOF'
#!/bin/bash
set -e

TEMPLATE=${LLAMA_STACK_TEMPLATE:-"meta-reference"}
INFERENCE_MODEL=${INFERENCE_MODEL:-"meta-llama/Llama-3.2-3B-Instruct"}
HOST=${LLAMA_STACK_HOST:-"0.0.0.0"}
PORT=${LLAMA_STACK_PORT:-5000}

echo "Starting Llama Stack Server with template: $TEMPLATE"
echo "Inference model: $INFERENCE_MODEL"
echo "Server at: $HOST:$PORT"

# Start the Llama Stack server
if [ -n "$INFERENCE_MODEL" ]; then
    export INFERENCE_MODEL="$INFERENCE_MODEL"
fi

llama stack build --run --template "$TEMPLATE" --port "$PORT"
EOF

RUN chmod +x $HOME/start-server.sh

# Create a model download script
RUN cat > $HOME/download-model.sh << 'EOF'
#!/bin/bash
set -e

MODEL_ID=${MODEL_ID:-"meta-llama/Llama-3.2-3B-Instruct"}
META_URL=${META_URL:-""}

echo "Downloading model: $MODEL_ID"

if [ -n "$META_URL" ]; then
    llama model download --source meta --model-id "$MODEL_ID" --meta-url "$META_URL"
else
    # Try to download from HuggingFace if available
    echo "META_URL not provided, please provide access to Meta model repository"
    echo "Usage: META_URL=<your_meta_url> MODEL_ID=<model_id> $0"
    exit 1
fi
EOF

RUN chmod +x $HOME/download-model.sh

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set working directory
WORKDIR $HOME

# Switch to non-root user
USER llama

# Expose main API port and additional ports
EXPOSE 5000 5001 5002

# Create a startup script that shows what's available
RUN echo '#!/bin/bash\nset -e\n\necho "Llama Stack Server Container Started"\necho "To start server: $HOME/start-server.sh"\necho "To download model: $HOME/download-model.sh"\necho "Environment variables:"\necho "  - LLAMA_STACK_TEMPLATE: Template to use (default: meta-reference)"\necho "  - INFERENCE_MODEL: Model to serve (default: meta-llama/Llama-3.2-3B-Instruct)"\necho "  - LLAMA_STACK_PORT: Port to run on (default: 5000)"\necho "Available commands: llama, python, pip"\nexec "$@"' > /usr/local/bin/container-info.sh && \
    chmod +x /usr/local/bin/container-info.sh

# Default command
CMD ["/bin/bash", "-c", "/usr/local/bin/container-info.sh && exec bash"]