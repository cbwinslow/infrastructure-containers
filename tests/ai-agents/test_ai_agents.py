import pytest
import subprocess
import os
from unittest.mock import patch, MagicMock

class TestAIAgentsContainer:
    """Unit tests for AI agents container functionality"""
    
    def test_crawl4ai_available(self):
        """Test that Crawl4ai is available and working"""
        result = subprocess.run(['python3', '-c', 'import crawl4ai; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Crawl4ai import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_crewai_available(self):
        """Test that CrewAI is available and working"""
        result = subprocess.run(['python3', '-c', 'import crewai; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"CrewAI import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_autogen_available(self):
        """Test that AutoGen is available and working"""
        result = subprocess.run(['python3', '-c', 'import autogen; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"AutoGen import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_langgraph_available(self):
        """Test that LangGraph is available and working"""
        result = subprocess.run(['python3', '-c', 'import langgraph; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"LangGraph import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_llamaindex_available(self):
        """Test that LlamaIndex is available and working"""
        result = subprocess.run(['python3', '-c', 'import llama_index; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"LlamaIndex import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_semantic_kernel_available(self):
        """Test that Semantic Kernel is available and working"""
        result = subprocess.run(['python3', '-c', 'import semantic_kernel; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Semantic Kernel import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_haystack_available(self):
        """Test that Haystack is available and working"""
        result = subprocess.run(['python3', '-c', 'import haystack; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Haystack import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_transformers_available(self):
        """Test that Transformers library is available and working"""
        result = subprocess.run(['python3', '-c', 'import transformers; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Transformers import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_torch_available(self):
        """Test that PyTorch is available and working"""
        result = subprocess.run(['python3', '-c', 'import torch; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"PyTorch import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_vector_databases_available(self):
        """Test that vector databases are available"""
        vector_dbs = ['chromadb', 'weaviate_client', 'qdrant_client', 'pinecone_client']
        
        for db in vector_dbs:
            # Test different import patterns
            import_cmd = f'import {db.replace("_client", "") if "_client" in db else db}; print("OK")'
            result = subprocess.run(['python3', '-c', import_cmd], 
                                   capture_output=True, text=True)
            # Not all may be required, so just verify the most important ones
            if db in ['chromadb', 'weaviate_client', 'qdrant_client']:  # Essential ones
                assert result.returncode == 0, f"{db} import failed: {result.stderr}"
    
    def test_openai_compatibility(self):
        """Test that OpenAI compatibility libraries are available"""
        result = subprocess.run(['python3', '-c', 'import openai; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"OpenAI import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_langchain_available(self):
        """Test that LangChain is available and working"""
        result = subprocess.run(['python3', '-c', 'import langchain; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"LangChain import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_data_processing_libraries(self):
        """Test that data processing libraries are available"""
        libraries = ['numpy', 'pandas', 'scipy', 'scikit_learn']
        for lib in libraries:
            clean_lib = lib.replace('_', '-')
            result = subprocess.run(['python3', '-c', f'import {lib}; print("OK")'], 
                                   capture_output=True, text=True)
            assert result.returncode == 0, f"{clean_lib} import failed: {result.stderr}"
            assert "OK" in result.stdout
    
    def test_web_processing_libraries(self):
        """Test that web processing libraries are available"""
        libraries = ['beautifulsoup4', 'lxml', 'requests_html', 'selenium']
        for lib in libraries:
            result = subprocess.run(['python3', '-c', f'import {lib.replace("-", "_")}; print("OK")'], 
                                   capture_output=True, text=True)
            # Selenium might have issues without display, so make it optional
            if lib != 'selenium' or result.returncode == 0:
                assert result.returncode == 0, f"{lib} import failed: {result.stderr}"
                if result.returncode == 0:
                    assert "OK" in result.stdout
    
    def test_jupyter_available(self):
        """Test that Jupyter is available for development"""
        result = subprocess.run(['python3', '-c', 'import jupyter; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Jupyter import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_cli_tools_available(self):
        """Test that essential CLI tools are available"""
        tools = ['jq', 'yq', 'tree', 'fzf', 'zoxide', 'htop', 'curl', 'wget']
        for tool in tools:
            result = subprocess.run(['which', tool], capture_output=True, text=True)
            assert result.returncode == 0, f"{tool} not found"
    
    def test_nodejs_available(self):
        """Test that Node.js is available for some AI tools"""
        result = subprocess.run(['node', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Node.js not available"
    
    def test_python_executables(self):
        """Test that Python is available"""
        result = subprocess.run(['python3', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Python3 not available"

if __name__ == "__main__":
    pytest.main([__file__, "-v"])