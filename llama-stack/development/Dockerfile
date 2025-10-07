FROM python:3.11-slim

LABEL maintainer="cbwinslow" \
      description="Llama Stack Development - Complete development environment with server, client, and model management tools"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/llama-dev
ENV PATH=$HOME/.local/bin:$PATH
ENV PYTHONPATH=$HOME/llama-dev:$PYTHONPATH
ENV LLAMA_STACK_DISTRIBUTION=meta-reference
ENV HF_HOME=/home/llama-dev/huggingface
ENV TRANSFORMERS_CACHE=/home/llama-dev/models/transformers-cache

# Create non-root user
RUN groupadd -r llamadev && useradd -r -g llamadev -d $HOME -s /bin/bash llamadev

# Install system dependencies
RUN apt-get update && apt-get install -y \
    # Essential packages
    curl \
    wget \
    git \
    git-lfs \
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
    # For Node.js and JavaScript
    nodejs \
    npm \
    # For Python/C++ compilation
    build-essential \
    g++ \
    gcc \
    make \
    pkg-config \
    python3-dev \
    # For Java/Kotlin development
    openjdk-17-jdk \
    # For GPU support (if available)
    pciutils \
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    # For downloads and transfers
    aria2 \
    rsync \
    # For various tools
    jq \
    yq \
    tree \
    # For development
    cmake \
    ninja-build \
    # For image/audio processing
    libjpeg-dev \
    zlib1g-dev \
    # For security and crypto
    libffi-dev \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create directories
RUN mkdir -p $HOME/.llama-stack \
           $HOME/.config/llama \
           $HOME/models \
           $HOME/models/{downloaded,quantized,served,cache} \
           $HOME/datasets \
           $HOME/projects \
           $HOME/examples \
           $HOME/templates \
           $HOME/logs \
           $HOME/configs \
           $HOME/scripts \
           $HOME/tests

# Install Node.js packages for TypeScript client
RUN npm install -g \
    # Package managers
    npm@latest \
    npx \
    yarn \
    pnpm \
    # TypeScript development
    typescript \
    ts-node \
    # Development tools
    nodemon \
    pm2 \
    serve \
    http-server \
    # Linting and formatting
    prettier \
    eslint \
    # For web development
    webpack \
    vite \
    # For testing
    jest \
    mocha \
    && npm cache clean --force

# Install Java packages for Kotlin client development
# Install Gradle for Kotlin builds
RUN wget -qO - https://gradle.org/release/gradle-8.5-bin.zip -P /tmp && \
    unzip -d /opt /tmp/gradle-8.5-bin.zip && \
    ln -s /opt/gradle-8.5/bin/gradle /usr/bin/gradle

# Install Python packages for complete Llama Stack environment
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
    datasets \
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
    # For model downloading
    huggingface-hub \
    git-lfs-python \
    # For model management
    transformers \
    accelerate \
    safetensors \
    # For model optimization (quantization)
    auto-gptq \
    exllamav2 \
    # For model analysis
    diskcache \
    # For visualization and monitoring
    matplotlib \
    seaborn \
    plotly \
    # For development
    jupyter \
    jupyterlab \
    ipykernel \
    # For code quality
    black \
    flake8 \
    isort \
    autopep8 \
    pylint \
    mypy \
    # For documentation
    sphinx \
    sphinx-rtd-theme \
    # For virtual environment management
    virtualenv \
    # For model evaluation
    evaluate \
    rouge-score \
    # For monitoring
    prometheus-client \
    # For distributed computing
    ray \
    # For web UI
    gradio \
    streamlit \
    # For performance
    psutil \
    # For additional AI libraries
    llama-index \
    langchain \
    # For code analysis
    tree-sitter \
    tree-sitter-cli \
    && rm -rf ~/.cache/pip

# Download spaCy model
RUN python3 -c "import spacy; spacy.cli.download('en_core_web_sm')"

# Install additional development tools
RUN pip3 install \
    # For model conversion
    tf2onnx \
    # For quantization
    bitsandbytes \
    autoawq \
    # For model compression
    neural-compressor \
    # For ONNX optimization
    onnxsim \
    # For model provenance
    model-provenance \
    # For model security
    model-security \
    # For additional evaluation
    bleurt \
    bert-score \
    && rm -rf ~/.cache/pip

# Install the Llama Stack CLI
RUN pip3 install llama_stack

# Create development project templates
RUN cat > $HOME/templates/basic_app.py << 'EOF'
#!/usr/bin/env python3
"""
Basic Llama Stack Application Template
"""
import asyncio
import os
from llama_stack_client import AsyncLlamaStackClient
from dotenv import load_dotenv

load_dotenv()

