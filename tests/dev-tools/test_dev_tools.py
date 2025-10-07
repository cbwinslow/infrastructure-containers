import pytest
import subprocess
import os
import time
from unittest.mock import patch, MagicMock

class TestDevToolsContainer:
    """Unit tests for dev-tools container functionality"""
    
    def test_python_availability(self):
        """Test that Python is available and working"""
        result = subprocess.run(['python3', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
        assert 'Python' in result.stdout
    
    def test_nodejs_availability(self):
        """Test that Node.js is available and working"""
        result = subprocess.run(['node', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
        assert result.stdout.startswith('v')
    
    def test_npm_availability(self):
        """Test that npm is available and working"""
        result = subprocess.run(['npm', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
        assert len(result.stdout.strip()) > 0
    
    def test_git_availability(self):
        """Test that git is available and working"""
        result = subprocess.run(['git', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
        assert 'git version' in result.stdout
    
    def test_code_server_availability(self):
        """Test that code-server is available"""
        result = subprocess.run(['code-server', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
    
    def test_ollama_availability(self):
        """Test that Ollama is available"""
        result = subprocess.run(['ollama', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
    
    def test_localai_availability(self):
        """Test that LocalAI is available (binary)"""
        result = subprocess.run(['which', 'local-ai'], capture_output=True, text=True)
        assert result.returncode == 0
    
    def test_uv_package_manager(self):
        """Test that uv (Python package manager) is available"""
        result = subprocess.run(['uv', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
    
    def test_bun_package_manager(self):
        """Test that Bun is available"""
        result = subprocess.run(['bun', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
    
    def test_docker_cli_available(self):
        """Test that Docker CLI is available"""
        result = subprocess.run(['docker', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
    
    def test_podman_available(self):
        """Test that Podman is available"""
        result = subprocess.run(['podman', '--version'], capture_output=True, text=True)
        assert result.returncode == 0
    
    def test_curl_wget_available(self):
        """Test that network tools are available"""
        curl_result = subprocess.run(['curl', '--version'], capture_output=True, text=True)
        wget_result = subprocess.run(['wget', '--version'], capture_output=True, text=True)
        assert curl_result.returncode == 0
        assert wget_result.returncode == 0
    
    def test_cli_tools_available(self):
        """Test that essential CLI tools are available"""
        tools = ['htop', 'vim', 'nano', 'tar', 'unzip', 'zip', 'jq', 'yq', 'tree', 'fzf', 'zoxide']
        for tool in tools:
            result = subprocess.run(['which', tool], capture_output=True, text=True)
            assert result.returncode == 0, f"{tool} not found"
    
    def test_python_packages_available(self):
        """Test that essential Python packages are available"""
        packages = [
            'numpy', 'pandas', 'requests', 'jupyter', 'flask', 'django', 
            'pytest', 'openai', 'langchain', 'transformers', 'torch'
        ]
        for package in packages:
            result = subprocess.run(['python3', '-c', f'import {package}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {package}"
    
    def test_node_packages_available(self):
        """Test that essential Node.js packages are available globally"""
        packages = [
            'typescript', 'nodemon', 'pm2', 'serve', 'http-server'
        ]
        for package in packages:
            result = subprocess.run(['npm', 'list', '-g', package], capture_output=True, text=True)
            # npm list returns 1 if package not found, 0 if found
            # We check if package name appears in output to confirm it's installed
            assert package in result.stdout or result.returncode == 0
    
    def test_working_directory_access(self):
        """Test that we can create and access files in working directory"""
        test_file = '/tmp/test_file.txt'
        with open(test_file, 'w') as f:
            f.write('test content')
        
        with open(test_file, 'r') as f:
            content = f.read()
        
        assert content == 'test content'
        os.remove(test_file)

if __name__ == "__main__":
    pytest.main([__file__, "-v"])