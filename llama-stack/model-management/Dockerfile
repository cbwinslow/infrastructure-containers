FROM python:3.11-slim

LABEL maintainer="cbwinslow" \
      description="Llama Stack Model Management - Tools for downloading, managing, and serving Llama models"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/llama-models
ENV PATH=$HOME/.local/bin:$PATH
ENV PYTHONPATH=$HOME/llama-models:$PYTHONPATH
ENV HF_HOME=/home/llama-models/huggingface
ENV TRANSFORMERS_CACHE=/home/llama-models/models/transformers-cache

# Create non-root user
RUN groupadd -r llamamodel && useradd -r -g llamamodel -d $HOME -s /bin/bash llamamodel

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
    # For Python/C++ compilation
    build-essential \
    g++ \
    gcc \
    make \
    pkg-config \
    python3-dev \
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
    # For model processing
    libffi-dev \
    libssl-dev \
    # For image/audio processing
    libjpeg-dev \
    zlib1g-dev \
    # For model quantization
    cmake \
    ninja-build \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create directories
RUN mkdir -p $HOME/.cache \
           $HOME/models \
           $HOME/models/downloaded \
           $HOME/models/quantized \
           $HOME/models/served \
           $HOME/datasets \
           $HOME/logs \
           $HOME/configs \
           $HOME/scripts

# Install Python packages for model management
RUN pip3 install --upgrade pip && \
    pip3 install \
    # Core Llama Stack tools
    llama_stack \
    llama-stack-client \
    # For model downloading
    huggingface-hub \
    git-lfs-python \
    # For model management
    transformers \
    accelerate \
    safetensors \
    # For model optimization
    optimum \
    auto-gptq \
    exllamav2 \
    # For model serving
    torch \
    torchvision \
    torchaudio \
    # For data processing
    pandas \
    numpy \
    datasets \
    # For configuration
    python-dotenv \
    pyyaml \
    toml \
    # For CLI tools
    click \
    typer \
    # For downloading
    requests \
    aiohttp \
    httpx \
    # For async processing
    asyncio \
    # For JSON processing
    orjson \
    # For logging
    structlog \
    loguru \
    # For security
    cryptography \
    # For model conversion
    onnx \
    onnxruntime \
    sentencepiece \
    protobuf \
    # For quantization
    bitsandbytes \
    autoawq \
    # For model analysis
    diskcache \
    # For model visualization
    matplotlib \
    seaborn \
    # For testing
    pytest \
    pytest-asyncio \
    # For model evaluation
    evaluate \
    rouge-score \
    # For web UI (optional)
    gradio \
    # For monitoring
    psutil \
    # For distributed processing
    ray \
    && rm -rf ~/.cache/pip

# Install additional model management tools
RUN pip3 install \
    # Model hub tools
    huggingface_hub[cli] \
    # Model analysis
    model-provenance \
    # Model security
    model-security \
    # Model optimization
    neural-compressor \
    # For ONNX models
    onnxsim \
    # For model conversion
    tf2onnx \
    # For model compression
    pytorch-model-optimization \
    && rm -rf ~/.cache/pip

# Install the Hugging Face CLI
RUN pip3 install "huggingface_hub[cli]"

# Create model management scripts
RUN cat > $HOME/scripts/download_model.py << 'EOF'
#!/usr/bin/env python3
"""
Llama Stack Model Downloader
"""
import os
import sys
import logging
from huggingface_hub import snapshot_download
from pathlib import Path

def download_model(model_id: str, local_dir: str = None, token: str = None, **kwargs):
    """
    Download a model from HuggingFace Hub
    """
    if local_dir is None:
        local_dir = f"/home/llama-models/models/downloaded/{model_id.replace('/', '_')}"
    
    os.makedirs(local_dir, exist_ok=True)
    
    print(f"Downloading model: {model_id}")
    print(f"Destination: {local_dir}")
    
    try:
        # Download the model
        snapshot_download(
            repo_id=model_id,
            local_dir=local_dir,
            token=token,
            **kwargs
        )
        print(f"Successfully downloaded {model_id} to {local_dir}")
        return local_dir
    except Exception as e:
        print(f"Error downloading {model_id}: {e}")
        return None

def main():
    import argparse
    
    parser = argparse.ArgumentParser(description="Download Llama Stack models")
    parser.add_argument("model_id", help="Model ID (e.g., meta-llama/Llama-3.2-3B-Instruct)")
    parser.add_argument("--local-dir", help="Local directory to save model")
    parser.add_argument("--token", help="HuggingFace token")
    parser.add_argument("--revision", help="Model revision/tag")
    parser.add_argument("--allow-patterns", nargs="+", help="Allow specific file patterns")
    
    args = parser.parse_args()
    
    kwargs = {}
    if args.revision:
        kwargs["revision"] = args.revision
    if args.allow_patterns:
        kwargs["allow_patterns"] = args.allow_patterns
    
    download_model(args.model_id, args.local_dir, args.token, **kwargs)

