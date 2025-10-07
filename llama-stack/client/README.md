# Llama Stack Client Container

## Overview

The Llama Stack Client container provides a complete development environment with multi-language SDKs for building applications that interact with Llama Stack servers. It includes Python, TypeScript, Swift, and Kotlin client libraries with examples and templates.

## Features

- **Multi-Language SDKs**: Python, TypeScript, Swift, Kotlin client libraries
- **Development Tools**: Jupyter, testing frameworks, code quality tools
- **Example Applications**: Ready-to-use templates and examples
- **CLI Tools**: Llama Stack command-line utilities
- **Integrated Development**: Full development environment
- **Testing Support**: Unit and integration testing capabilities

## Quick Start

### Basic Usage
```bash
# Build the container
docker build -t llama-stack-client .

# Run interactively
docker run -it llama-stack-client bash

# Run Python example
docker run -it llama-stack-client python3 examples/python_client.py

# Run TypeScript example
docker run -it llama-stack-client ts-node examples/typescript_client.ts
```

### With External Server
```bash
# Connect to external server
docker run -it -e LLAMA_STACK_URL=http://your-server:5000 llama-stack-client

# Run application with custom server
docker run -it -e LLAMA_STACK_URL=http://172.17.0.1:5000 llama-stack-client python3 examples/python_client.py
```

## Development Environment

### Virtual Environment Setup
```bash
# Setup development environment
docker run -it llama-stack-client setup_dev_env.sh

# Activate virtual environment
source venv/bin/activate
```

### Available Tools
- **Python**: 3.11 with llama-stack-client
- **Node.js**: Latest LTS with TypeScript support
- **Git**: Version control
- **Code Quality**: Black, Flake8, Pylint, MyPy
- **Testing**: Pytest, Jest, Mocha

## SDK Support

### Python SDK
- **Package**: `llama-stack-client`
- **Usage**: `from llama_stack_client import AsyncLlamaStackClient`
- **Features**: Full API coverage for all Llama Stack services

### TypeScript SDK
- **Package**: Available via npm installation
- **Usage**: Import and use with Node.js
- **Features**: Type-safe API interactions

### Mobile SDKs (Templates)
- **Swift**: iOS development templates
- **Kotlin**: Android development templates
- **Note**: Production-ready SDKs may require additional setup

## Examples

### Python Example
```python
from llama_stack_client import AsyncLlamaStackClient

client = AsyncLlamaStackClient(
    base_url="http://llama-stack-server:5000",
    timeout=60.0
)

response = await client.inference.chat_completion(
    messages=[{"role": "user", "content": "Hello!"}],
    model="meta-llama/Llama-3.2-3B-Instruct"
)
```

### TypeScript Example
```typescript
import { LlamaStackClient } from 'llama-stack-client';

const client = new LlamaStackClient({
    baseUrl: 'http://llama-stack-server:5000',
});

const response = await client.inference.chatCompletion({
    messages: [{ role: 'user', content: 'Hello!' }],
    model: 'meta-llama/Llama-3.2-3B-Instruct'
});
```

## Available Scripts

### `setup_dev_env.sh`
Sets up the Python virtual environment and development dependencies.

**Usage:**
```bash
setup_dev_env.sh
```

### Project Templates
- **Python App**: `$HOME/templates/python_app.py` - Complete application template
- **Jupyter Notebook**: `$HOME/templates/llama_stack_notebook.ipynb` - Interactive notebook template

### Example Applications
- **Python Client**: `$HOME/examples/python_client.py` - Basic client example
- **TypeScript Client**: `$HOME/examples/typescript_client.ts` - TypeScript client example
- **Kotlin Client**: `$HOME/examples/kotlin/` - Basic Kotlin structure
- **Swift Client**: `$HOME/examples/swift/` - Basic Swift structure

## Environment Variables

- `LLAMA_STACK_URL`: Server URL to connect to (default: http://llama-stack-server:5000)
- `LLAMA_STACK_MODEL`: Default model to use (default: meta-llama/Llama-3.2-3B-Instruct)
- `LLAMA_STACK_TIMEOUT`: Request timeout in seconds (default: 60)

## Configuration

### Client Configuration File
The container includes a configuration file at `~/.config/llama-client/config.json` with default settings.

### Development Configuration
Use the template directory to create your own configurations and project structures.

## Integration with Other Containers

### With Llama Stack Server
```bash
# Run server
docker run -d -p 5000:5000 --name llama-server llama-stack-server

# Run client connected to server
docker run -it --link llama-server:llama-stack-server llama-stack-client
```

### Project Development
```bash
# Mount project directory
docker run -it -v ./my-project:/home/llama-client/projects llama-stack-client

# Work on project
docker run -it -v ./my-project:/home/llama-client/projects llama-stack-client bash
```

## Testing

### SDK Testing
```bash
# Test client installation
docker run -it llama-stack-client test_clients.py

# Test Python SDK
docker run -it llama-stack-client python3 -c "
from llama_stack_client import AsyncLlamaStackClient
print('Python SDK is available')
"
```

## Development Workflows

### 1. Setup Development Environment
```bash
docker run -it llama-stack-client setup_dev_env.sh
source venv/bin/activate
```

### 2. Create New Application
```bash
cp templates/python_app.py my_app.py
# Edit my_app.py with your code
```

### 3. Test Application
```bash
python3 my_app.py
```

### 4. Run with Server
```bash
# Ensure server is running
# Run client application
```

## Best Practices

### Security
- Store API keys and credentials securely
- Use environment variables for configuration
- Validate server certificates in production
- Implement proper error handling

### Performance
- Use connection pooling for multiple requests
- Implement proper timeout handling
- Cache responses when appropriate
- Monitor API usage and costs

### Development
- Use virtual environments for isolation
- Follow Python best practices
- Write comprehensive tests
- Document API interactions
- Use type hints for better code quality

## Troubleshooting

### SDK Installation Issues
- Verify package installation: `pip list | grep llama-stack`
- Check Python version compatibility
- Ensure network connectivity for downloads

### Connection Issues
- Verify server URL and port
- Check network connectivity
- Confirm server is running and accessible
- Test with simple health check

### Environment Setup Issues
- Run `setup_dev_env.sh` to recreate environment
- Check permissions on mounted volumes
- Verify Docker network configuration

## Next Steps

1. **Setup Development**: Run `setup_dev_env.sh`
2. **Explore Examples**: Check `examples/` directory
3. **Create Application**: Use templates as starting point
4. **Connect Server**: Link with Llama Stack Server container
5. **Build**: Start building your Llama Stack applications

The Llama Stack Client container provides everything needed to develop applications that leverage the power of Llama Stack APIs.