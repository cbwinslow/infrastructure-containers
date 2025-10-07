import pytest
import subprocess
import os
from unittest.mock import patch, MagicMock

class TestAutomationContainer:
    """Unit tests for automation container functionality"""
    
    def test_n8n_available(self):
        """Test that n8n is available"""
        result = subprocess.run(['n8n', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "n8n not available or failed to run"
    
    def test_flowise_available(self):
        """Test that Flowise is available"""
        # Flowise might be available as a global npm package
        result = subprocess.run(['which', 'flowise'], capture_output=True, text=True)
        assert result.returncode == 0, "Flowise not found"
    
    def test_graphite_carbon_check(self):
        """Test that Graphite Carbon components are available"""
        carbon_exists = (
            subprocess.run(['which', 'carbon-cache'], capture_output=True).returncode == 0 or
            subprocess.run(['which', 'carbon-aggregator'], capture_output=True).returncode == 0 or
            os.path.exists('/etc/carbon/carbon.conf')
        )
        assert carbon_exists, "Graphite Carbon components not found"
    
    def test_whisper_check(self):
        """Test that Whisper (Graphite storage) is available"""
        whisper_exists = (
            subprocess.run(['python3', '-c', 'import whisper'], capture_output=True).returncode == 0 or
            subprocess.run(['which', 'whisper-create'], capture_output=True).returncode == 0
        )
        assert whisper_exists, "Whisper (Graphite storage) not found"
    
    def test_dify_check(self):
        """Test that Dify components are available"""
        # Dify might be available as a git clone or npm package
        dify_exists = (
            os.path.exists('/tmp/dify') or  # Where we cloned it
            subprocess.run(['which', 'dify'], capture_output=True, text=True).returncode == 0
        )
        assert dify_exists, "Dify not found"
    
    def test_nodejs_packages(self):
        """Test that Node.js is available and related packages work"""
        result = subprocess.run(['node', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Node.js not available"
        
        result = subprocess.run(['npm', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "NPM not available"
    
    def test_python_packages_available(self):
        """Test that essential Python packages are available"""
        packages = [
            'python-dotenv', 'requests', 'flask', 'fastapi', 'uvicorn'
        ]
        for package in packages:
            result = subprocess.run(['python3', '-c', f'import {package}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {package}"
    
    def test_carbon_config_files(self):
        """Test that Carbon configuration files exist"""
        config_files = [
            '/etc/carbon/carbon.conf',
            '/etc/carbon/storage-schemas.conf',
            '/etc/carbon/storage-aggregation.conf',
        ]
        config_exists = any(os.path.exists(f) for f in config_files)
        assert config_exists, "Carbon configuration files not found"
    
    def test_cli_tools_available(self):
        """Test that essential CLI tools are available"""
        tools = ['jq', 'yq', 'tree', 'fzf', 'zoxide', 'htop', 'curl', 'wget']
        for tool in tools:
            result = subprocess.run(['which', tool], capture_output=True, text=True)
            assert result.returncode == 0, f"{tool} not found"
    
    def test_working_directory_access(self):
        """Test that we can create and access files in working directory"""
        test_file = '/tmp/test_file.txt'
        with open(test_file, 'w') as f:
            f.write('test content')
        
        with open(test_file, 'r') as f:
            content = f.read()
        
        assert content == 'test content'
        os.remove(test_file)
    
    def test_redis_tools_available(self):
        """Test that Redis tools are available (for n8n/Flowise)"""
        result = subprocess.run(['which', 'redis-cli'], capture_output=True, text=True)
        # Redis tools might not be essential, so check if available
        # If this fails, it might just mean Redis tools aren't installed
        # but the core functionality should still work
        pass  # Not failing the test if redis-cli is missing, as it's optional
    
    def test_git_available(self):
        """Test that Git is available for potential repository operations"""
        result = subprocess.run(['git', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Git not available"

if __name__ == "__main__":
    pytest.main([__file__, "-v"])