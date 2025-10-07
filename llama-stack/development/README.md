# Llama Stack Development Container

## Overview

The Llama Stack Development container provides a complete integrated development environment that combines the Llama Stack server, client, and model management tools with full development capabilities. It's designed for rapid prototyping, development, and testing of Llama Stack applications.

## Features

- **Complete Ecosystem**: Server, client, and model management in one container
- **Development Tools**: Jupyter, testing frameworks, code quality tools
- **Full SDK Support**: Python, TypeScript, and client libraries
- **Model Management**: Download, quantize, and manage models
- **Testing Framework**: Unit and integration testing setup
- **Project Templates**: Ready-to-use project structures
- **Development Workflows**: Full development lifecycle support

## Quick Start

### Basic Usage
```bash
# Build the container
docker build -t llama-stack-development .

# Run interactively
docker run -it llama-stack-development bash

# Setup development environment
docker run -it llama-stack-development setup_dev_environment.sh

# Run quick start example
docker run -it llama-stack-development python3 projects/quickstart/main.py
```

### Start Development Environment
```bash
# Interactive development
docker run -it -p 8888:8888 llama-stack-development bash
# Then: source venv/bin/activate && jupyter lab

# Or run development server directly
docker run -it -p 8888:8888 llama-stack-development python3 start_dev_server.py jupyter
```

## Development Environment Setup

### Initial Setup
```bash
# Run setup script to create virtual environment and configurations
docker run -it llama-stack-development setup_dev_environment.sh
```

This creates:
- Python virtual environment at `/home/llama-dev/venv/`
- Development requirements file
- Environment variables file (`.env`)
- Git ignore file
- Project templates and structures

### Activate Development Environment
```bash
# Inside the container
source venv/bin/activate

# Now you can install additional packages
pip install additional-package

# Run development tools
jupyter lab
```

## Directory Structure

```
/home/llama-dev/
├── projects/              # Development projects
│   ├── quickstart/        # Quick start example
│   ├── production/        # Production templates
│   └── examples/          # Example projects
├── models/                # Model storage (downloaded/quantized/served/cache)
├── datasets/              # Datasets for training/evaluation
├── templates/             # Project templates
│   ├── basic_app.py       # Basic application template
│   └── llama_stack_notebook.ipynb  # Jupyter template
├── configs/               # Configuration files
├── scripts/               # Utility scripts
├── tests/                 # Test files
├── logs/                  # Development logs
└── venv/                  # Python virtual environment
```

## Development Workflows

### 1. Quick Start (Hello World)
```bash
# Run the quick start example
docker run -it llama-stack-development python3 projects/quickstart/main.py
```

### 2. Jupyter Development
```bash
# Start Jupyter Lab
docker run -it -p 8888:8888 llama-stack-development
# Inside container: source venv/bin/activate && jupyter lab
# Or directly: python3 start_dev_server.py jupyter
```

### 3. Full Project Development
```bash
# Mount your project directory
docker run -it -p 8888:8888 -v ./my-project:/home/llama-dev/projects/my-project llama-stack-development

# Setup and develop
source venv/bin/activate
cd projects/my-project
# Start coding...
```

## Available Tools

### Development Tools
- **Python 3.11**: Latest Python with scientific packages
- **Jupyter Lab**: Interactive development environment
- **Git**: Version control system
- **Node.js/NPM**: JavaScript/TypeScript development
- **Java/Kotlin**: Android development (basic support)
- **Virtual Environment**: Isolated Python environment

### Code Quality Tools
- **Black**: Code formatting
- **Flake8**: Linting
- **PyLint**: Code analysis
- **MyPy**: Type checking
- **Isort**: Import sorting
- **AutoPep8**: PEP8 compliance

### Testing Tools
- **Pytest**: Unit testing framework
- **Pytest-asyncio**: Async testing support
- **Jest**: JavaScript testing framework
- **Mocha**: Alternative JavaScript testing

## Project Templates

### Python Application Template
Located at `templates/basic_app.py`, includes:
- Llama Stack client initialization
- Chat completion functionality
- RAG query support
- Agent task execution
- Error handling and configuration

### Jupyter Notebook Template
Located at `templates/llama_stack_notebook.ipynb`, includes:
- Client initialization
- Chat completion example
- Interactive development environment
- Data analysis capabilities

### Quick Start Project
Located at `projects/quickstart/main.py`, includes:
- Minimal setup example
- Basic chat completion
- Error handling
- Configuration loading

## Development Scripts

### `setup_dev_environment.sh`
Sets up the complete development environment with virtual environment, dependencies, and configurations.

### `start_dev_server.py`
Starts development servers for different use cases.

**Usage:**
```bash
# Start Jupyter Lab
python3 start_dev_server.py jupyter

# Start FastAPI development server (when implemented)
python3 start_dev_server.py fastapi
```

### `run_tests.py`
Runs tests for Llama Stack applications.

