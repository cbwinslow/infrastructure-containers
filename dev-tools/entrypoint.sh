#!/bin/bash
set -e

# Development container entrypoint
echo "Starting Development Tools Container..."
echo "Available tools: $(code-server --version 2>/dev/null && echo 'code-server') $(node --version 2>/dev/null && echo 'node') $(python3 --version 2>/dev/null && echo 'python') $(ollama --version 2>/dev/null && echo 'ollama')"

# Initialize any necessary configurations
if [ ! -d "$HOME/.config/code-server" ]; then
    mkdir -p "$HOME/.config/code-server"
    cat > "$HOME/.config/code-server/config.yaml" << EOF
bind-addr: 0.0.0.0:8080
auth: none
cert: false
EOF
fi

# Start any background services if needed
if command -v ollama >/dev/null 2>&1; then
    echo "Ollama is available. Run 'ollama serve' to start the service."
fi

if command -v local-ai >/dev/null 2>&1; then
    echo "LocalAI is available. Run 'local-ai --config /path/to/config.yaml' to start the service."
fi

# Allow the container to run with custom commands
exec "$@"