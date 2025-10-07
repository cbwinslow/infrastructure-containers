#!/bin/bash
set -e

echo "Starting Llama Stack Server Container..."
echo "Llama Stack version: $(python3 -c "import llama_stack; print(getattr(llama_stack, '__version__', 'unknown'))" 2>/dev/null || echo 'not installed')"

# Initialize configuration
if [ ! -f "$HOME/.llama-stack/config.yaml" ]; then
    mkdir -p "$HOME/.llama-stack"
    cat > "$HOME/.llama-stack/config.yaml" << 'EOF'
server:
  host: 0.0.0.0
  port: 5000
  log_level: INFO

models:
  download_dir: /home/llama/models
  cache_dir: /home/llama/models/cache

api:
  inference: enabled
  rag: enabled
  agents: enabled
  tools: enabled
  safety: enabled
  evals: enabled
  telemetry: enabled

providers:
  inference: meta-reference
  memory: meta-reference
  safety: meta-reference
  agents: meta-reference
EOF
fi

# Test if Llama Stack is available
echo "Testing Llama Stack installation..."
python3 -c "import llama_stack; print('✓ Llama Stack core available')" 2>/dev/null || echo "⚠ Llama Stack import failed"
python3 -c "import llama_stack_client; print('✓ Llama Stack client available')" 2>/dev/null || echo "⚠ Llama Stack client failed"

# Create a test script
cat > "$HOME/test_llama_stack.py" << 'EOF'
#!/usr/bin/env python3
"""
Test script to verify Llama Stack components are working properly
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

def test_core_deps():
    import sys
    tests = [
        ("torch", lambda: __import__("torch")),
        ("transformers", lambda: __import__("transformers")),
        ("fastapi", lambda: __import__("fastapi")),
        ("uvicorn", lambda: __import__("uvicorn")),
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
    print("Llama Stack Server Test Results:")
    print("="*40)
    
    llama_ok = test_llama_stack()
    client_ok = test_client()
    deps_passed, deps_total = test_core_deps()
    
    print("="*40)
    print(f"Core components: {'✓' if llama_ok else '✗'} Llama Stack, {'✓' if client_ok else '✗'} Client")
    print(f"Dependencies: {deps_passed}/{deps_total} available")
    
    if llama_ok and client_ok and deps_passed == deps_total:
        print("🎉 Llama Stack server is ready to use!")
        print("\nTo start the server:")
        print("  $HOME/start-server.sh")
        print("\nTo download a model:")
        print("  $HOME/download-model.sh")
    else:
        print("⚠️  Some components may need additional setup")

if __name__ == "__main__":
    main()
EOF

chmod +x "$HOME/test_llama_stack.py"

echo "Run '$HOME/test_llama_stack.py' to verify installation"
echo "Llama Stack server container is ready!"

# Show available templates
echo ""
echo "Available Llama Stack templates (run after model download):"
echo "- meta-reference: Default reference implementation"
echo "- meta-reference-gpu: GPU-optimized reference"
echo "- ollama: Using Ollama as backend"
echo "- vllm: Using vLLM as backend"

# Show quick usage
echo ""
echo "Quick start commands:"
echo "- Download model: MODEL_ID='meta-llama/Llama-3.2-3B-Instruct' $HOME/download-model.sh"
echo "- Start server: $HOME/start-server.sh"
echo "- Start with specific template: LLAMA_STACK_TEMPLATE='meta-reference-gpu' $HOME/start-server.sh"

# Allow the container to run with custom commands
exec "$@"