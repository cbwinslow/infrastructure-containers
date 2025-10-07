# Llama Stack Server Container

## Overview

The Llama Stack Server container runs the Llama Stack server with unified APIs for Inference, RAG, Agents, Tools, Safety, Evals, and Telemetry. It provides a centralized service for all Llama model interactions.

## Features

- **Unified API Layer**: Single interface for all Llama Stack components
- **Multiple Distributions**: Meta reference, GPU-optimized, various backend providers
- **Model Serving**: Supports various Llama models with efficient inference
- **RAG Support**: Built-in Retrieval Augmented Generation capabilities
- **Agent System**: Agent framework with tool integration
- **Safety Features**: Content filtering and safety checks
- **Evaluation APIs**: Built-in evaluation and benchmarking
- **Telemetry**: Monitoring and logging capabilities

## Quick Start

### Basic Usage
```bash
# Build the container
docker build -t llama-stack-server .

# Run with default settings
docker run -it -p 5000:5000 llama-stack-server

# Run and start the server
docker run -it -p 5000:5000 llama-stack-server start-server.sh
```

### With Specific Configuration
```bash
# Run with GPU template
docker run -it -p 5000:5000 \
  -e LLAMA_STACK_TEMPLATE=meta-reference-gpu \
  -e INFERENCE_MODEL=meta-llama/Llama-3.1-8B-Instruct \
  llama-stack-server

# Run with custom port
docker run -it -p 8080:8080 \
  -e LLAMA_STACK_PORT=8080 \
  llama-stack-server
```

## Environment Variables

- `LLAMA_STACK_TEMPLATE`: Template to use (default: meta-reference)
  - Options: `meta-reference`, `meta-reference-gpu`, `ollama`, `vllm`
- `INFERENCE_MODEL`: Model to serve (default: meta-llama/Llama-3.2-3B-Instruct)
- `LLAMA_STACK_HOST`: Host to bind (default: 0.0.0.0)
- `LLAMA_STACK_PORT`: Port to run on (default: 5000)
- `META_URL`: Meta model repository URL (for downloading models)

## Scripts

### `start-server.sh`
Starts the Llama Stack server with the configured template and model.

**Usage:**
```bash
# Use environment variables
start-server.sh

# Or set variables inline
LLAMA_STACK_TEMPLATE=ollama INFERENCE_MODEL=llama2 start-server.sh
```

### `download-model.sh`
Downloads models from HuggingFace or Meta repository.

**Usage:**
```bash
# Set environment variables and run
MODEL_ID=meta-llama/Llama-3.2-3B-Instruct META_URL=<your_url> download-model.sh
```

## API Endpoints

Once the server is running, you can access:

- **Health Check**: `GET /health`
- **Inference**: `POST /inference/chat_completion`
- **RAG**: `POST /rag/query`
- **Agents**: `POST /agents/create`
- **Tools**: `POST /tools/register`
- **Safety**: `POST /safety/run_shield`

## Configuration

The server uses a default configuration file at `~/.llama-stack/config.yaml`. You can mount a custom configuration:

```bash
docker run -it -p 5000:5000 \
  -v ./my-config.yaml:/home/llama/.llama-stack/config.yaml \
  llama-stack-server
```

## Integration with Other Containers

### With Model Management
```bash
docker run -it --name llama-models llama-stack-model-management
docker run -it --volumes-from llama-models llama-stack-server
```

### With Client Container
```bash
docker run -it -p 5000:5000 --name llama-server llama-stack-server
docker run -it --link llama-server:llama-stack-server llama-stack-client
```

## Supported Templates

- **meta-reference**: Default reference implementation
- **meta-reference-gpu**: GPU-optimized reference implementation  
- **ollama**: Uses Ollama as backend
- **vllm**: Uses vLLM as backend
- **tgi**: Uses TGI (Text Generation Inference) as backend

## Model Requirements

Different templates may require different model formats and sizes:
- Reference templates: Standard HuggingFace format
- GPU templates: Optimized for CUDA
- Ollama template: Models compatible with Ollama

## Troubleshooting

### Server Won't Start
- Check if required models are available
- Verify template compatibility
- Check port availability
- Review logs with `docker logs <container>`

### Model Download Issues
- Ensure `META_URL` is provided for Meta models
- Check internet connectivity
- Verify sufficient disk space
- Confirm model ID validity

### Performance Issues
- Use GPU template if GPU is available
- Consider quantized models for faster inference
- Adjust batch sizes and concurrency settings
- Monitor system resource usage

## Testing

```bash
# Test server is running
curl http://localhost:5000/health

# Test configuration
docker run -it llama-stack-server test_llama_stack.py
```

The Llama Stack Server provides a robust, unified API layer for all Llama model interactions in your infrastructure.