class LlamaStackApp:
    def __init__(self):
        self.client = AsyncLlamaStackClient(
            base_url=os.getenv("LLAMA_STACK_URL", "http://llama-stack-server:5000"),
            timeout=60.0
        )
    
    async def chat_completion(self, messages, model="meta-llama/Llama-3.2-3B-Instruct"):
        """Run chat completion with the Llama Stack server"""
        try:
            response = await self.client.inference.chat_completion(
                messages=messages,
                model=model
            )
            return response.choices[0].message.content
        except Exception as e:
            print(f"Error: {e}")
            return None
    
    async def run_rag_query(self, query, model="meta-llama/Llama-3.2-3B-Instruct"):
        """Run RAG query using the Llama Stack server"""
        try:
            response = await self.client.rag.query(
                query=query,
                model=model
            )
            return response
        except Exception as e:
            print(f"Error: {e}")
            return None
    
    async def run_agent_task(self, task, model="meta-llama/Llama-3.2-3B-Instruct"):
        """Run an agent task using the Llama Stack server"""
        try:
            response = await self.client.agents.create(
                model=model,
                instructions=f"Complete this task: {task}"
            )
            return response
        except Exception as e:
            print(f"Error: {e}")
            return None

async def main():
    app = LlamaStackApp()
    
    # Example chat completion
    messages = [
        {"role": "user", "content": "What is the capital of France?"}
    ]
    
    response = await app.chat_completion(messages)
    if response:
        print(f"Response: {response}")

if __name__ == "__main__":
    asyncio.run(main())
EOF

# Create a Jupyter notebook template
RUN cat > $HOME/templates/llama_stack_notebook.ipynb << 'EOF'
{
 "cells": [
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "# Llama Stack Jupyter Notebook Template\n",
    "\n",
    "This notebook demonstrates how to use the Llama Stack client in Jupyter."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": [
    "# Install and import required packages\n",
    "import sys\n",
    "import asyncio\n",
    "from llama_stack_client import AsyncLlamaStackClient\n",
    "import pandas as pd\n",
    "import numpy as np"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": [
    "# Initialize the client\n",
    "client = AsyncLlamaStackClient(\n",
    "    base_url=\"http://llama-stack-server:5000\",  # Replace with your server URL\n",
    "    timeout=60.0\n",
    ")\n",
    "\n",
    "print(\"Llama Stack client initialized!\")"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": [
    "# Example: Run a chat completion\n",
    "async def run_chat_completion():\n",
    "    response = await client.inference.chat_completion(\n",
    "        messages=[{\n",
    "            \"role\": \"user\",\n",
    "            \"content\": \"Explain quantum computing in simple terms.\"\n",
    "        }],\n",
    "        model=\"meta-llama/Llama-3.2-3B-Instruct\"  # Replace with your model\n",
    "    )\n",
    "    return response.choices[0].message.content\n",
    "\n",
    "# Run the example\n",
    "result = asyncio.run(run_chat_completion())\n",
    "print(result)"
   ]
  }
 ],
 "metadata": {
  "kernelspec": {
   "display_name": "Python 3",
   "language": "python",
   "name": "python3"
  },
  "language_info": {
   "codemirror_mode": {
    "name": "ipython",
    "version": 3
   },
   "file_extension": ".py",
   "mimetype": "text/x-python",
   "name": "python",
   "nbconvert_exporter": "python",
   "pygments_lexer": "ipython3",
   "version": "3.11.0"
  }
 },
 "nbformat": 4,
 "nbformat_minor": 4
}
EOF

# Create example project structure
RUN mkdir -p $HOME/projects/{quickstart,production,examples} && \
    cat > $HOME/projects/quickstart/main.py << 'EOF'
#!/usr/bin/env python3
"""
Quick Start Example for Llama Stack
"""
import asyncio
from llama_stack_client import AsyncLlamaStackClient

async def quick_start():
    # Initialize client
    client = AsyncLlamaStackClient(
        base_url="http://localhost:5000",  # Update with your server URL
        timeout=60.0
    )
    
    # Simple chat example
    messages = [
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Hello! Can you help me with something?"}
    ]
    
    try:
        response = await client.inference.chat_completion(
            messages=messages,
            model="meta-llama/Llama-3.2-3B-Instruct"  # Update with your model
        )
        
        print("Response:", response.choices[0].message.content)
        
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    asyncio.run(quick_start())
EOF

# Create development utilities
RUN cat > $HOME/setup_dev_environment.sh << 'EOF'
#!/bin/bash
set -e

echo "Setting up Llama Stack development environment..."

# Create virtual environment
python3 -m venv $HOME/venv
source $HOME/venv/bin/activate

# Install development dependencies
pip install -r $HOME/configs/development_requirements.txt 2>/dev/null || {
    echo "Creating development requirements file..."
    cat > $HOME/configs/development_requirements.txt << REQUIREMENTS
llama-stack-client>=0.1.0
llama_stack>=0.1.0
requests>=2.28.0
httpx>=0.24.0
aiohttp>=3.8.0
pandas>=1.5.0
numpy>=1.24.0
pydantic>=2.0.0
fastapi>=0.100.0
uvicorn>=0.22.0
jupyter>=1.0.0
pytest>=7.0.0
pytest-asyncio>=0.21.0
black>=23.0.0
flake8>=6.0.0
mypy>=1.0.0
pre-commit>=3.0.0
REQUIREMENTS
    pip install -r $HOME/configs/development_requirements.txt
}

