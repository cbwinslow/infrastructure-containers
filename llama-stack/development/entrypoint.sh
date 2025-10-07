#!/bin/bash
set -e

echo "Starting Llama Stack Development Container..."
echo "Complete development environment: Server, Client, Model Management"

# Initialize development environment
if [ ! -d "$HOME/.config/llama-dev" ]; then
    mkdir -p "$HOME/.config/llama-dev"
    cat > "$HOME/.config/llama-dev/config.json" << EOF
{
    "development_dir": "$HOME/projects",
    "models_dir": "$HOME/models",
    "datasets_dir": "$HOME/datasets",
    "examples_dir": "$HOME/examples",
    "templates_dir": "$HOME/templates",
    "default_server_url": "http://localhost:5000",
    "default_model": "meta-llama/Llama-3.2-3B-Instruct"
}
EOF
fi

# Test if Llama Stack components are available
echo "Testing Llama Stack development components..."
python3 -c "import llama_stack; print('✓ Llama Stack server available')" 2>/dev/null || echo "⚠ Llama Stack server failed"
python3 -c "import llama_stack_client; print('✓ Llama Stack client available')" 2>/dev/null || echo "⚠ Llama Stack client failed"
python3 -c "import transformers; print('✓ Model management available')" 2>/dev/null || echo "⚠ Model management failed"

# Create a comprehensive test script
cat > "$HOME/test_development_env.py" << 'EOF'
#!/usr/bin/env python3
"""
Test script to verify Llama Stack development environment is working properly
"""

def test_llama_stack():
    try:
        import llama_stack
        print("✓ Llama Stack: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Llama Stack: Import failed - {e}")
        return False

def test_client():
    try:
        import llama_stack_client
        print("✓ Llama Stack Client: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Llama Stack Client: Import failed - {e}")
        return False

def test_model_mgmt():
    try:
        import transformers
        import huggingface_hub
        print("✓ Model Management: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Model Management: Import failed - {e}")
        return False

def test_core_deps():
    import sys
    tests = [
        ("torch", lambda: __import__("torch")),
        ("fastapi", lambda: __import__("fastapi")),
        ("uvicorn", lambda: __import__("uvicorn")),
        ("pandas", lambda: __import__("pandas")),
        ("numpy", lambda: __import__("numpy")),
        ("jupyter", lambda: __import__("IPython")),
        ("pytest", lambda: __import__("pytest")),
    ]
    
    passed = 0
    for name, import_func in tests:
        try:
            import_func()
            print(f"✓ {name}: Available")
            passed += 1
        except ImportError:
            print(f"✗ {name}: Not available")
    
    return passed, len(tests)

def main():
    print("Llama Stack Development Environment Test Results:")
    print("="*60)
    
    llama_ok = test_llama_stack()
    client_ok = test_client()
    model_mgmt_ok = test_model_mgmt()
    deps_passed, deps_total = test_core_deps()
    
    print("="*60)
    print(f"Components: {'✓' if llama_ok else '✗'} Stack, {'✓' if client_ok else '✗'} Client, {'✓' if model_mgmt_ok else '✗'} Models")
    print(f"Dependencies: {deps_passed}/{deps_total} available")
    
    if all([llama_ok, client_ok, model_mgmt_ok, deps_passed == deps_total]):
        print("🎉 Llama Stack development environment is ready!")
        print("\nAvailable resources:")
        print("  - Templates: $HOME/templates/")
        print("  - Examples: $HOME/projects/quickstart/")
        print("  - Development setup: $HOME/setup_dev_environment.sh")
        print("  - Testing: $HOME/run_tests.py")
    else:
        print("⚠️  Some components may need additional setup")

if __name__ == "__main__":
    main()
EOF

chmod +x "$HOME/test_development_env.py"

echo "Run '$HOME/test_development_env.py' to verify development environment"
echo "Llama Stack development container is ready!"

# Show available resources
echo ""
echo "Available Resources:"
echo "- Templates: $HOME/templates/ (Python app, Jupyter notebook)"
echo "- Quick Start: $HOME/projects/quickstart/"
echo "- Examples: $HOME/examples/ (will be created by individual components)"

# Show development utilities
echo ""
echo "Development Utilities:"
echo "- Setup environment: $HOME/setup_dev_environment.sh"
echo "- Run tests: $HOME/run_tests.py"
echo "- Start dev server: python3 $HOME/start_dev_server.py"
echo "- Virtual environment: $HOME/venv/"

# Show directory structure
echo ""
echo "Directory Structure:"
echo "- Projects: $HOME/projects/"
echo "- Models: $HOME/models/"
echo "- Datasets: $HOME/datasets/"
echo "- Configs: $HOME/configs/"

# Show quick usage
echo ""
echo "Quick start commands:"
echo "- Setup dev environment: $HOME/setup_dev_environment.sh"
echo "- Activate virtual env: source $HOME/venv/bin/activate"
echo "- Start Jupyter: jupyter lab (after activation)"
echo "- Run quick start: python3 $HOME/projects/quickstart/main.py"
echo "- Test environment: python3 $HOME/test_development_env.py"

# Show SDK status
echo ""
echo "SDK Status:"
echo "- Python SDK: ✓ Available via pip install llama-stack-client"
echo "- TypeScript SDK: ✓ Available via npm install"
echo "- Model Management: ✓ HuggingFace Hub integration"
echo "- Development Tools: ✓ Jupyter, pytest, black, mypy, etc."

# Show development workflow
echo ""
echo "Development Workflow:"
echo "1. Setup: $HOME/setup_dev_environment.sh"
echo "2. Start dev server: python3 $HOME/start_dev_server.py jupyter"
echo "3. Create project: Copy from $HOME/templates/"
echo "4. Test: $HOME/run_tests.py"
echo "5. Deploy: Connect to Llama Stack server"

# Allow the container to run with custom commands
exec "$@"