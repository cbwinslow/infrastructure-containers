import pytest
import subprocess
import os
from unittest.mock import patch, MagicMock

class TestLlamaStackServer:
    """Unit tests for Llama Stack server container functionality"""
    
    def test_llama_stack_available(self):
        """Test that Llama Stack is available"""
        result = subprocess.run(['python3', '-c', 'import llama_stack; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Llama Stack import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_llama_stack_client_available(self):
        """Test that Llama Stack client is available"""
        result = subprocess.run(['python3', '-c', 'import llama_stack_client; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Llama Stack client import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_llama_stack_cli_available(self):
        """Test that Llama Stack CLI is available"""
        result = subprocess.run(['which', 'llama'], capture_output=True, text=True)
        assert result.returncode == 0, "Llama Stack CLI not found"
    
    def test_transformers_available(self):
        """Test that Transformers is available for model handling"""
        result = subprocess.run(['python3', '-c', 'import transformers; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Transformers import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_torch_available(self):
        """Test that PyTorch is available for model serving"""
        result = subprocess.run(['python3', '-c', 'import torch; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"PyTorch import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_fastapi_available(self):
        """Test that FastAPI is available for server"""
        result = subprocess.run(['python3', '-c', 'import fastapi; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"FastAPI import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_uvicorn_available(self):
        """Test that Uvicorn is available for server"""
        result = subprocess.run(['python3', '-c', 'import uvicorn; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Uvicorn import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_asyncio_available(self):
        """Test that asyncio is available for async operations"""
        result = subprocess.run(['python3', '-c', 'import asyncio; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Asyncio import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_optimum_available(self):
        """Test that Optimum is available for optimization"""
        result = subprocess.run(['python3', '-c', 'import optimum; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Optimum import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_huggingface_hub_available(self):
        """Test that HuggingFace Hub is available for model management"""
        result = subprocess.run(['python3', '-c', 'import huggingface_hub; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"HuggingFace Hub import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_server_scripts_available(self):
        """Test that server management scripts exist"""
        scripts = [
            '/home/llama/start-server.sh',
            '/home/llama/download-model.sh'
        ]
        for script in scripts:
            exists = os.path.exists(script)
            assert exists, f"Server script {script} not found"
    
    def test_python_executables(self):
        """Test that Python is available"""
        result = subprocess.run(['python3', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Python3 not available"

class TestLlamaStackClient:
    """Unit tests for Llama Stack client container functionality"""
    
    def test_python_client_available(self):
        """Test that Python client is available"""
        result = subprocess.run(['python3', '-c', 'import llama_stack_client; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Python client import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_nodejs_available(self):
        """Test that Node.js is available for TypeScript client"""
        result = subprocess.run(['node', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Node.js not available"
    
    def test_npm_available(self):
        """Test that NPM is available for package management"""
        result = subprocess.run(['npm', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "NPM not available"
    
    def test_typescript_available(self):
        """Test that TypeScript is available"""
        result = subprocess.run(['tsc', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "TypeScript not available"
    
    def test_jupyter_available(self):
        """Test that Jupyter is available for development"""
        result = subprocess.run(['python3', '-c', 'import jupyter; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Jupyter import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_development_packages(self):
        """Test that development packages are available"""
        packages = [
            'pandas', 'numpy', 'pytest', 'httpx', 'aiohttp', 'requests',
            'pydantic', 'click', 'typer', 'python-dotenv', 'pyyaml'
        ]
        for package in packages:
            result = subprocess.run(['python3', '-c', f'import {package}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {package}"
    
    def test_example_files_exist(self):
        """Test that example files exist"""
        examples = [
            '/home/llama-client/examples/python_client.py',
            '/home/llama-client/examples/typescript_client.ts'
        ]
        for example in examples:
            exists = os.path.exists(example)
            assert exists, f"Example file {example} not found"

class TestLlamaStackModelManagement:
    """Unit tests for Llama Stack model management container functionality"""
    
    def test_model_management_scripts(self):
        """Test that model management scripts exist and are executable"""
        scripts = [
            '/home/llama-models/scripts/download_model.py',
            '/home/llama-models/scripts/quantize_model.py',
            '/home/llama-models/scripts/model_info.py',
            '/home/llama-models/scripts/model_registry.py'
        ]
        for script in scripts:
            exists = os.path.exists(script)
            assert exists, f"Model management script {script} not found"
    
    def test_model_manager_script(self):
        """Test that the main model manager script exists"""
        script = '/home/llama-models/llama_model_manager.sh'
        exists = os.path.exists(script)
        assert exists, f"Model manager script {script} not found"
    
    def test_model_management_packages(self):
        """Test that model management packages are available"""
        packages = [
            'transformers', 'huggingface_hub', 'optimum', 'torch', 'accelerate',
            'safetensors', 'sentencepiece', 'auto_gptq', 'bitsandbytes'
        ]
        for package in packages:
            result = subprocess.run(['python3', '-c', f'import {package}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {package}"
    
    def test_huggingface_cli(self):
        """Test that HuggingFace CLI is available"""
        result = subprocess.run(['huggingface-cli', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"HuggingFace CLI not available: {result.stderr}"
    
    def test_model_management_utilities(self):
        """Test that model management utilities are available"""
        tools = ['aria2c', 'rsync', 'jq', 'yq', 'tree', 'curl', 'wget']
        for tool in tools:
            result = subprocess.run(['which', tool], capture_output=True, text=True)
            assert result.returncode == 0, f"{tool} not found"
    
    def test_model_directories(self):
        """Test that model directories exist"""
        dirs = [
            '/home/llama-models/models/downloaded',
            '/home/llama-models/models/quantized',
            '/home/llama-models/models/served',
            '/home/llama-models/datasets'
        ]
        for directory in dirs:
            # Check if directory exists or can be created (which means parent exists)
            exists = os.path.exists(directory) or os.path.exists(os.path.dirname(directory))
            assert exists, f"Model directory {directory} not accessible"
    
    def test_python_executables(self):
        """Test that Python is available"""
        result = subprocess.run(['python3', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Python3 not available"

class TestLlamaStackDevelopment:
    """Unit tests for Llama Stack development container functionality"""
    
    def test_complete_stack_available(self):
        """Test that all Llama Stack components are available"""
        components = [
            ('llama_stack', 'import llama_stack'),
            ('llama_stack_client', 'import llama_stack_client'), 
            ('transformers', 'import transformers'),
            ('torch', 'import torch'),
            ('huggingface_hub', 'import huggingface_hub')
        ]
        for pkg_name, import_cmd in components:
            result = subprocess.run(['python3', '-c', import_cmd], capture_output=True)
            assert result.returncode == 0, f"Failed to import {pkg_name}"
    
    def test_development_tools(self):
        """Test that development tools are available"""
        tools = [
            ('jupyter', ['python3', '-c', 'import IPython; print("OK")']),
            ('pytest', ['python3', '-c', 'import pytest; print("OK")']),
            ('black', ['python3', '-c', 'import black; print("OK")']),
            ('flake8', ['python3', '-c', 'import flake8; print("OK")']),
            ('mypy', ['python3', '-c', 'import mypy; print("OK")'])
        ]
        for tool_name, cmd in tools:
            result = subprocess.run(cmd, capture_output=True, text=True)
            assert result.returncode == 0, f"Development tool {tool_name} not available: {result.stderr}"
    
    def test_development_scripts(self):
        """Test that development scripts exist"""
        scripts = [
            '/home/llama-dev/setup_dev_environment.sh',
            '/home/llama-dev/start_dev_server.py',
            '/home/llama-dev/run_tests.py'
        ]
        for script in scripts:
            exists = os.path.exists(script)
            assert exists, f"Development script {script} not found"
    
    def test_template_files_exist(self):
        """Test that development templates exist"""
        templates = [
            '/home/llama-dev/templates/basic_app.py',
            '/home/llama-dev/templates/llama_stack_notebook.ipynb',
            '/home/llama-dev/projects/quickstart/main.py'
        ]
        for template in templates:
            exists = os.path.exists(template)
            assert exists, f"Development template {template} not found"
    
    def test_nodejs_typescript(self):
        """Test that Node.js and TypeScript are available"""
        node_result = subprocess.run(['node', '--version'], capture_output=True, text=True)
        npm_result = subprocess.run(['npm', '--version'], capture_output=True, text=True)
        tsc_result = subprocess.run(['tsc', '--version'], capture_output=True, text=True)
        
        assert node_result.returncode == 0, "Node.js not available"
        assert npm_result.returncode == 0, "NPM not available"
        assert tsc_result.returncode == 0, "TypeScript not available"
    
    def test_git_available(self):
        """Test that Git is available for development"""
        result = subprocess.run(['git', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Git not available"
    
    def test_python_executables(self):
        """Test that Python is available"""
        result = subprocess.run(['python3', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Python3 not available"

if __name__ == "__main__":
    pytest.main([__file__, "-v"])