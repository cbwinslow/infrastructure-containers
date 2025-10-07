#!/bin/bash
set -e

echo "Starting Llama Stack Model Management Container..."
echo "Model management tools: Download, quantize, analyze, register Llama models"

# Initialize model management environment
if [ ! -d "$HOME/.config/llama-models" ]; then
    mkdir -p "$HOME/.config/llama-models"
    cat > "$HOME/.config/llama-models/config.json" << EOF
{
    "models_dir": "$HOME/models",
    "datasets_dir": "$HOME/datasets",
    "huggingface_cache": "$HOME/models/cache",
    "quantized_models_dir": "$HOME/models/quantized",
    "default_token": "",
    "download_concurrent_connections": 8
}
EOF
fi

# Test if model management tools are available
echo "Testing model management tools..."
python3 -c "import transformers; print('✓ Transformers available')" 2>/dev/null || echo "⚠ Transformers failed"
python3 -c "import optimum; print('✓ Optimum (optimization) available')" 2>/dev/null || echo "⚠ Optimum failed"
huggingface-cli --version >/dev/null 2>&1 && echo "✓ HuggingFace CLI available" || echo "⚠ HuggingFace CLI failed"

# Create a test script
cat > "$HOME/test_model_management.py" << 'EOF'
#!/usr/bin/env python3
"""
Test script to verify Llama Stack model management components are working properly
"""

def test_model_management():
    import sys
    tests = [
        ("transformers", lambda: __import__("transformers")),
        ("huggingface_hub", lambda: __import__("huggingface_hub")),
        ("optimum", lambda: __import__("optimum")),
        ("torch", lambda: __import__("torch")),
        ("datasets", lambda: __import__("datasets")),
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
    print("Llama Stack Model Management Test Results:")
    print("="*50)
    
    deps_passed, deps_total = test_model_management()
    
    print("="*50)
    print(f"Dependencies: {deps_passed}/{deps_total} available")
    
    if deps_passed == deps_total:
        print("🎉 Llama Stack model management is ready!")
        print("\nAvailable tools:")
        print("  - Download models: $HOME/llama_model_manager.sh download <model_id>")
        print("  - Quantize models: $HOME/llama_model_manager.sh quantize <input> <output>")
        print("  - Model info: $HOME/llama_model_manager.sh info <model_path>")
        print("  - Model registry: $HOME/llama_model_manager.sh register/list")
    else:
        print("⚠️  Some components may need additional setup")

if __name__ == "__main__":
    main()
EOF

chmod +x "$HOME/test_model_management.py"

echo "Run '$HOME/test_model_management.py' to verify model management installation"
echo "Llama Stack model management container is ready!"

# Show available scripts
echo ""
echo "Available Scripts:"
echo "- Download: $HOME/scripts/download_model.py"
echo "- Quantize: $HOME/scripts/quantize_model.py"
echo "- Info: $HOME/scripts/model_info.py"
echo "- Registry: $HOME/scripts/model_registry.py"

# Show available utilities
echo ""
echo "Available Utilities:"
echo "- Model Manager: $HOME/llama_model_manager.sh"
echo "- Setup dirs: $HOME/setup_model_dirs.sh"

# Show directory structure
echo ""
echo "Directory Structure:"
echo "- Models: $HOME/models/"
echo "  - Downloaded: $HOME/models/downloaded/"
echo "  - Quantized: $HOME/models/quantized/"
echo "  - Served: $HOME/models/served/"
echo "  - Cache: $HOME/models/cache/"
echo "- Datasets: $HOME/datasets/"
echo "- Configs: $HOME/configs/"

# Show quick usage
echo ""
echo "Quick start commands:"
echo "- Setup directories: $HOME/setup_model_dirs.sh"
echo "- Download a model: $HOME/llama_model_manager.sh download meta-llama/Llama-3.2-3B-Instruct"
echo "- Get model info: $HOME/llama_model_manager.sh info /path/to/model"
echo "- Quantize a model: $HOME/llama_model_manager.sh quantize /path/to/model /path/to/quantized"
echo "- List registered models: $HOME/llama_model_manager.sh list"

echo ""
echo "Environment variables:"
echo "- HF_HOME: $HF_HOME (HuggingFace cache directory)"
echo "- TRANSFORMERS_CACHE: $TRANSFORMERS_CACHE (Transformers cache)"

# Allow the container to run with custom commands
exec "$@"