# Create .env file
cat > $HOME/.env << ENV_EOF
# Llama Stack Development Environment
LLAMA_STACK_URL=http://localhost:5000
LLAMA_STACK_MODEL=meta-llama/Llama-3.2-3B-Instruct
HF_TOKEN=your_huggingface_token_here
DEBUG=true
ENV_EOF

# Create gitignore
cat > $HOME/.gitignore << GITIGNORE
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
env/
venv/
.venv/
pip-log.txt
pip-delete-this-directory.txt
.tox/
.coverage
.coverage.*
.cache
nosetests.xml
coverage.xml
*.cover
*.log
.pytest_cache/
.hypothesis/

# Jupyter
.ipynb_checkpoints
*.ipynb
.jupyter

# Environment
.env
.venv

# Models
models/
datasets/
!templates/
GITIGNORE

echo "Development environment setup complete!"
echo "Use: source $HOME/venv/bin/activate to activate the virtual environment"
echo "Use: jupyter lab to start development server"
EOF

RUN chmod +x $HOME/setup_dev_environment.sh

# Create a development server script
RUN cat > $HOME/start_dev_server.py << 'EOF'
#!/usr/bin/env python3
"""
Development server for Llama Stack applications
"""
import os
import subprocess
import sys
from pathlib import Path

def start_jupyter():
    """Start Jupyter Lab for development"""
    os.chdir(str(Path.home()))
    subprocess.run([sys.executable, "-m", "jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"])

def start_fastapi_dev():
    """Start FastAPI development server"""
    import uvicorn
    from fastapi import FastAPI
    
    app = FastAPI(title="Llama Stack Development API")
    
    @app.get("/")
    async def root():
        return {"message": "Llama Stack Development Server", "status": "running"}
    
    uvicorn.run(
        app, 
        host="0.0.0.0", 
        port=8000,
        reload=True,
        reload_dirs=["."]
    )

def main():
    import argparse
    
    parser = argparse.ArgumentParser(description="Llama Stack Development Server")
    parser.add_argument("server_type", choices=["jupyter", "fastapi"], 
                       default="jupyter", help="Type of development server to start")
    
    args = parser.parse_args()
    
    if args.server_type == "jupyter":
        start_jupyter()
    elif args.server_type == "fastapi":
        start_fastapi_dev()

if __name__ == "__main__":
    main()
EOF

# Create testing utilities
RUN cat > $HOME/run_tests.py << 'EOF'
#!/usr/bin/env python3
"""
Run tests for Llama Stack applications
"""
import subprocess
import sys
import os

def run_python_tests():
    """Run Python tests using pytest"""
    try:
        result = subprocess.run([
            sys.executable, "-m", "pytest", 
            "tests/", "-v", 
            "--asyncio-mode=auto"
        ], cwd=os.getcwd())
        return result.returncode
    except Exception as e:
        print(f"Error running Python tests: {e}")
        return 1

def run_integration_tests():
    """Run integration tests"""
    # This would run integration tests against a Llama Stack server
    print("Running integration tests...")
    # Add integration test logic here
    return 0

def main():
    import argparse
    
    parser = argparse.ArgumentParser(description="Run Llama Stack tests")
    parser.add_argument("--type", choices=["unit", "integration", "all"], 
                       default="all", help="Type of tests to run")
    
    args = parser.parse_args()
    
    if args.type in ["unit", "all"]:
        print("Running unit tests...")
        unit_result = run_python_tests()
    
    if args.type in ["integration", "all"]:
        print("Running integration tests...")
        integration_result = run_integration_tests()
    
    # Return appropriate exit code
    if args.type == "all":
        return max(unit_result, integration_result)
    elif args.type == "unit":
        return unit_result
    else:
        return integration_result

if __name__ == "__main__":
    sys.exit(main())
EOF

RUN chmod +x $HOME/run_tests.py

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set working directory
WORKDIR $HOME

# Switch to non-root user
USER llamadev

# Expose common development ports
EXPOSE 8888 8000 8080 5000 3000

# Create a startup script that shows what's available
RUN echo '#!/bin/bash\nset -e\n\necho "Llama Stack Development Container Started"\necho "Complete environment: Server, Client, Model Management tools"\necho "To start development: source $HOME/venv/bin/activate && jupyter lab"\necho "To run quick start: python3 $HOME/projects/quickstart/main.py"\necho "To setup dev environment: $HOME/setup_dev_environment.sh"\nexec "$@"' > /usr/local/bin/container-info.sh && \
    chmod +x /usr/local/bin/container-info.sh

# Default command
CMD ["/bin/bash", "-c", "/usr/local/bin/container-info.sh && exec bash"]