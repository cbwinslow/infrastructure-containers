# Qwen Code Documentation

## Overview

This document captures the setup, configuration, and context for the Qwen Code assistant working with the Infrastructure Containers project. It serves as a persistent memory for the project and maintains important configuration details.

## Project Context

### Current Date
Tuesday, October 7, 2025

### Operating System
Linux

### Project Location
`/home/cbwinslow/Projects/Infrastructure/containers`

### Infrastructure Context
- **Homelab PostgreSQL Database**: Running on port 5432 at Tailscale IP 100.90.23.59
- **Database Connection**: All containers configured to work with external PostgreSQL
- **CloudCommerce Platform**: Previously configured to use same PostgreSQL database
- **User**: cbwinslow (email: blaine.winslow@gmail.com)
- **Server ZeroTier IP**: 172.28.82.205
- **Code-Server**: Running on port 8082, accessible via Nginx reverse proxy at http://172.28.82.205/code/

## Qwen Code Configuration

### Memory Management
- Comprehensive memory management rules established in `/home/cbwinslow/.qwen/rules/memory.md`
- Memory storage in both global (`~/.qwen/QWEN.md`) and project (`QWEN.md`) locations
- Save_memory tool usage guidelines: Remember user facts, preferences, and important configuration details

### User Preferences
- **Username**: cbwinslow
- **Email**: blaine.winslow@gmail.com
- **Server IP**: 172.28.82.205 (ZeroTier)
- **Tailscale IP**: 100.90.23.59 (PostgreSQL database)
- **Database**: PostgreSQL on port 5432 at 100.90.23.59

## Infrastructure Containers Project

### Container Architecture
The project consists of multiple Docker containers designed for infrastructure needs:

#### 1. Dev-Tools Container
- **Database**: Connected to PostgreSQL at 100.90.23.59:5432
- **Tools**: Development tools, terminal agents, package managers, AI tools
- **Ports**: 8080 (code-server), 11434 (Ollama)
- **Database Integration**: Pre-configured for PostgreSQL connectivity

#### 2. Monitoring Container  
- **Database**: Grafana configured for PostgreSQL at 100.90.23.59:5432
- **Tools**: Grafana, Loki, Netdata, Prometheus, RabbitMQ, OpenSearch
- **Ports**: 3000 (Grafana), 9090 (Prometheus), 3100 (Loki), 15672 (RabbitMQ)
- **Data Flow**: Metrics and logs configured for PostgreSQL storage

#### 3. Automation Container
- **Database**: n8n configured for PostgreSQL at 100.90.23.59:5432
- **Tools**: n8n, Flowise, Graphite, Dify
- **Ports**: 5678 (n8n), 3000 (Flowise), 2003/2004 (Graphite)
- **Workflow Integration**: Connected to PostgreSQL for workflow persistence

### Docker Compose Orchestration
- **Service Names**: dev-tools-container, monitoring-container, automation-container
- **Network**: infra-net for container communication
- **Volumes**: Persistent storage for data and configurations
- **Reverse Proxy**: Nginx configuration for service access

## Database Integration

### PostgreSQL Configuration
- **Host**: 100.90.23.59
- **Port**: 5432
- **Databases Used**:
  - `ecommerce_crosslist`: For CloudCommerce platform
  - `prometheus_data`: For monitoring metrics
  - `grafana`: For dashboards and users
  - `n8n`: For workflow automation
  - `monitoring`: For general monitoring data
  - `cloudcommerce_dev`: Development database

### Connection Details
- **Username**: postgres (for most connections)
- **Additional Users**: cloudcommerce (cloudcommerce123), grafana (grafana123), n8n (n8n123)
- **SSL Mode**: Disabled for internal connections
- **Connection Pooling**: Configured for optimal performance

## AI Agent Integration

### Ollama Setup
- **Port**: 11434
- **Models**: Configured for local model serving
- **Access**: Available via API and CLI
- **Integration**: Connected to LangChain and other frameworks

