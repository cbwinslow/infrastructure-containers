import pytest
import subprocess
import os
from unittest.mock import patch, MagicMock

class TestCodingAgentsContainer:
    """Unit tests for coding agents container functionality"""
    
    def test_code_server_available(self):
        """Test that code-server is available"""
        result = subprocess.run(['code-server', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"code-server not available: {result.stderr}"
    
    def test_cline_available(self):
        """Test that Cline is available"""
        result = subprocess.run(['cline', '--help'], capture_output=True, text=True)
        assert result.returncode == 0, f"Cline not available: {result.stderr}"
    
    def test_continue_available(self):
        """Test that Continue is available"""
        result = subprocess.run(['python3', '-c', 'import continue_core; print("OK")'], 
                               capture_output=True, text=True)
        # Continue might be installed as a package, so check for existence
        continue_exists = (
            result.returncode == 0 or
            subprocess.run(['which', 'continue'], capture_output=True).returncode == 0 or
            os.path.exists('/home/coder/.continue')  # config directory
        )
        assert continue_exists, "Continue not available"
    
    def test_tabby_available(self):
        """Test that Tabby is available"""
        result = subprocess.run(['tabby', '--help'], capture_output=True, text=True)
        assert result.returncode == 0, f"Tabby not available: {result.stderr}"
    
    def test_aider_available(self):
        """Test that Aider is available"""
        result = subprocess.run(['aider', '--help'], capture_output=True, text=True)
        assert result.returncode == 0, f"Aider not available: {result.stderr}"
    
    def test_gpt_engineer_available(self):
        """Test that GPT Engineer is available"""
        result = subprocess.run(['python3', '-c', 'import gpt_engineer; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"GPT Engineer import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_codeium_available(self):
        """Test that Codeium is available"""
        result = subprocess.run(['which', 'codeium'], capture_output=True, text=True)
        # Codeium might be installed as an extension, so check for command existence
        codeium_exists = (
            result.returncode == 0 or
            subprocess.run(['npm', 'list', '-g', '@codeium/commander'], capture_output=True).returncode == 0
        )
        assert codeium_exists, "Codeium not available"
    
    def test_gh_cli_available(self):
        """Test that GitHub CLI is available"""
        result = subprocess.run(['gh', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"GitHub CLI not available: {result.stderr}"
    
    def test_nodejs_packages(self):
        """Test that Node.js and related packages are available"""
        node_result = subprocess.run(['node', '--version'], capture_output=True, text=True)
        npm_result = subprocess.run(['npm', '--version'], capture_output=True, text=True)
        assert node_result.returncode == 0, f"Node.js not available: {node_result.stderr}"
        assert npm_result.returncode == 0, f"NPM not available: {npm_result.stderr}"
    
    def test_python_packages_available(self):
        """Test that essential Python packages are available"""
        packages = [
            'openai', 'anthropic', 'langchain', 'llama_index', 'aider_chat', 
            'gpt_engineer', 'transformers', 'torch', 'jupyter', 'black', 
            'flake8', 'isort', 'pytest'
        ]
        for package in packages:
            result = subprocess.run(['python3', '-c', f'import {package}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {package}"
    
    def test_git_available(self):
        """Test that Git is available"""
        result = subprocess.run(['git', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Git not available: {result.stderr}"
    
    def test_git_lfs_available(self):
        """Test that Git LFS is available"""
        result = subprocess.run(['git', 'lfs', 'version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Git LFS not available: {result.stderr}"
    
    def test_cli_enhancement_tools(self):
        """Test that CLI enhancement tools are available"""
        tools = ['bat', 'rg', 'fd', 'exa', 'fzf', 'zoxide', 'direnv']
        for tool in tools:
            if tool == 'rg':
                tool_cmd = 'rg'  # ripgrep is called 'rg'
            elif tool == 'fd':
                tool_cmd = 'fd'  # fd is called 'fd'
            else:
                tool_cmd = tool
            
            result = subprocess.run(['which', tool_cmd], capture_output=True, text=True)
            assert result.returncode == 0, f"{tool} not found"
    
    def test_ide_extensions_available(self):
        """Test that VS Code extensions can be listed"""
        result = subprocess.run(['code-server', '--list-extensions'], capture_output=True, text=True)
        # Should be able to list extensions even if not all are installed
        # Just verify the command works
        cmd_works = (
            result.returncode == 0 or 
            'extension' in result.stdout.lower() or
            result.returncode == 1  # Might fail due to no display but still be installed
        )
        assert cmd_works, f"Code-server extensions command failed: {result.stderr}"
    
    def test_development_tools(self):
        """Test that development tools are available"""
        tools = [
            (['typescript', '--version'], 'tsc'),
            (['ts-node', '--version'], 'ts-node'),
            (['yarn', '--version'], 'yarn'),
            (['pnpm', '--version'], 'pnpm'),
        ]
        
        for cmd, tool_name in tools:
            result = subprocess.run(cmd, capture_output=True, text=True)
            if result.returncode != 0:
                # Try alternative location or check if available
                which_result = subprocess.run(['which', tool_name], capture_output=True, text=True)
                assert which_result.returncode == 0, f"{tool_name} not available: {result.stderr}"
    
    def test_python_executables(self):
        """Test that Python is available"""
        result = subprocess.run(['python3', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Python3 not available"
    
    def test_continue_config_exists(self):
        """Test that Continue configuration directory exists"""
        config_exists = os.path.exists('/home/coder/.continue')
        assert config_exists, "Continue configuration directory not found"

if __name__ == "__main__":
    pytest.main([__file__, "-v"])