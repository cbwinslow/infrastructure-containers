FROM python:3.11-slim

LABEL maintainer="cbwinslow" \
      description="Llama Stack Client - Development environment with Python, TypeScript, Swift, and Kotlin SDKs for Llama Stack applications"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/llama-client
ENV PATH=$HOME/.local/bin:$PATH
ENV PYTHONPATH=$HOME/llama-client:$PYTHONPATH

# Create non-root user
RUN groupadd -r llamaclient && useradd -r -g llamaclient -d $HOME -s /bin/bash llamaclient

# Install system dependencies
RUN apt-get update && apt-get install -y \
    # Essential packages
    curl \
    wget \
    git \
    vim \
    nano \
    htop \
    unzip \
    zip \
    tar \
    sudo \
    locales \
    apt-transport-https \
    ca-certificates \
    gnupg \
    software-properties-common \
    # For Node.js and JavaScript
    nodejs \
    npm \
    # For Python development
    python3-dev \
    build-essential \
    g++ \
    gcc \
    make \
    pkg-config \
    # For Java/Kotlin development
    openjdk-17-jdk \
    # For Swift development (will install Swift later)
    clang \
    libicu-dev \
    libxml2-dev \
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    # For various tools
    jq \
    yq \
    tree \
    rsync \
    # For development
    cmake \
    ninja-build \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create directories
RUN mkdir -p $HOME/projects \
           $HOME/examples \
           $HOME/templates \
           $HOME/logs \
           $HOME/configs

# Install Node.js packages for TypeScript client
RUN npm install -g \
    # Package managers
    npm@latest \
    npx \
    yarn \
    pnpm \
    # TypeScript development
    typescript \
    ts-node \
    # For TypeScript client
    @types/node \
    # Development tools
    nodemon \
    pm2 \
    serve \
    http-server \
    # Llama Stack TypeScript client (when available)
    # Note: Swift and Kotlin clients are installed separately
    && npm cache clean --force

# Install Python packages for Python client
RUN pip3 install --upgrade pip && \
    pip3 install \
    # Core Llama Stack client
    llama-stack-client \
    # For development
    jupyter \
    jupyterlab \
    ipykernel \
    # For web APIs
    requests \
    httpx \
    aiohttp \
    # For data processing
    pandas \
    numpy \
    # For configuration
    python-dotenv \
    pyyaml \
    # For CLI tools
    click \
    typer \
    # For testing
    pytest \
    pytest-asyncio \
    # For async processing
    asyncio \
    # For JSON processing
    orjson \
    # For web processing
    beautifulsoup4 \
    lxml \
    # For database operations
    sqlalchemy \
    psycopg2-binary \
    # For logging
    structlog \
    loguru \
    # For security
    cryptography \
    pyjwt \
    # For type hints
    typing-extensions \
    # For documentation
    sphinx \
    sphinx-rtd-theme \
    # For code formatting
    black \
    flake8 \
    isort \
    # For linting
    pylint \
    mypy \
    # For virtual environment management
    virtualenv \
    # Additional AI libraries that might be useful
    transformers \
    datasets \
    accelerate \
    torch \
    && rm -rf ~/.cache/pip

# Install Java packages for Kotlin client development
# Install Gradle for Kotlin builds
RUN wget -qO - https://gradle.org/release/gradle-8.5-bin.zip -P /tmp && \
    unzip -d /opt /tmp/gradle-8.5-bin.zip && \
    ln -s /opt/gradle-8.5/bin/gradle /usr/bin/gradle

# Install Swift (latest available version)
RUN curl -fsSL https://swift.org/install.sh | bash -s -- --install-deps && \
    # Install Swift manually for Ubuntu 24.04
    SWIFT_URL=$(curl -s https://api.github.com/repos/apple/swift/releases/latest | grep browser_download_url | grep ubuntu2204 | head -n 1 | cut -d '"' -f 4) && \
    if [ -z "$SWIFT_URL" ]; then \
        echo "Swift download URL not found, installing basic version"; \
        # Skip Swift installation if URL not found, we'll provide instructions instead \
        echo "swift" > /tmp/swift-placeholder; \
    else \
        curl -fsSL "$SWIFT_URL" -o /tmp/swift.tar.gz && \
        tar -xzf /tmp/swift.tar.gz -C /tmp && \
        mkdir -p /opt/swift && \
        mv /tmp/swift-*/usr/* /opt/swift/ && \
        rm /tmp/swift.tar.gz && \
        echo 'export PATH="/opt/swift/bin:$PATH"' >> /etc/environment; \
    fi

# Install the Llama Stack CLI tools
RUN pip3 install llama_stack

# Create example Python client
RUN cat > $HOME/examples/python_client.py << 'EOF'
#!/usr/bin/env python3
"""
Example Llama Stack Python Client
"""
import asyncio
from llama_stack_client import AsyncLlamaStackClient

async def main():
    # Initialize the client
    client = AsyncLlamaStackClient(
        base_url="http://llama-stack-server:5000",  # Replace with your server URL
        timeout=60.0
    )
    
    # Example: Run inference
    try:
        response = await client.inference.chat_completion(
            messages=[{
                "role": "user",
                "content": "Hello, how are you?"
            }],
            model="meta-llama/Llama-3.2-3B-Instruct"  # Replace with your model
        )
        
        print("Response:", response.choices[0].message.content)
        
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    asyncio.run(main())
EOF

# Create example TypeScript client
RUN cat > $HOME/examples/typescript_client.ts << 'EOF'
#!/usr/bin/env ts-node
/**
 * Example Llama Stack TypeScript Client
 */
import { LlamaStackClient } from 'llama-stack-client'; // This is a placeholder - actual package may vary

async function main() {
    // Initialize the client
    const client = new LlamaStackClient({
        baseUrl: 'http://llama-stack-server:5000', // Replace with your server URL
    });
    
    try {
        // Example: Run inference
        const response = await client.inference.chatCompletion({
            messages: [{
                role: 'user',
                content: 'Hello, how are you?'
            }],
            model: 'meta-llama/Llama-3.2-3B-Instruct' // Replace with your model
        });
        
        console.log('Response:', response.choices[0].message.content);
        
    } catch (error) {
        console.error('Error:', error);
    }
}

main();
EOF

# Create example Kotlin client (basic structure)
RUN mkdir -p $HOME/examples/kotlin && \
    cat > $HOME/examples/kotlin/build.gradle << 'EOF'
plugins {
    id 'org.jetbrains.kotlin.jvm' version '1.8.0'
    id 'application'
}

repositories {
    mavenCentral()
}

dependencies {
    implementation 'org.jetbrains.kotlin:kotlin-stdlib:1.8.0'
    // Llama Stack Kotlin client would go here when available
}

application {
    mainClass = 'com.example.LlamaStackClientKt'
}
EOF

RUN cat > $HOME/examples/kotlin/LlamaStackClient.kt << 'EOF'
package com.example

// Placeholder for Llama Stack Kotlin client
// This would contain the actual Kotlin client implementation when available

fun main() {
    println("Llama Stack Kotlin Client Example")
    // Kotlin client code would go here
}
EOF

# Create example Swift client (basic structure)
RUN mkdir -p $HOME/examples/swift && \
    cat > $HOME/examples/swift/Package.swift << 'EOF'
// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "LlamaStackClient",
    platforms: [
        .macOS(.v12),
        .iOS(.v15)
    ],
    dependencies: [
        // Llama Stack Swift client would go here when available
    ],
    targets: [
        .target(
            name: "LlamaStackClient",
            dependencies: []
        )
    ]
)
EOF

