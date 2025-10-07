# Infrastructure Containers Project

## Project Summary

This project contains a comprehensive collection of Docker containers designed for modern infrastructure needs, including development tools, monitoring, automation, AI agents, and more. The containers are designed to work together as a complete infrastructure ecosystem, with each container focusing on specific tooling domains.

### Overview
- **Purpose**: Collection of pre-configured Docker containers for infrastructure needs
- **Architecture**: Modular containers that can work independently or together
- **Database Integration**: All containers designed to work with PostgreSQL at 100.90.23.59:5432
- **Design Philosophy**: Security-first, non-root execution, easy orchestration

### Current Container Categories

#### 1. Development Tools Container
- Terminal agents: code-server, Cursor, VSCode
- Package managers: npm, npx, yarn, pnpm, bun, uv (Python)
- AI tools: Ollama, LocalAI
- Programming environments: Node.js, Python, Go
- Development tools: Git, Docker CLI, Podman, various CLI utilities

#### 2. Monitoring Stack Container
- Grafana: Visualization and monitoring dashboard
- Prometheus: Metrics collection and storage
- Loki: Log aggregation system
- Netdata: Real-time performance monitoring
- RabbitMQ: Message broker
- OpenSearch: Analytics and search

#### 3. Automation Stack Container
- n8n: Workflow automation platform
- Flowise: UI for Langchain
- Graphite: Metrics collection with Carbon storage
- Dify: AI application development platform

### Features

- **Pre-configured**: All tools properly configured and connected
- **Database Integration**: Ready to connect to external PostgreSQL
- **Security**: Non-root execution where possible
- **Persistent**: Volume mounts for data persistence
- **Networked**: Docker Compose orchestration
- **Documented**: Comprehensive documentation included

### Quick Start

1. **Build containers**:
   ```bash
   docker-compose build
   ```

2. **Run all services**:
   ```bash
   docker-compose up -d
   ```

3. **Access services**:
   - Code Server: http://localhost:8080
   - Grafana: http://localhost:3000
   - n8n: http://localhost:5678

### Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Dev Tools     │    │   Monitoring     │    │  Automation     │
│  (8080,11434)   │◄──►│ (3000,9090,3100) │◄──►│(5678,3001,2003) │
└─────────────────┘    └──────────────────┘    └─────────────────┘
         │                       │                       │
         └───────────────────────┼───────────────────────┘
                                 │
                    ┌──────────────────┐
                    │ PostgreSQL DB    │
                    │ 100.90.23.59:5432│
                    └──────────────────┘
```

### Security Considerations

- All containers run as non-root users where possible
- Default passwords should be changed in production
- Network isolation using Docker networks
- Environment variables for configuration
- Regular security updates of base images

### Requirements

- Docker Engine 20.10+
- Docker Compose v2.0+
- Access to PostgreSQL database at 100.90.23.59:5432
- 8GB+ RAM recommended
- 20GB+ disk space

### Customization

Containers can be customized by:
- Modifying Dockerfiles for additional tools
- Updating configuration files
- Using environment variables
- Extending docker-compose.yml with additional services

### Support

- Check the documentation in USAGE.md for detailed examples
- Review QUICKSTART.md for setup instructions
- See ADDITIONAL_CONTAINERS.md for future expansion ideas