if __name__ == "__main__":
    main()
EOF

RUN chmod +x $HOME/scripts/download_model.py

# Create quantization script
RUN cat > $HOME/scripts/quantize_model.py << 'EOF'
#!/usr/bin/env python3
"""
Llama Stack Model Quantization Tool
"""
import os
import torch
from transformers import AutoModelForCausalLM, AutoTokenizer
from optimum.gptq import GPTQQuantizer

def quantize_model(model_path: str, output_path: str, quant_method: str = "gptq"):
    """
    Quantize a model using various methods
    """
    print(f"Quantizing model from: {model_path}")
    print(f"Output to: {output_path}")
    print(f"Method: {quant_method}")
    
    # Load model and tokenizer
    tokenizer = AutoTokenizer.from_pretrained(model_path)
    model = AutoModelForCausalLM.from_pretrained(model_path, torch_dtype=torch.float16)
    
    if quant_method.lower() == "gptq":
        # GPTQ quantization
        quantizer = GPTQQuantizer(bits=4, dataset="c4")
        model = quantizer.quantize_model(model, tokenizer)
    
    # Save quantized model
    model.save_pretrained(output_path)
    tokenizer.save_pretrained(output_path)
    print(f"Quantized model saved to {output_path}")

def main():
    import argparse
    
    parser = argparse.ArgumentParser(description="Quantize Llama Stack models")
    parser.add_argument("model_path", help="Path to the model to quantize")
    parser.add_argument("output_path", help="Output path for quantized model")
    parser.add_argument("--method", choices=["gptq", "awq", "bnb"], 
                       default="gptq", help="Quantization method")
    
    args = parser.parse_args()
    quantize_model(args.model_path, args.output_path, args.method)

if __name__ == "__main__":
    main()
EOF

RUN chmod +x $HOME/scripts/quantize_model.py

# Create model info script
RUN cat > $HOME/scripts/model_info.py << 'EOF'
#!/usr/bin/env python3
"""
Llama Stack Model Information Tool
"""
import os
import json
from transformers import AutoConfig, AutoTokenizer
from huggingface_hub import ModelCard, HfApi

def get_model_info(model_path: str):
    """
    Get information about a model
    """
    print(f"Getting information for model: {model_path}")
    
    try:
        # Load config
        config = AutoConfig.from_pretrained(model_path)
        print(f"Model type: {config.model_type}")
        print(f"Vocabulary size: {config.vocab_size}")
        print(f"Hidden size: {config.hidden_size}")
        print(f"Number of layers: {config.num_hidden_layers}")
        print(f"Number of attention heads: {config.num_attention_heads}")
        
        # Load tokenizer info
        tokenizer = AutoTokenizer.from_pretrained(model_path)
        print(f"Tokenizer: {type(tokenizer).__name__}")
        print(f"Max length: {tokenizer.model_max_length}")
        
    except Exception as e:
        print(f"Error getting model info: {e}")

def main():
    import argparse
    
    parser = argparse.ArgumentParser(description="Get information about Llama Stack models")
    parser.add_argument("model_path", help="Path to the model")
    
    args = parser.parse_args()
    get_model_info(args.model_path)

if __name__ == "__main__":
    main()
EOF

RUN chmod +x $HOME/scripts/model_info.py

# Create a model registry script
RUN cat > $HOME/scripts/model_registry.py << 'EOF'
#!/usr/bin/env python3
"""
Llama Stack Model Registry
"""
import os
import json
from pathlib import Path
from datetime import datetime

class ModelRegistry:
    def __init__(self, registry_path: str = "/home/llama-models/models/registry.json"):
        self.registry_path = Path(registry_path)
        self.models = self.load_registry()
    
    def load_registry(self):
        if self.registry_path.exists():
            with open(self.registry_path, 'r') as f:
                return json.load(f)
        return {}
    
    def save_registry(self):
        with open(self.registry_path, 'w') as f:
            json.dump(self.models, f, indent=2)
    
    def register_model(self, model_id: str, local_path: str, metadata: dict = None):
        """Register a model in the registry"""
        if metadata is None:
            metadata = {}
        
        self.models[model_id] = {
            "path": local_path,
            "registered_at": datetime.now().isoformat(),
            "metadata": metadata
        }
        self.save_registry()
        print(f"Registered model {model_id} at {local_path}")
    
    def get_model_path(self, model_id: str):
        """Get the path for a registered model"""
        if model_id in self.models:
            return self.models[model_id]["path"]
        return None
    
    def list_models(self):
        """List all registered models"""
        for model_id, info in self.models.items():
            print(f"{model_id}: {info['path']}")