**Usage:**
```bash
# Run all tests
python3 run_tests.py

# Run specific test types
python3 run_tests.py --type unit      # Unit tests
python3 run_tests.py --type integration  # Integration tests
```

## Environment Variables

### Development Environment
- `LLAMA_STACK_URL`: Development server URL (default: http://localhost:5000)
- `LLAMA_STACK_MODEL`: Default model for development (default: meta-llama/Llama-3.2-3B-Instruct)
- `DEBUG`: Enable debug mode (default: true)
- `HF_TOKEN`: HuggingFace access token
- `PYTHONPATH`: Additional Python paths

### Configuration File
The container includes a configuration file at `~/.config/llama-dev/config.json` with development settings.

## Integration Capabilities

### With External Services
```bash
# Connect to external Llama Stack server
docker run -it -e LLAMA_STACK_URL=http://external-server:5000 llama-stack-development

# Mount custom models
docker run -it -v ./my-models:/home/llama-dev/models llama-stack-development
```

### Docker Network Integration
```bash
# Run with other containers in same network
docker network create llama-net
docker run -d --network llama-net --name llama-server llama-stack-server
docker run -it --network llama-net llama-stack-development
```

## Development Best Practices

### Project Structure
1. **Use Virtual Environment**: Always activate `venv/bin/activate`
2. **Version Control**: Initialize git repositories in project directories
3. **Environment Variables**: Use `.env` files for configuration
4. **Testing**: Write tests for all functionality
5. **Documentation**: Document your code and APIs

### Code Quality
1. **Format Code**: Use `black` for consistent formatting
2. **Type Hints**: Use type hints for better code quality
3. **Linting**: Run `flake8` or `pylint` regularly
4. **Testing**: Maintain good test coverage
5. **Security**: Validate all inputs and outputs

### Performance
1. **Model Optimization**: Use quantized models for development
2. **Caching**: Implement appropriate caching strategies
3. **Resource Management**: Monitor memory and CPU usage
4. **Batch Processing**: Use batch operations when possible

## Testing and Validation

### Run Development Tests
```bash
# Test development environment
docker run -it llama-stack-development test_development_env.py

# Run application tests
docker run -it llama-stack-development run_tests.py

# Run specific test
docker run -it llama-stack-development python3 -m pytest tests/my_test.py
```

### Jupyter Integration Testing
```bash
# Run Jupyter notebooks as tests
docker run -it llama-stack-development python3 -c "
import nbformat
from nbconvert.preprocessors import ExecutePreprocessor

with open('templates/llama_stack_notebook.ipynb') as f:
    nb = nbformat.read(f, as_version=4)
    
ep = ExecutePreprocessor(timeout=600, kernel_name='python3')
ep.preprocess(nb, {'metadata': {'path': '/home/llama-dev'}})
print('Notebook executed successfully')
"
```

## Troubleshooting

### Environment Setup Issues
- **Virtual Environment**: Run `setup_dev_environment.sh` again
- **Dependencies**: Check `configs/development_requirements.txt`
- **Permissions**: Verify directory permissions

### Jupyter Issues
- **Port Access**: Ensure port 8888 is available
- **Kernel**: Verify Python kernel is available
- **Extensions**: Check Jupyter extension installation

### Development Server Issues
- **Python Path**: Ensure virtual environment is activated
- **Dependencies**: Install missing dependencies
- **Configuration**: Verify environment variables

### Common Commands
```bash
# Check environment
docker run -it llama-stack-development python3 -c "
import sys
print('Python version:', sys.version)
import llama_stack_client
print('Llama Stack Client: OK')
import jupyter
print('Jupyter: OK')
"

# Test virtual environment
docker run -it llama-stack-development bash -c "
source venv/bin/activate
pip list | head -10
"

# Check development directory structure
docker run -it llama-stack-development ls -la
```

## Production Considerations

### Development vs Production
- **Development**: Full tooling, debugging enabled, larger images
- **Production**: Minimal dependencies, security hardened, optimized

### Migration Path
1. Start with development container
2. Create production-specific configurations
3. Remove development dependencies
4. Optimize for production requirements

## Example Development Workflow

1. **Start Development**:
   ```bash
   docker run -it -p 8888:8888 llama-stack-development
   ```

2. **Setup Environment**:
   ```bash
   source venv/bin/activate
   jupyter lab  # Available at http://localhost:8888
   ```

3. **Create Project**:
   ```bash
   cp templates/basic_app.py my_project.py
   # Edit my_project.py with your application logic
   ```

4. **Test Application**:
   ```bash
   python3 my_project.py
   pytest tests/
   ```

5. **Iterate and Deploy**:
   - Refine application
   - Add tests
   - Document functionality
   - Prepare for production deployment

The Llama Stack Development container provides a comprehensive environment for building, testing, and iterating on Llama Stack applications with all necessary tools and libraries pre-installed.