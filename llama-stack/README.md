# Llama Stack Containers

## Overview

The Llama Stack containers provide a complete ecosystem for working with Meta's Llama Stack, offering unified APIs for Inference, RAG, Agents, Tools, Safety, Evals, and Telemetry. The containers are designed to work together to provide a comprehensive development and deployment environment.

## Container Architecture

### 1. **Llama Stack Server Container**
- **Purpose**: Runs the Llama Stack server with unified APIs
- **Components**: All API endpoints (Inference, RAG, Agents, Tools, Safety, Evals, Telemetry)
- **Templates**: Meta reference, GPU-optimized, Ollama backend
- **Ports**: API endpoint (typically 5000+)

### 2. **Llama Stack Client Container**
- **Purpose**: Development environment with multi-language SDKs
- **Components**: Python, TypeScript, Swift, Kotlin client libraries
- **Features**: Examples, templates, development tools
- **Usage**: Building applications against Llama Stack server

### 3. **Llama Stack Model Management Container**
- **Purpose**: Model downloading, management, and optimization
- **Components**: Model download tools, quantization, registry
- **Features**: Model lifecycle management, versioning, optimization
- **Storage**: Model directories and caching

### 4. **Llama Stack Development Container**
- **Purpose**: Complete development environment
- **Components**: Server + Client + Model Management + Development tools
- **Features**: Jupyter, testing, development utilities
- **Usage**: Full-stack development and experimentation

## Quick Start

### Using Individual Containers

```bash
# 1. Start model management (to download models)
docker run -it llama-stack-model-management bash
# Inside container: llama_model_manager.sh download meta-llama/Llama-3.2-3B-Instruct

# 2. Start the server (after model is downloaded)
docker run -it -p 5000:5000 llama-stack-server bash
# Inside container: start-server.sh

# 3. Use the client to connect to the server
docker run -it llama-stack-client bash
# Inside container: python3 examples/python_client.py
```

### Using with Docker Compose

```yaml
version: '3.8'

services:
  llama-models:
    build: ./llama-stack/model-management
    volumes:
      - llama-models:/home/llama-models/models
    container_name: llama-models

  llama-server:
    build: ./llama-stack/server
    ports:
      - "5000:5000"
    volumes:
      - llama-models:/home/llama/models:ro
    environment:
      - INFERENCE_MODEL=meta-llama/Llama-3.2-3B-Instruct
      - LLAMA_STACK_TEMPLATE=meta-reference
    depends_on:
      - llama-models
    container_name: llama-server

  llama-client:
    build: ./llama-stack/client
    volumes:
      - ./projects:/home/llama-client/projects
    environment:
      - LLAMA_STACK_URL=http://llama-server:5000
    depends_on:
      - llama-server
    container_name: llama-client

volumes:
  llama-models:
```

## Detailed Container Documentation

### Llama Stack Server

#### Features
- Unified API layer for all Llama Stack components
- Multiple distribution templates (meta-reference, GPU-optimized, etc.)
- Model serving and inference
- RAG (Retrieval Augmented Generation)
- Agent system with tool integration
- Safety and evaluation APIs
- Telemetry and monitoring

#### Usage
```bash
# Start with default configuration
docker run -it -p 5000:5000 llama-stack-server

# Start with specific template
docker run -it -p 5000:5000 -e LLAMA_STACK_TEMPLATE=meta-reference-gpu llama-stack-server

# Start with specific model
docker run -it -p 5000:5000 -e INFERENCE_MODEL=meta-llama/Llama-3.1-8B-Instruct llama-stack-server

# Download and start model
docker run -it -e MODEL_ID=meta-llama/Llama-3.2-3B-Instruct download-model.sh
```

### Llama Stack Client

#### Features
- Python SDK for Llama Stack APIs
- TypeScript/JavaScript SDK support
- Basic Swift and Kotlin templates
- Example applications
- Development templates
- Testing utilities

#### Usage
```bash
# Run Python client
docker run -it llama-stack-client python3 examples/python_client.py

# Run TypeScript client
docker run -it llama-stack-client ts-node examples/typescript_client.ts

# Setup development environment
docker run -it llama-stack-client setup_dev_env.sh

# Use client with external server
docker run -it -e LLAMA_STACK_URL=http://your-server:5000 llama-stack-client
```

### Llama Stack Model Management

#### Features
- Model downloading from HuggingFace and Meta
- Model quantization and optimization
- Model information and analysis
- Model registry and versioning
- Local model storage and caching
- Model format conversion