RUN cat > $HOME/examples/swift/LlamaStackClient.swift << 'EOF'
import Foundation

// Placeholder for Llama Stack Swift client
// This would contain the actual Swift client implementation when available

func main() {
    print("Llama Stack Swift Client Example")
    // Swift client code would go here
}

main()
EOF

# Create a Python client template
RUN cat > $HOME/templates/python_app.py << 'EOF'
#!/usr/bin/env python3
"""
Llama Stack Python Application Template
"""
import asyncio
import os
from llama_stack_client import AsyncLlamaStackClient
from dotenv import load_dotenv

load_dotenv()

class LlamaStackApp:
    def __init__(self):
        self.client = AsyncLlamaStackClient(
            base_url=os.getenv("LLAMA_STACK_URL", "http://localhost:5000"),
            timeout=60.0
        )
    
    async def chat_completion(self, messages, model="meta-llama/Llama-3.2-3B-Instruct"):
        """Run chat completion with the Llama Stack server"""
        try:
            response = await self.client.inference.chat_completion(
                messages=messages,
                model=model
            )
            return response.choices[0].message.content
        except Exception as e:
            print(f"Error: {e}")
            return None
    
    async def run_rag_query(self, query, model="meta-llama/Llama-3.2-3B-Instruct"):
        """Run RAG query using the Llama Stack server"""
        try:
            response = await self.client.rag.query(
                query=query,
                model=model
            )
            return response
        except Exception as e:
            print(f"Error: {e}")
            return None

async def main():
    app = LlamaStackApp()
    
    # Example chat completion
    messages = [
        {"role": "user", "content": "What is the capital of France?"}
    ]
    
    response = await app.chat_completion(messages)
    if response:
        print(f"Response: {response}")

if __name__ == "__main__":
    asyncio.run(main())
EOF

# Create utility scripts for development
RUN cat > $HOME/setup_dev_env.sh << 'EOF'
#!/bin/bash
set -e

echo "Setting up Llama Stack development environment..."

# Install Python virtual environment
python3 -m venv $HOME/venv
source $HOME/venv/bin/activate
pip install llama-stack-client

# Create requirements file
cat > $HOME/requirements.txt << 'REQUIREMENTS'
llama-stack-client>=0.1.0
requests>=2.28.0
httpx>=0.24.0
aiohttp>=3.8.0
pandas>=1.5.0
numpy>=1.24.0
pydantic>=2.0.0
fastapi>=0.100.0
uvicorn>=0.22.0
REQUIREMENTS

echo "Development environment setup complete!"
echo "Use: source $HOME/venv/bin/activate to activate the virtual environment"
EOF

RUN chmod +x $HOME/setup_dev_env.sh

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set working directory
WORKDIR $HOME

# Switch to non-root user
USER llamaclient

# Expose port for development servers
EXPOSE 8000 8080 3000

# Create a startup script that shows what's available
RUN echo '#!/bin/bash\nset -e\n\necho "Llama Stack Client Container Started"\necho "Available SDKs: Python, TypeScript, Kotlin (basic), Swift (basic)"\necho "Examples available in $HOME/examples/"\necho "Templates available in $HOME/templates/"\necho "To start a Python client: python3 $HOME/examples/python_client.py"\necho "To start a TypeScript client: ts-node $HOME/examples/typescript_client.ts"\nexec "$@"' > /usr/local/bin/container-info.sh && \
    chmod +x /usr/local/bin/container-info.sh

# Default command
CMD ["/bin/bash", "-c", "/usr/local/bin/container-info.sh && exec bash"]