### LocalAI Configuration
- **Purpose**: OpenAI-compatible API for local models
- **Installation**: Included in dev-tools container
- **Usage**: Drop-in replacement for OpenAI API

### Agent Frameworks
- **LangChain**: Available in dev-tools and automation containers
- **CrewAI**: Planned for future AI agents container
- **Crawl4ai**: Planned for future AI agents container
- **AutoGen**: Planned for future AI agents container

## Development Environment

### Code Server Configuration
- **Port**: 8080 (inside container), accessible via reverse proxy
- **Extensions**: Pre-installed for Python, JavaScript, Docker, etc.
- **Authentication**: Configured for security
- **Workspace**: Connected to projects directory

### Terminal Agents
- **Cline**: AI coding assistant in terminal
- **Cursor**: AI-powered code editor
- **Codeium**: Code completion and chat
- **Continue**: VS Code AI extension

## Monitoring and Observability

### Grafana Dashboards
- **Pre-configured**: Node exporter, custom dashboards
- **Provisioning**: Automated dashboard loading
- **Data Sources**: Prometheus, Loki, PostgreSQL
- **Access**: Available via port 3000

### Logging Stack
- **Loki**: Log aggregation
- **Promtail**: Log shipping agent
- **Retention**: Configured for data persistence
- **Integration**: Connects to PostgreSQL for long-term storage

### Metrics Collection
- **Prometheus**: Core metrics collection
- **Exporters**: Node exporter, various service exporters
- **Remote Write**: Configured for PostgreSQL storage
- **Alerts**: Configurable alerting rules

## Security Considerations

### Container Security
- **Non-root Users**: All containers run as non-root where possible
- **Network Isolation**: Docker networks for service separation
- **Volume Security**: Proper permissions for mounted volumes
- **Access Control**: Authentication for sensitive services

### Database Security
- **Credentials**: Environment variables for database passwords
- **Network Access**: Restricted access to database server
- **Encryption**: SSL options available for connections
- **User Permissions**: Role-based access control

## Future Extensions

### Planned Containers
- **AI Agents Container**: CrewAI, Crawl4ai, AutoGen, and more
- **Security Tools**: Vault, Fail2ban, security scanners
- **Database Tools**: Multiple database clients and admin tools
- **CI/CD Tools**: Jenkins, GitLab CI, GitHub Actions runners
- **Networking**: Advanced routing and load balancing tools

### Integration Points
- **Cloud Services**: AWS, GCP, Azure integration tools
- **Version Control**: Git hooks, repository management
- **Notification Systems**: Slack, Discord, email integrations
- **Backup Systems**: Automated backup and recovery solutions

## Quick Reference Commands

### Docker Operations
```bash
# Build all containers
docker-compose build

# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Access container
docker exec -it <container-name> bash
```

### Database Operations
```bash
# Connect to PostgreSQL
psql -h 100.90.23.59 -p 5432 -U postgres -d ecommerce_crosslist

# Backup database
pg_dump -h 100.90.23.59 -U postgres ecommerce_crosslist > backup.sql
```

### AI Agent Operations
```bash
# Start Ollama
docker exec -it dev-tools-container ollama serve

# Pull model
docker exec -it dev-tools-container ollama pull llama2

# Test n8n
docker exec -it automation-container n8n start --tunnel
```

## Troubleshooting

### Common Issues
1. **Database Connection**: Verify PostgreSQL is accessible at 100.90.23.59:5432
2. **Port Conflicts**: Check if required ports are already in use
3. **Volume Permissions**: Ensure proper ownership of mounted volumes
4. **Network Connectivity**: Verify Docker networks are properly configured

### Debugging Commands
```bash
# Check container status
docker-compose ps

# Check logs
docker-compose logs <service-name>

# Network connectivity
docker run --rm -it busybox ping 100.90.23.59
```

This Qwen Code documentation captures all the important context and configuration details for the Infrastructure Containers project, ensuring continuity and proper setup for future work.