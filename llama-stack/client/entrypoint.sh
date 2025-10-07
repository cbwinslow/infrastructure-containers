#!/bin/bash
set -e

echo "Starting Llama Stack Client Container..."
echo "Available SDKs: Python, TypeScript, Kotlin (basic), Swift (basic)"

# Initialize development environment
if [ ! -d "$HOME/.config/llama-client" ]; then
    mkdir -p "$HOME/.config/llama-client"
    cat > "$HOME/.config/llama-client/config.json" << EOF
{
    "default_server_url": "http://llama-stack-server:5000",
    "default_model": "meta-llama/Llama-3.2-3B-Instruct",
    "timeout": 60,
    "examples_dir": "$HOME/examples",
    "templates_dir": "$HOME/templates"
}
EOF
fi

# Test if Llama Stack client is available
echo "Testing Llama Stack client installation..."
python3 -c "import llama_stack_client; print('✓ Llama Stack Python client available')" 2>/dev/null || echo "⚠ Llama Stack Python client failed"
npm list llama-stack-client 2>/dev/null && echo "✓ Llama Stack TypeScript client available" || echo "⚠ Llama Stack TypeScript client not found"

# Create a test script
cat > "$HOME/test_clients.py" << 'EOF'
#!/usr/bin/env python3
"""
Test script to verify Llama Stack client components are working properly
"""

def test_python_client():
    try:
        import llama_stack_client
        print("✓ Llama Stack Python client: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Llama Stack Python client: Import failed - {e}")
        return False

def test_core_deps():
    import sys
    tests = [
        ("requests", lambda: __import__("requests")),
        ("httpx", lambda: __import__("httpx")),
        ("aiohttp", lambda: __import__("aiohttp")),
        ("pandas", lambda: __import__("pandas")),
        ("numpy", lambda: __import__("numpy")),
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
    print("Llama Stack Client Test Results:")
    print("="*45)
    
    client_ok = test_python_client()
    deps_passed, deps_total = test_core_deps()
    
    print("="*45)
    print(f"Python client: {'✓' if client_ok else '✗'}")
    print(f"Dependencies: {deps_passed}/{deps_total} available")
    
    if client_ok and deps_passed == deps_total:
        print("🎉 Llama Stack client environment is ready!")
        print("\nAvailable resources:")
        print("  - Examples: $HOME/examples/")
        print("  - Templates: $HOME/templates/")
        print("  - Development setup: $HOME/setup_dev_env.sh")
    else:
        print("⚠️  Some components may need additional setup")

if __name__ == "__main__":
    main()
EOF

chmod +x "$HOME/test_clients.py"

echo "Run '$HOME/test_clients.py' to verify client installation"
echo "Llama Stack client container is ready for development!"

# Show available examples
echo ""
echo "Available Examples:"
echo "- Python: $HOME/examples/python_client.py"
echo "- TypeScript: $HOME/examples/typescript_client.ts"
echo "- Kotlin: $HOME/examples/kotlin/ (basic structure)"
echo "- Swift: $HOME/examples/swift/ (basic structure)"

# Show available templates
echo ""
echo "Available Templates:"
echo "- Python App: $HOME/templates/python_app.py"

# Show quick usage
echo ""
echo "Quick start commands:"
echo "- Setup development environment: $HOME/setup_dev_env.sh"
echo "- Run Python example: python3 $HOME/examples/python_client.py"
echo "- Run TypeScript example: ts-node $HOME/examples/typescript_client.ts"
echo "- Activate virtual environment: source $HOME/venv/bin/activate"

# Show SDK status
echo ""
echo "SDK Status:"
echo "- Python SDK: ✓ Available via pip install llama-stack-client"
echo "- TypeScript SDK: ✓ Can be installed via npm"
echo "- Kotlin SDK: ⚠️  Placeholder (will be available via Maven)"
echo "- Swift SDK: ⚠️  Placeholder (will be available via Swift Package Manager)"

# Allow the container to run with custom commands
exec "$@"