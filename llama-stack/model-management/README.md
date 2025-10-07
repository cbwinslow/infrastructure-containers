# Llama Stack Model Management Container

## Overview

The Llama Stack Model Management container provides tools for downloading, managing, quantizing, and optimizing Llama models. It includes utilities for model lifecycle management, from initial download to serving optimization.

## Features

- **Model Downloading**: Download from HuggingFace Hub and Meta repository
- **Model Quantization**: Various quantization methods (GPTQ, AWQ, BnB)
- **Model Analysis**: Model information, statistics, and validation
- **Model Registry**: Track and manage multiple model versions
- **Model Optimization**: Performance optimization tools
- **Model Serving Preparation**: Format conversion and optimization

## Quick Start

### Basic Usage
```bash
# Build the container
docker build -t llama-stack-model-management .

# Run interactively
docker run -it llama-stack-model-management bash

# Setup model directories
docker run -it llama-stack-model-management setup_model_dirs.sh

# Download a model
docker run -it -e MODEL_ID=meta-llama/Llama-3.2-3B-Instruct llama-stack-model-management llama_model_manager.sh download
```

### Using the Model Manager
```bash
# Download model
docker run -it llama-stack-model-management llama_model_manager.sh download meta-llama/Llama-3.2-3B-Instruct

# Get model information
docker run -it llama-stack-model-management llama_model_manager.sh info /path/to/model

# Quantize model
docker run -it llama-stack-model-management llama_model_manager.sh quantize /path/to/model /path/to/quantized

# Register model in registry
docker run -it llama-stack-model-management llama_model_manager.sh register llama3 /path/to/model

# List registered models
docker run -it llama-stack-model-management llama_model_manager.sh list
```

## Model Management Commands

### `llama_model_manager.sh` - Main Management Script

**Usage:**
```bash
llama_model_manager.sh <action> [parameters]

# Actions:
# download <model_id> [local_path]  - Download model
# quantize <model_path> <output>    - Quantize model
# info <model_path>                 - Get model information
# register <model_id> <local_path>  - Register model in registry
# list                              - List registered models
# setup                             - Setup model directories
```

### Examples:
```bash
# Download model to specific location
llama_model_manager.sh download meta-llama/Llama-3.2-3B-Instruct /home/llama-models/models/my-llama3

# Quantize model using GPTQ
llama_model_manager.sh quantize /models/original /models/quantized-gptq

# Get model configuration details
llama_model_manager.sh info /models/my-model
```

## Directory Structure

```
/home/llama-models/
├── models/
│   ├── downloaded/     # Raw downloaded models
│   ├── quantized/      # Quantized models
│   ├── served/         # Models prepared for serving
│   └── cache/          # HuggingFace and transformers cache
├── datasets/          # Training/evaluation datasets
├── configs/           # Configuration files
├── logs/              # Operation logs
└── scripts/           # Management scripts
```

## Environment Variables

- `HF_HOME`: HuggingFace cache directory (default: /home/llama-models/huggingface)
- `HF_TOKEN`: HuggingFace access token for private models
- `TRANSFORMERS_CACHE`: Transformers library cache
- `HF_HUB_CACHE`: HuggingFace Hub cache directory
- `HF_HUB_OFFLINE`: Enable offline mode for HuggingFace

## Scripts and Utilities

### Python Scripts in `/scripts/`
- **`download_model.py`**: Download models from HuggingFace Hub
- **`quantize_model.py`**: Quantize models using various methods
- **`model_info.py`**: Get detailed information about models
- **`model_registry.py`**: Model registry and management

### Utility Scripts
- **`setup_model_dirs.sh`**: Setup directory structure and configurations
- **`llama_model_manager.sh`**: Main command-line interface

## Model Downloading

### From HuggingFace Hub
```bash
# Basic download
python3 scripts/download_model.py meta-llama/Llama-3.2-3B-Instruct

# With specific revision
python3 scripts/download_model.py meta-llama/Llama-3.2-3B-Instruct --revision main

# With specific patterns
python3 scripts/download_model.py model-id --allow-patterns "*.bin" "*.json"
```

### Authentication
For private models or higher rate limits:
```bash
docker run -it -e HF_TOKEN=<your_token> llama-stack-model-management
```

## Model Quantization

