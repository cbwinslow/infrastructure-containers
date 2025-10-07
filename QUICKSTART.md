# Quick Start Guide

Get up and running with the infrastructure containers quickly.

## Prerequisites

- Docker Engine 20.10 or higher
- Docker Compose v2.0 or higher
- At least 8GB of RAM recommended
- Access to the PostgreSQL database at 100.90.23.59:5432

## Setup Instructions

### 1. Clone or create the repository structure:

```bash
# Navigate to the containers directory
cd /home/cbwinslow/Projects/Infrastructure/containers
```

### 2. Build all containers:

```bash
# Build all containers
docker-compose build

# Or build individual containers:
docker build -t dev-tools ./dev-tools
docker build -t monitoring ./monitoring
docker build -t automation ./automation
```

### 3. Run the containers:

```bash
# Start all services with docker-compose
docker-compose up -d

# Or run individual containers:
docker run -d -p 8080:8080 dev-tools
docker run -d -p 3000:3000 -p 9090:9090 monitoring
docker run -d -p 5678:5678 automation
```

### 4. Access the services:

- **Code Server**: http://localhost:8080
- **Grafana**: http://localhost:3000 (admin/admin)
- **Prometheus**: http://localhost:9090
- **Loki**: http://localhost:3100
- **n8n**: http://localhost:5678
- **Flowise**: http://localhost:3001
- **RabbitMQ Management**: http://localhost:15672

## Configuration

### Database Connection

All services are pre-configured to connect to PostgreSQL at `100.90.23.59:5432`. 
If you need to change this, update the configuration files before building:

- `dev-tools/Dockerfile` - For AI tools that need database access
- `monitoring/Dockerfile` - In Grafana and Prometheus configurations
- `automation/Dockerfile` - In n8n configuration

### Environment Variables

Create a `.env` file in the root directory to customize settings:

```bash
# .env
POSTGRES_HOST=100.90.23.59
POSTGRES_PORT=5432
GRAFANA_PASSWORD=your_secure_password
N8N_BASIC_AUTH_PASSWORD=your_secure_password
FLOWISE_PASSWORD=your_secure_password
```

Then update docker-compose.yml to use the .env file:

```yaml
services:
  monitoring:
    # ... other config
    env_file:
      - .env
```

## Common Operations

### Start services:
```bash
docker-compose up -d
```

### Stop services:
```bash
docker-compose down
```

### View logs:
```bash
docker-compose logs -f
```

### Update containers:
```bash
# Pull latest changes
git pull
# Rebuild containers
docker-compose build
# Restart services
docker-compose up -d
```

### Access container shells:
```bash
# Access dev-tools container
docker exec -it dev-tools-container bash

# Access monitoring container
docker exec -it monitoring-container bash

# Access automation container
docker exec -it automation-container bash
```

## Troubleshooting

### Container won't start
- Check the logs: `docker-compose logs <service-name>`
- Verify you have enough disk space: `df -h`
- Check if ports are already in use: `sudo netstat -tulpn | grep :<port>`

### Database connection issues
- Verify PostgreSQL is accessible at 100.90.23.59:5432
- Check firewall settings
- Ensure required databases and users exist in PostgreSQL

### Insufficient permissions
- Make sure you're running Docker with appropriate permissions
- Add your user to the docker group: `sudo usermod -aG docker $USER`

## Customization

### Adding new tools to dev-tools container:
Edit `dev-tools/Dockerfile` and add your tools in the appropriate sections.

### Adding new dashboards to Grafana:
- Place JSON dashboard files in `monitoring/grafana-dashboards/`
- Update the provisioning configuration to load them

### Adding new workflows to n8n:
- Place workflow JSON files in `workflows/` directory
- Import them via the n8n UI or API

## Security Notes

- Change default passwords in production
- Use HTTPS in production environments
- Limit network access to necessary ports only
- Regularly update base images and installed packages
- Implement proper backup strategies for volumes

## Performance Tuning

### Memory limits
Add memory limits to docker-compose.yml for production:
```yaml
services:
  monitoring:
    # ... other config
    deploy:
      resources:
        limits:
          memory: 2G
        reservations:
          memory: 512M
```

### Volume performance
For better I/O performance, consider using dedicated storage volumes for:
- Prometheus data
- Grafana data
- Database files