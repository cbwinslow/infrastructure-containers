FROM python:3.11-slim

LABEL maintainer="cbwinslow" \
      description="AI agents container with Crawl4ai, Crewsai, AutoGen, and other AI frameworks"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/aiagent
ENV PATH=$HOME/.local/bin:$PATH
ENV PYTHONPATH=$HOME/ai-tools:$PYTHONPATH

# Create non-root user
RUN groupadd -r aiagent && useradd -r -g aiagent -d $HOME -s /bin/bash aiagent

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
    # For AI tools
    build-essential \
    g++ \
    gcc \
    make \
    # For Python
    python3-dev \
    python3-pip \
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    # For various tools
    jq \
    yq \
    tree \
    rsync \
    postgresql-client \
    # For AI processing
    libffi-dev \
    libssl-dev \
    libxml2-dev \
    libxslt1-dev \
    libjpeg-dev \
    zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Install Node.js for some AI tools
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Create directories
RUN mkdir -p $HOME/ai-tools \
           $HOME/ai-workspace \
           $HOME/models \
           $HOME/data \
           $HOME/logs

# Install core Python packages needed for AI frameworks
RUN pip3 install --upgrade pip && \
    pip3 install \
    # Core AI packages
    numpy \
    pandas \
    requests \
    scipy \
    scikit-learn \
    # Web scraping (for Crawl4ai dependencies)
    beautifulsoup4 \
    lxml \
    requests-html \
    selenium \
    # Async tools
    asyncio \
    aiohttp \
    httpx \
    # Configuration
    python-dotenv \
    pyyaml \
    toml \
    # JSON and data processing
    orjson \
    pydantic \
    # Asyncio and async tools
    asyncssh \
    # Jupyter and development
    jupyter \
    jupyterlab \
    ipykernel \
    # For AI model processing
    torch \
    torchvision \
    torchaudio \
    transformers \
    tokenizers \
    datasets \
    accelerate \
    # Vector databases
    chromadb \
    weaviate-client \
    qdrant-client \
    pinecone-client \
    sentence-transformers \
    # LLM frameworks dependencies
    openai \
    anthropic \
    cohere \
    google-generativeai \
    # Database connectors
    psycopg2-binary \
    sqlalchemy \
    alembic \
    # For UI and web interfaces
    flask \
    fastapi \
    uvicorn \
    gradio \
    streamlit \
    # Testing and debugging
    pytest \
    pytest-asyncio \
    mock \
    # Security
    cryptography \
    pyjwt \
    # Logging
    structlog \
    loguru \
    && rm -rf ~/.cache/pip

# Install Crawl4ai
RUN pip3 install crawl4ai

# Install CrewAI
RUN pip3 install 'crewai[tools]'

# Install AutoGen
RUN pip3 install pyautogen

# Install LangGraph (modern approach to agent workflows)
RUN pip3 install langgraph langchain-core

# Install other AI agent frameworks
RUN pip3 install \
    # Semantic Kernel
    semantic-kernel \
    # Haystack
    haystack-ai \
    # LlamaIndex
    llama-index \
    llama-index-readers-web \
    llama-index-readers-file \
    # Guardrails
    guardrails-ai \
    # Multi-agent frameworks
    pettingzoo \
    # Memory and state management
    diskcache \
    && rm -rf ~/.cache/pip

# Install additional AI tools
RUN pip3 install \
    # Model optimization
    optimum \
    onnx \
    onnxruntime \
    # Vision processing
    pillow \
    opencv-python \
    # Audio processing
    pydub \
    librosa \
    # Text processing
    spacy \
    nltk \
    textstat \
    # Time-series
    ta \
    ta-lib-python \
    # For web automation
    playwright \
    && rm -rf ~/.cache/pip

# Download spaCy model
RUN python3 -c "import spacy; spacy.cli.download('en_core_web_sm')"

# Install Node.js packages that are useful for AI tools
RUN npm install -g \
    # For web processing
    puppeteer \
    playwright \
    # For API tools
    nodemon \
    pm2 \
    # For development
    typescript \
    ts-node \
    && npm cache clean --force

# Install additional Python tools for AI development
RUN pip3 install \
    # Code analysis
    black \
    flake8 \
    isort \
    autopep8 \
    # Jupyter extensions
    jupyter_contrib_nbextensions \
    # Profiling
    memory-profiler \
    line-profiler \
    # Visualization
    matplotlib \
    seaborn \
    plotly \
    # For working with documents
    pypdf \
    python-docx \
    python-pptx \
    # For working with different data formats
    python-magic \
    python-slugify \
    && rm -rf ~/.cache/pip

# Set up a basic configuration for AI tools
RUN mkdir -p $HOME/.config/ai-tools && \
    echo '{"model_cache_dir": "/home/aiagent/models", "data_dir": "/home/aiagent/data", "workspace_dir": "/home/aiagent/ai-workspace"}' > $HOME/.config/ai-tools/config.json

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set working directory
WORKDIR $HOME

# Switch to non-root user
USER aiagent

# Expose common ports for web interfaces
EXPOSE 8000 8501 7860

# Create a startup script that shows what's available
RUN echo '#!/bin/bash\nset -e\n\necho "AI Agents Container Started"\necho "Available frameworks: Crawl4ai, CrewAI, AutoGen, LangGraph, LlamaIndex"\necho "To run Crawl4ai: python3 -c \"from crawl4ai import WebCrawler; crawler = WebCrawler(); print(\\\"Crawl4ai ready\\\")\""\necho "To test CrewAI: python3 -c \"from crewai import Agent; print(\\\"CrewAI ready\\\")\""\necho "To test AutoGen: python3 -c \"import autogen; print(\\\"AutoGen ready\\\")\""\necho "Available tools: $(python3 -c \"import crawl4ai; import crewai; import autogen; print(\\\"All frameworks loaded successfully\\\")\" 2>/dev/null || echo \"Framework test failed\")"\nexec "$@"' > /usr/local/bin/container-info.sh && \
    chmod +x /usr/local/bin/container-info.sh

# Default command
CMD ["/bin/bash", "-c", "/usr/local/bin/container-info.sh && exec bash"]