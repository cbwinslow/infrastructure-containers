#!/bin/bash
set -e

echo "Starting Coding Terminal Agents Container..."
echo "Available AI coding tools: Cline, Continue, Tabby, Aider, GPT Engineer, Codeium"

# Initialize configurations
if [ ! -d "$HOME/.continue" ]; then
    mkdir -p "$HOME/.continue"
    cat > "$HOME/.continue/config.json" << 'EOF'
{
    "modelSettings": {
        "openai": {
            "model": "gpt-3.5-turbo",
            "apiBase": null,
            "apiKey": null,
            "maxTokens": null,
            "temperature": null
        }
    },
    "customCommands": [
        {
            "name": "docs",
            "prompt": "Write detailed documentation for the selected code including docstrings, type hints, and comments explaining the logic.",
            "description": "Generate documentation for selected code"
        },
        {
            "name": "test", 
            "prompt": "Write comprehensive unit tests for the selected code using pytest, including edge cases and error handling.",
            "description": "Generate tests for selected code"
        },
        {
            "name": "refactor",
            "prompt": "Refactor the selected code to improve readability, performance, and maintainability while preserving functionality.",
            "description": "Refactor selected code"
        }
    ],
    "embeddingModel": {
        "model": "sentence-transformers/all-MiniLM-L6-v2",
        "apiBase": null,
        "apiKey": null
    },
    "telemetry": {
        "allowTelemetry": false
    }
}
EOF
fi

# Test if coding tools are available
echo "Testing coding tools availability..."
code-server --version 2>/dev/null && echo "✓ code-server available" || echo "⚠ code-server may not be available"
cline --version 2>/dev/null && echo "✓ Cline available" || echo "⚠ Cline may not be available"
command -v aider >/dev/null && echo "✓ Aider available" || echo "⚠ Aider may not be available"
command -v tabby >/dev/null && echo "✓ Tabby available" || echo "⚠ Tabby may not be available"
command -v continue >/dev/null && echo "✓ Continue available" || echo "⚠ Continue may not be available"

# Create a simple test script
cat > "$HOME/test_coding_tools.sh" << 'EOF'
#!/bin/bash
echo "Coding Tools Test Results:"
echo "========================="

# Test code-server
if command -v code-server &> /dev/null; then
    echo "✓ code-server: $(code-server --version 2>/dev/null | head -n1)"
else
    echo "✗ code-server: Not found"
fi

# Test Cline
if command -v cline &> /dev/null; then
    echo "✓ Cline: Available"
else
    echo "✗ Cline: Not found"
fi

# Test Aider
if command -v aider &> /dev/null; then
    echo "✓ Aider: Available"
else
    echo "✗ Aider: Not found"
fi

# Test Continue
if command -v continue &> /dev/null; then
    echo "✓ Continue: Available"
else
    echo "✗ Continue: Not found"
fi

# Test Tabby
if command -v tabby &> /dev/null; then
    echo "✓ Tabby: Available"
else
    echo "✗ Tabby: Not found"
fi

# Test GPT Engineer
if python3 -c "import gpt_engineer" &> /dev/null; then
    echo "✓ GPT Engineer: Available"
else
    echo "✗ GPT Engineer: Not found"
fi

# Test code-server extensions
echo ""
echo "Installed VS Code extensions:"
code-server --list-extensions | head -10 || echo "  No extensions found or code-server not available"

# Show available development tools
echo ""
echo "Development tools:"
command -v python3 &> /dev/null && echo "✓ Python: $(python3 --version)"
command -v node &> /dev/null && echo "✓ Node.js: $(node --version)"
command -v npm &> /dev/null && echo "✓ npm: $(npm --version)"
command -v yarn &> /dev/null && echo "✓ yarn: $(yarn --version)"
command -v go &> /dev/null && echo "✓ Go: $(go version)"
command -v git &> /dev/null && echo "✓ Git: $(git --version)"

echo "========================="
echo "Note: AI tools require API keys for cloud services or local LLM setup"
EOF

chmod +x "$HOME/test_coding_tools.sh"

echo "Run '$HOME/test_coding_tools.sh' to verify all tools are working"
echo "Coding terminal agents container is ready for AI-assisted development!"

# Show available tools summary
echo ""
echo "Key AI Coding Tools Available:"
echo "- Cline: AI coding assistant CLI"
echo "- code-server: Web-based VS Code with AI extensions"
echo "- Continue: AI pair programming for VS Code"
echo "- Tabby: Self-hosted AI coding assistant"
echo "- Aider: AI pair programming in your terminal"
echo "- GPT Engineer: Automatic programming agent"
echo "- Codeium: AI-powered code acceleration"
echo "- Cursor: AI-powered code editor (via code-server)"
echo "- GitHub Copilot: AI pair programmer (via extensions)"

# Show quick start commands
echo ""
echo "Quick Start Commands:"
echo "- Start code-server: code-server --bind-addr 0.0.0.0:8080 --auth none"
echo "- Use Aider: aider /path/to/project"
echo "- Chat with Cline: cline 'write a python function to do X'"
echo "- Start Continue server: continue-server (then connect from VS Code)"

# Allow the container to run with custom commands
exec "$@"