#### Usage
```bash
# Download a model
docker run -it llama-stack-model-management llama_model_manager.sh download meta-llama/Llama-3.2-3B-Instruct

# Quantize a model
docker run -it llama-stack-model-management llama_model_manager.sh quantize /path/to/model /path/to/output

# Get model information
docker run -it llama-stack-model-management llama_model_manager.sh info /path/to/model

# Register model in registry
docker run -it llama-stack-model-management llama_model_manager.sh register model-id /path/to/model

# List registered models
docker run -it llama-stack-model-management llama_model_manager.sh list
```

### Llama Stack Development

#### Features
- Complete development environment
- Jupyter notebook support
- Testing frameworks
- Code quality tools
- Project templates
- Development utilities

#### Usage
```bash
# Start development environment
docker run -it -p 8888:8888 llama-stack-development bash
# Then: source venv/bin/activate && jupyter lab

# Run quick start example
docker run -it llama-stack-development python3 projects/quickstart/main.py

# Run tests
docker run -it llama-stack-development run_tests.py

# Setup development environment
docker run -it llama-stack-development setup_dev_environment.sh
```

## API Endpoints

### Llama Stack Server APIs
- **Inference**: `/inference/chat_completion`, `/inference/embeddings`
- **RAG**: `/rag/query`
- **Agents**: `/agents/create`, `/agents/process`
- **Tools**: `/tools/register`, `/tools/call`
- **Safety**: `/safety/run_shield`
- **Evals**: `/evals/run_evaluation`
- **Telemetry**: `/telemetry/log_event`

### Example API Usage
```python
from llama_stack_client import AsyncLlamaStackClient

client = AsyncLlamaStackClient(base_url="http://localhost:5000")

# Chat completion
response = await client.inference.chat_completion(
    messages=[{"role": "user", "content": "Hello!"}],
    model="meta-llama/Llama-3.2-3B-Instruct"
)
```

## Environment Variables

### Server Configuration
- `LLAMA_STACK_TEMPLATE`: Template to use (default: meta-reference)
- `INFERENCE_MODEL`: Model to serve (default: meta-llama/Llama-3.2-3B-Instruct)
- `LLAMA_STACK_HOST`: Host to bind (default: 0.0.0.0)
- `LLAMA_STACK_PORT`: Port to run on (default: 5000)

### Model Management Configuration
- `HF_TOKEN`: HuggingFace access token
- `HF_HOME`: HuggingFace cache directory
- `TRANSFORMERS_CACHE`: Transformers cache directory

### Client Configuration
- `LLAMA_STACK_URL`: Server URL to connect to
- `DEFAULT_MODEL`: Default model to use

## Volumes and Persistence

### Recommended Volumes
```bash
# Model storage
-v llama-models:/home/llama-models/models

# Project development
-v ./projects:/home/llama-client/projects

# Configuration
-v ./configs:/home/llama/.config

# Datasets
-v ./datasets:/home/llama/datasets
```

## Security Considerations

1. **API Keys**: Store HuggingFace tokens and other credentials securely
2. **Network**: Restrict access to server containers in production
3. **Models**: Verify model sources and integrity
4. **Code**: Review and validate all code before deployment
5. **Updates**: Keep containers updated with security patches

## Performance Optimization

### GPU Support
```bash
# For GPU-enabled containers
docker run --gpus all -it llama-stack-server
```

### Memory Management
- Use quantized models for lower memory usage
- Configure appropriate container memory limits
- Use model caching for faster loading

### Caching
- Configure HuggingFace cache directories
- Use model registry for faster lookups
- Implement response caching in applications

## Troubleshooting

### Common Issues
1. **Model Download Failures**: 
   - Check internet connectivity
   - Verify HuggingFace token
   - Ensure sufficient disk space

2. **Server Startup Failures**:
   - Check model availability
   - Verify configuration
   - Check port availability

3. **Client Connection Issues**:
   - Verify server URL
   - Check network connectivity
   - Confirm server is running

### Debug Commands
```bash
# Check server status
curl http://localhost:5000/health

# Test model availability
docker exec llama-server python3 -c "
from transformers import AutoModel
model = AutoModel.from_pretrained('/path/to/model')
print('Model loaded successfully')
"

# Check client connectivity
docker exec llama-client python3 -c "
import requests
response = requests.get('http://llama-server:5000/health')
print('Server status:', response.status_code)
"
```

The Llama Stack containers provide a complete, production-ready environment for building applications with Meta's Llama models using the unified Llama Stack APIs.