def main():
    import argparse
    
    parser = argparse.ArgumentParser(description="Llama Stack Model Registry")
    parser.add_argument("command", choices=["register", "get", "list"], help="Command to run")
    parser.add_argument("--model-id", help="Model ID")
    parser.add_argument("--path", help="Local path")
    
    args = parser.parse_args()
    
    registry = ModelRegistry()
    
    if args.command == "register":
        registry.register_model(args.model_id, args.path)
    elif args.command == "get":
        path = registry.get_model_path(args.model_id)
        if path:
            print(path)
        else:
            print(f"Model {args.model_id} not found", file=sys.stderr)
            sys.exit(1)
    elif args.command == "list":
        registry.list_models()

if __name__ == "__main__":
    main()
EOF

RUN chmod +x $HOME/scripts/model_registry.py

# Create utility scripts
RUN cat > $HOME/setup_model_dirs.sh << 'EOF'
#!/bin/bash
set -e

echo "Setting up Llama Stack model directories..."

# Create model directory structure
mkdir -p $HOME/models/{downloaded,quantized,served,cache}
mkdir -p $HOME/datasets
mkdir -p $HOME/logs
mkdir -p $HOME/configs

# Set up HuggingFace cache
export HF_HOME=$HOME/huggingface
mkdir -p $HF_HOME

# Create .env file for common settings
cat > $HOME/.env << ENV_EOF
# Llama Stack Model Management Environment
HF_HOME=$HOME/huggingface
HF_TOKEN=your_token_here
HF_HUB_CACHE=$HOME/models/cache
HF_HUB_OFFLINE=False
TRANSFORMERS_CACHE=$HOME/models/cache/transformers
ENV_EOF

echo "Model directories setup complete!"
echo "Models will be stored in: $HOME/models/"
echo "Datasets will be stored in: $HOME/datasets/"
EOF

RUN chmod +x $HOME/setup_model_dirs.sh

# Create a comprehensive model management script
RUN cat > $HOME/llama_model_manager.sh << 'EOF'
#!/bin/bash
set -e

ACTION=${1:-"help"}
MODEL_ID=${2:-""}
LOCAL_PATH=${3:-""}

case $ACTION in
    "download")
        if [ -z "$MODEL_ID" ]; then
            echo "Usage: $0 download <model_id> [local_path]"
            exit 1
        fi
        python3 $HOME/scripts/download_model.py "$MODEL_ID" --local-dir "$LOCAL_PATH"
        ;;
    "quantize")
        if [ -z "$MODEL_ID" ] || [ -z "$LOCAL_PATH" ]; then
            echo "Usage: $0 quantize <model_path> <output_path>"
            exit 1
        fi
        python3 $HOME/scripts/quantize_model.py "$MODEL_ID" "$LOCAL_PATH"
        ;;
    "info")
        if [ -z "$MODEL_ID" ]; then
            echo "Usage: $0 info <model_path>"
            exit 1
        fi
        python3 $HOME/scripts/model_info.py "$MODEL_ID"
        ;;
    "register")
        if [ -z "$MODEL_ID" ] || [ -z "$LOCAL_PATH" ]; then
            echo "Usage: $0 register <model_id> <local_path>"
            exit 1
        fi
        python3 $HOME/scripts/model_registry.py register --model-id "$MODEL_ID" --path "$LOCAL_PATH"
        ;;
    "list")
        python3 $HOME/scripts/model_registry.py list
        ;;
    "setup")
        $HOME/setup_model_dirs.sh
        ;;
    "help")
        echo "Llama Stack Model Manager"
        echo "Usage: $0 <action> [parameters]"
        echo ""
        echo "Actions:"
        echo "  download <model_id> [local_path]  - Download model from HuggingFace"
        echo "  quantize <model_path> <output>    - Quantize a model"
        echo "  info <model_path>                 - Get model information"
        echo "  register <model_id> <local_path>  - Register model in registry"
        echo "  list                              - List registered models"
        echo "  setup                             - Setup model directories"
        echo "  help                              - Show this help"
        ;;
    *)
        echo "Unknown action: $ACTION"
        echo "Use: $0 help for usage information"
        exit 1
        ;;
esac
EOF

RUN chmod +x $HOME/llama_model_manager.sh

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set working directory
WORKDIR $HOME

# Switch to non-root user
USER llamamodel

# Expose ports for model serving (when used with other containers)
EXPOSE 8000 8080 5000

# Create a startup script that shows what's available
RUN echo '#!/bin/bash\nset -e\n\necho "Llama Stack Model Management Container Started"\necho "Available tools: Model download, quantization, information, registry"\necho "To download model: $HOME/llama_model_manager.sh download meta-llama/Llama-3.2-3B-Instruct"\necho "To quantize model: $HOME/llama_model_manager.sh quantize /path/to/model /path/to/output"\necho "To get model info: $HOME/llama_model_manager.sh info /path/to/model"\necho "To setup directories: $HOME/setup_model_dirs.sh"\nexec "$@"' > /usr/local/bin/container-info.sh && \
    chmod +x /usr/local/bin/container-info.sh

# Default command
CMD ["/bin/bash", "-c", "/usr/local/bin/container-info.sh && exec bash"]