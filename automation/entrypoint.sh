#!/bin/bash
set -e

echo "Starting Automation Stack Container..."

# Check if required services are available
if command -v n8n >/dev/null 2>&1; then
    echo "n8n is available. Run 'n8n start' to start the service."
fi

if command -v flowise >/dev/null 2>&1; then
    echo "Flowise is available. Run 'flowise start' to start the service."
fi

# Create basic startup script that shows available commands
cat > $HOME/startup-guide.txt << 'EOF'
============================================
Automation Stack Startup Guide
============================================

1. To start n8n:
   n8n start --tunnel

2. To start Flowise:
   flowise start

3. To start Graphite Carbon:
   carbon-cache --config=/etc/carbon/carbon.conf start

4. The container is preconfigured to connect to:
   - PostgreSQL database at: 100.90.23.59:5432
   - For n8n, use DB credentials as configured
   - For Flowise, you can configure PostgreSQL backend

Available tools:
- n8n: Workflow automation
- Flowise: UI for Langchain
- Graphite/Carbon: Metrics collection
- Python3, Node.js, npm
- Git, Curl, Wget
EOF

echo "Available tools: $(n8n --version 2>/dev/null && echo 'n8n') $(flowise --version 2>/dev/null && echo 'flowise')"
cat $HOME/startup-guide.txt

# Allow the container to run with custom commands
exec "$@"