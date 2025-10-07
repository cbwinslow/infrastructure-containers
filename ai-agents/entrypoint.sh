#!/bin/bash
set -e

echo "Starting AI Agents Container..."
echo "Available AI frameworks: Crawl4ai, CrewAI, AutoGen, LangGraph, LlamaIndex, Semantic Kernel"

# Initialize any necessary configurations
if [ ! -d "$HOME/.config/ai-tools" ]; then
    mkdir -p "$HOME/.config/ai-tools"
    cat > "$HOME/.config/ai-tools/config.json" << EOF
{
    "model_cache_dir": "$HOME/models",
    "data_dir": "$HOME/data", 
    "workspace_dir": "$HOME/ai-workspace",
    "log_level": "INFO"
}
EOF
fi

# Test if AI frameworks are available
echo "Testing AI framework availability..."
python3 -c "import crawl4ai; print('✓ Crawl4ai available')" 2>/dev/null || echo "⚠ Crawl4ai import failed"
python3 -c "import crewai; print('✓ CrewAI available')" 2>/dev/null || echo "⚠ CrewAI import failed" 
python3 -c "import autogen; print('✓ AutoGen available')" 2>/dev/null || echo "⚠ AutoGen import failed"
python3 -c "import langchain; print('✓ LangChain available')" 2>/dev/null || echo "⚠ LangChain import failed"
python3 -c "import llama_index; print('✓ LlamaIndex available')" 2>/dev/null || echo "⚠ LlamaIndex import failed"

# Create a simple Python test script
cat > "$HOME/test_ai_frameworks.py" << 'EOF'
#!/usr/bin/env python3
"""
Test script to verify AI frameworks are working properly
"""

import sys
import subprocess

def test_crawl4ai():
    try:
        from crawl4ai import WebCrawler
        print("✓ Crawl4AI: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Crawl4AI: Import failed - {e}")
        return False

def test_crewai():
    try:
        from crewai import Agent, Task, Crew
        print("✓ CrewAI: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ CrewAI: Import failed - {e}")
        return False

def test_autogen():
    try:
        import autogen
        print("✓ AutoGen: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ AutoGen: Import failed - {e}")
        return False

def test_langchain():
    try:
        from langchain.llms import Ollama
        print("✓ LangChain: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ LangChain: Import failed - {e}")
        return False

def test_llamaindex():
    try:
        from llama_index.core import VectorStoreIndex, SimpleDirectoryReader
        print("✓ LlamaIndex: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ LlamaIndex: Import failed - {e}")
        return False

def main():
    print("AI Frameworks Test Results:")
    print("="*40)
    
    tests = [
        test_crawl4ai,
        test_crewai, 
        test_autogen,
        test_langchain,
        test_llamaindex
    ]
    
    passed = 0
    total = len(tests)
    
    for test in tests:
        if test():
            passed += 1
    
    print("="*40)
    print(f"Results: {passed}/{total} frameworks working")
    
    if passed == total:
        print("🎉 All AI frameworks are ready to use!")
    else:
        print("⚠️  Some frameworks may need additional setup")

if __name__ == "__main__":
    main()
EOF

chmod +x "$HOME/test_ai_frameworks.py"

echo "Run '$HOME/test_ai_frameworks.py' to verify all frameworks are working"
echo "AI agents container is ready for development!"

# Allow the container to run with custom commands
exec "$@"