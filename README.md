# Infrastructure Containers

[![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)](https://www.docker.com/)
[![Infrastructure](https://img.shields.io/badge/Infrastructure-%F0%9F%9A%80-blue)](https://github.com/cbwinslow/infrastructure-containers)
[![AI Tools](https://img.shields.io/badge/AI_Tools-%F0%9F%A4%96-purple)](https://github.com/cbwinslow/infrastructure-containers)

> A comprehensive collection of Docker containers for modern infrastructure needs, including development tools, monitoring, automation, and AI agents

## 📖 Table of Contents
- [🌟 Features](#-features)
- [📦 Container Categories](#-container-categories)
- [🚀 Quick Start](#-quick-start)
- [🤖 AI Agent Tools](#-ai-agent-tools)
- [🔧 Configuration](#-configuration)
- [📊 Monitoring and Observability](#-monitoring-and-observability)
- [🚀 Advanced Usage](#-advanced-usage)
- [🔐 Security Best Practices](#-security-best-practices)
- [📝 Documentation](#-documentation)
- [🔧 Available Tools by Category](#-available-tools-by-category)
- [🤝 Contributing](#-contributing)
- [🐳 Docker Hub](#-docker-hub)
- [📈 Future Roadmap](#-future-roadmap)
- [🆘 Support](#-support)
- [📄 License](#-license)
- [🙏 Acknowledgments](#-acknowledgments)

## 🌟 Features

- **Modular Architecture**: Independent containers that can work together
- **AI-First**: Pre-configured AI tools, agents, and frameworks
- **Database-Connected**: All containers integrate with external PostgreSQL
- **Security-First**: Non-root execution, secure configurations
- **Production-Ready**: Built for real-world deployments
- **Comprehensive Tooling**: Covers development, monitoring, and automation needs

## 📦 Container Categories

### 🛠️ Development Tools Container
```bash
docker build -t dev-tools ./dev-tools
```
- **Terminal Agents**: code-server, Cursor, VSCode extensions
- **Package Managers**: npm, yarn, pnpm, bun, uv (Python)
- **AI Tools**: Ollama, LocalAI, LangChain
- **Development Environments**: Node.js, Python, Go, Docker CLI
- **Ports**: 8080 (code-server), 11434 (Ollama)

### 📊 Monitoring Stack Container
```bash
docker build -t monitoring ./monitoring
```
- **Visualization**: Grafana with pre-configured dashboards
- **Metrics**: Prometheus with PostgreSQL remote write
- **Logging**: Loki with Promtail for log aggregation
- **Performance**: Netdata for real-time monitoring
- **Messaging**: RabbitMQ for event processing
- **Search**: OpenSearch for analytics
- **Ports**: 3000 (Grafana), 9090 (Prometheus), 3100 (Loki)

### 🤖 Automation Stack Container
```bash
docker build -t automation ./automation
```
- **Workflow**: n8n for visual automation (port 5678)
- **AI Apps**: Flowise for Langchain UI (port 3000)
- **Metrics**: Graphite with Carbon storage (ports 2003/2004)
- **AI Platform**: Dify for AI application development

### 🤖 AI Agents Container
```bash
docker build -t ai-agents ./ai-agents
```
- **Web Scraping**: Crawl4ai for modern data extraction
- **Multi-Agent**: CrewAI for team-based AI workflows
- **Conversational**: AutoGen for conversational agents
- **Framework**: LangGraph for stateful agent workflows
- **Data**: LlamaIndex for custom data applications

### 🐳 Docker Tools Container
```bash
docker build -t docker-tools ./docker-tools
```
- **Core Tools**: Docker CLI, Compose, Buildx
- **Security**: Trivy, Hadolint, DockerSlim
- **Analysis**: Dive, Crane, Skopeo
- **Kubernetes**: kubectl, Helm, Kind
- **Optimization**: Container optimization and scanning

### 💻 Coding Agents Container
```bash
docker build -t coding-agents ./coding-agents
```
- **IDE**: code-server with AI extensions
- **Terminal**: Cline, Aider for CLI coding
- **AI Assistants**: Continue, Tabby, Codeium
- **Frameworks**: GPT Engineer, Cursor integration
- **Tools**: Terminal enhancement utilities

### 📊 Dashboard Tools Container
```bash
docker build -t dashboard-tools ./dashboard-tools
```
- **Frameworks**: Streamlit, Dash, Flask, Gradio
- **Visualization**: Plotly, Bokeh, Matplotlib
- **Templates**: Pre-built dashboard examples
- **Deployment**: Production-ready configurations
- **Integration**: Multi-data source support

## 🚀 Quick Start

### Prerequisites
- Docker Engine 20.10+
- Docker Compose v2.0+
- PostgreSQL database at `100.90.23.59:5432` (or modify configuration)
- 8GB+ RAM recommended

### Installation

1. **Clone the repository**:
```bash
git clone https://github.com/cbwinslow/infrastructure-containers.git
cd infrastructure-containers
```

2. **Build all containers**:
```bash
docker-compose build
```

3. **Create environment file** (optional but recommended):
```bash
cat > .env << EOF
POSTGRES_HOST=100.90.23.59
POSTGRES_PORT=5432
GRAFANA_PASSWORD=your_secure_password
N8N_BASIC_AUTH_PASSWORD=your_secure_password
FLOWISE_PASSWORD=your_secure_password
EOF
```

4. **Start services**:
```bash
docker-compose up -d
```

5. **Access services**:
   - **Code Server**: [http://localhost:8080](http://localhost:8080)
   - **Grafana**: [http://localhost:3000](http://localhost:3000) (admin/admin)
   - **Prometheus**: [http://localhost:9090](http://localhost:9090)
   - **Loki**: [http://localhost:3100](http://localhost:3100)
   - **n8n**: [http://localhost:5678](http://localhost:5678)
   - **Flowise**: [http://localhost:3001](http://localhost:3001)
   - **RabbitMQ**: [http://localhost:15672](http://localhost:15672)

## 🤖 AI Agent Tools

### Available AI Frameworks
- **Ollama**: Local LLM runner with 50+ models
- **LocalAI**: OpenAI-compatible local API
- **LangChain**: LLM application development framework
- **Hugging Face**: 10,000+ pre-trained models
- **LlamaIndex**: Data framework for LLMs
- **Vector Databases**: Chroma, Weaviate, Qdrant integration

### AI Agent Examples

```bash
# Run a local model with Ollama
docker exec -it dev-tools-container ollama run llama2

# Use LangChain with local models
from langchain.llms import Ollama
llm = Ollama(model="llama2")
result = llm("Hello, world!")
```

### Terminal AI Agents
- **Cline**: AI coding assistant in terminal
- **Cursor**: AI-powered code editor
- **Continue**: AI pair programming in VS Code
- **Codeium**: Intelligent code completion

## 🔧 Configuration

### Database Integration
All containers are pre-configured to connect to PostgreSQL at `100.90.23.59:5432`. To use a different database:

1. Update connection strings in Dockerfiles
2. Modify docker-compose.yml environment variables
3. Update configuration files in each container

### Customization Options
- **Environment Variables**: Use `.env` file for configuration
- **Volume Mounts**: Persistent storage for data and configurations
- **Network Configuration**: Custom Docker networks
- **Resource Limits**: CPU and memory constraints

## 📊 Monitoring and Observability

### Pre-configured Dashboards
- **System Metrics**: CPU, memory, disk, network
- **Application Metrics**: Container performance
- **AI Metrics**: Model usage, token consumption
- **Database Metrics**: Query performance, connections

### Logging Pipeline
```
Applications → Promtail → Loki → Grafana
```

### Alerting
- **Prometheus Rules**: Pre-configured alerting rules
- **Grafana Alerts**: Dashboard-based alerting
- **Notification Channels**: Email, Slack, webhook support

## 🚀 Advanced Usage

### Docker Compose Customization
```yaml
version: '3.8'
services:
  dev-tools:
    build: ./dev-tools
    ports:
      - "8080:8080"
    volumes:
      - ./projects:/home/developer/projects
      - ./models:/models  # For AI models
    environment:
      - OLLAMA_KEEP_ALIVE=24h  # Keep models loaded
```

### Volume Management
```bash
# Backup persistent data
docker run --rm -v monitoring-data:/data -v $(pwd):/backup alpine tar czf /backup/monitoring-backup.tar.gz -C /data .

# Import backup
docker run --rm -v monitoring-data:/data -v $(pwd):/backup alpine tar xzf /backup/monitoring-backup.tar.gz -C /data/
```

### Scaling
```bash
# Scale specific services
docker-compose up -d --scale monitoring=2

# Check resource usage
docker stats
```

## 🔐 Security Best Practices

- **Non-root Execution**: All containers run as non-root users
- **Network Isolation**: Docker networks for service separation
- **Environment Variables**: Never hardcode secrets
- **Regular Updates**: Keep base images updated
- **Resource Limits**: Prevent resource exhaustion

## 📝 Documentation

- **[README.md](README.md)** - Main project documentation
- **[QUICKSTART.md](QUICKSTART.md)** - Quick setup guide  
- **[USAGE.md](USAGE.md)** - Detailed usage examples
- **[project_summary.md](project_summary.md)** - Project overview
- **[agents.md](agents.md)** - AI agents and coding tools documentation
- **[qwen.md](qwen.md)** - Qwen Code context and configuration
- **[ADDITIONAL_CONTAINERS.md](ADDITIONAL_CONTAINERS.md)** - Future container ideas

## 🔧 Available Tools by Category

### Development Tools
| Tool | Purpose | Access |
|------|---------|---------|
| code-server | VS Code in browser | Port 8080 |
| Ollama | Local LLM runner | Port 11434 |
| Node.js/npm | JavaScript runtime | CLI |
| Python/uv | Package management | CLI |
| Git | Version control | CLI |
| Docker CLI | Container management | CLI |

### Monitoring Tools
| Tool | Purpose | Port |
|------|---------|------|
| Grafana | Dashboard & visualization | 3000 |
| Prometheus | Metrics collection | 9090 |
| Loki | Log aggregation | 3100 |
| Netdata | Real-time monitoring | System |
| RabbitMQ | Message broker | 15672 |
| OpenSearch | Analytics & search | 9200 |

### Automation Tools
| Tool | Purpose | Port |
|------|---------|------|
| n8n | Workflow automation | 5678 |
| Flowise | LangChain UI | 3000 |
| Graphite | Metrics collection | 2003/2004 |
| Dify | AI application dev | TBD |

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Commit your changes (`git commit -m 'Add amazing feature'`)
5. Push to the branch (`git push origin feature/amazing-feature`)
6. Open a Pull Request

## 🐳 Docker Hub

All containers are available on Docker Hub:
- `cbwinslow/dev-tools:latest`
- `cbwinslow/monitoring:latest`  
- `cbwinslow/automation:latest`

### Pull Pre-built Images
```bash
docker pull cbwinslow/dev-tools:latest
docker pull cbwinslow/monitoring:latest
docker pull cbwinslow/automation:latest
```

## 📈 Future Roadmap

### Short-term (Next Release)
- [ ] AI Agents container with CrewAI, Crawl4ai, AutoGen
- [ ] Docker tools container with comprehensive ecosystem tools
- [ ] Enhanced security tools container
- [ ] Improved monitoring with Jaeger for tracing

### Medium-term (Q1 2026)
- [ ] CI/CD tools container with Jenkins, GitLab CI
- [ ] Database tools container with multiple database support
- [ ] Networking tools container with advanced routing
- [ ] Enhanced documentation with tutorials

### Long-term (Q2 2026)
- [ ] Kubernetes deployment manifests
- [ ] Terraform modules for deployment
- [ ] Helm charts for Kubernetes
- [ ] Multi-architecture support (ARM64)

## 🆘 Support

### Documentation
- Check [USAGE.md](USAGE.md) for detailed examples
- Review [QUICKSTART.md](QUICKSTART.md) for setup instructions
- Look at [ADDITIONAL_CONTAINERS.md](ADDITIONAL_CONTAINERS.md) for future features

### Issue Tracking
- Report bugs or request features on [GitHub Issues](https://github.com/cbwinslow/infrastructure-containers/issues)
- Check existing issues before creating new ones
- Provide detailed information about your environment and problem

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🚀 Repository Setup

### GitHub Setup
To set up your own GitHub repository, follow our [GitHub Setup Guide](GITHUB_SETUP.md) or run the automated setup script:

```bash
./setup_github.sh
```

### GitLab Setup
For GitLab users, check our [GitLab Setup Guide](GITLAB_SETUP.md) for detailed instructions.

### Docker Hub Publishing
To publish the containers to Docker Hub, follow our [Docker Hub Guide](DOCKER_HUB.md).

## 🙏 Acknowledgments

- The Docker community for containerization technology
- The open-source AI community for amazing frameworks and models
- All contributors who help make this project better
- The users who provide feedback and suggestions

---

<div align="center">

**Built with ❤️ for the infrastructure community**

[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/cbwinslow/infrastructure-containers)
[![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://hub.docker.com/u/cbwinslow)
[![Stars](https://img.shields.io/github/stars/cbwinslow/infrastructure-containers?style=social)](https://github.com/cbwinslow/infrastructure-containers)

*Ready to supercharge your infrastructure? Get started today!*

</div>