### Available Methods
- **GPTQ**: GPU-optimized quantization
- **AWQ**: Activation-aware Weight Quantization
- **BnB**: BitsAndBytes quantization

### Quantization Process
```bash
# Quantize with GPTQ
python3 scripts/quantize_model.py --method gptq /path/to/model /output/path

# Quantize with AWQ
python3 scripts/quantize_model.py --method awq /path/to/model /output/path
```

## Model Registry

### Purpose
The model registry tracks models and their metadata, making it easy to:
- Find models by ID
- Track model versions
- Store metadata and provenance
- Manage model lifecycle

### Using Registry
```bash
# Register a model
python3 scripts/model_registry.py register --model-id llama3 --path /models/llama3

# Get model path
python3 scripts/model_registry.py get --model-id llama3

# List all models
python3 scripts/model_registry.py list
```

## Model Information

### Getting Model Details
```bash
# Get model configuration
python3 scripts/model_info.py /path/to/model

# This provides:
# - Model type and architecture
# - Vocabulary size
# - Hidden dimensions
# - Number of layers and attention heads
# - Tokenizer information
```

## Integration with Other Containers

### With Server Container
```bash
# Create named volume for models
docker volume create llama-models

# Run model management
docker run -it -v llama-models:/home/llama-models/models llama-stack-model-management

# Run server with the same volume
docker run -it -v llama-models:/home/llama/models:ro llama-stack-server
```

### Docker Compose Example
```yaml
version: '3.8'

services:
  model-management:
    build: ./llama-stack/model-management
    volumes:
      - llama-models:/home/llama-models/models
      - ./datasets:/home/llama-models/datasets
    environment:
      - HF_TOKEN=${HF_TOKEN}
  
  server:
    build: ./llama-stack/server
    volumes:
      - llama-models:/home/llama/models:ro
    environment:
      - INFERENCE_MODEL=meta-llama/Llama-3.2-3B-Instruct
    depends_on:
      - model-management

volumes:
  llama-models:
```

## Performance Optimization

### Quantization Benefits
- **Reduced Memory Usage**: 4-bit quantization uses ~75% less memory
- **Faster Inference**: Optimized for specific hardware
- **Cost Reduction**: Lower hardware requirements

### Quantization Methods Comparison
| Method | Memory Reduction | Speed | Quality |
|--------|------------------|-------|---------|
| GPTQ   | 75%              | Fast  | High    |
| AWQ    | 75%              | Fast  | High    |
| BnB    | 75%              | Medium| Medium  |

## Security and Safety

### Model Provenance
- Verify model sources and integrity
- Use official model repositories
- Check model signatures when available

### Access Control
- Store HuggingFace tokens securely
- Use environment variables for credentials
- Limit access to model volumes

## Troubleshooting

### Download Issues
- **Network**: Check internet connectivity
- **Rate Limits**: Use HuggingFace token for higher limits
- **Disk Space**: Ensure sufficient storage
- **Permissions**: Check directory permissions

### Quantization Issues
- **Memory**: Ensure sufficient RAM for quantization process
- **Formats**: Verify model compatibility
- **Methods**: Try different quantization methods

### Common Commands
```bash
# Check available disk space
df -h /home/llama-models/models

# Check model directory
ls -la /home/llama-models/models/downloaded/

# View logs
tail -f /home/llama-models/logs/model_management.log

# Test model loading
python3 -c "
from transformers import AutoModel
model = AutoModel.from_pretrained('/path/to/model')
print('Model loaded successfully')
"
```

## Best Practices

### Model Management
1. **Plan Storage**: Models can be very large (7B, 13B, 70B parameters)
2. **Use Quantization**: Reduce memory usage for production
3. **Version Models**: Keep track of model versions and configurations
4. **Monitor Usage**: Track model usage and performance

### Production Considerations
1. **Persistent Volumes**: Use Docker volumes for model persistence
2. **Backup**: Regularly backup important models
3. **Caching**: Configure proper caching for faster access
4. **Security**: Secure access tokens and model access

## Migration Guide

### From Other Model Management Systems
- Export model metadata and configurations
- Use the registry system to import models
- Update application code to use new model paths

The Llama Stack Model Management container provides a comprehensive solution for managing the entire lifecycle of Llama models from download to production serving.