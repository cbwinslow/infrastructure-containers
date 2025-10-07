# Usage Examples and Best Practices

Practical examples and recommended practices for using the infrastructure containers.

## Development Container Examples

### Starting Code Server
```bash
# Run code-server to develop on your projects
docker run -d -p 8080:8080 -v $(pwd)/projects:/home/developer/projects dev-tools code-server --bind-addr 0.0.0.0:8080 --auth none /home/developer/projects
```

### Using AI Tools
```bash
# Start Ollama service
docker exec -it dev-tools-container ollama serve

# Pull and run a model
docker exec -it dev-tools-container ollama pull llama2
docker exec -it dev-tools-container ollama run llama2

# Using LocalAI
docker exec -it dev-tools-container local-ai --config /path/to/localai-config.yaml
```

### Package Management
```bash
# Use different package managers in the container
docker exec -it dev-tools-container npm install package-name
docker exec -it dev-tools-container yarn add package-name
docker exec -it dev-tools-container bun install package-name
docker exec -it dev-tools-container pip install package-name
```

## Monitoring Container Examples

### Setting up Prometheus monitoring
```bash
# Start the monitoring stack
docker-compose up -d monitoring

# Add new targets to Prometheus by updating the config
# Create a prometheus-targets.yml file and mount it:
docker run -d -p 9090:9090 -v ./prometheus-targets.yml:/etc/prometheus/prometheus-targets.yml monitoring
```

### Creating Grafana dashboards
```bash
# After starting the container, you can import dashboards via the API:
curl -X POST "http://localhost:3000/api/dashboards/db" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer <your-api-key>" \
  -d @dashboard.json
```

### Working with Loki and Promtail
```bash
# Configure applications to send logs to Loki
# Create a promtail config for your application logs
# Mount the config file and logs directory
docker run -d -v /path/to/app/logs:/var/log/app -v ./promtail-app-config.yaml:/etc/promtail/promtail-app-config.yaml monitoring promtail -config.file=/etc/promtail/promtail-app-config.yaml
```

## Automation Container Examples

### Starting n8n workflows
```bash
# Start n8n with basic auth
docker exec -it automation-container n8n start --tunnel

# Import a workflow
curl -X POST "http://localhost:5678/api/workflows" \
  -H "Content-Type: application/json" \
  -u admin:admin \
  -d @workflow.json
```

### Setting up Flowise
```bash
# Start Flowise
docker exec -it automation-container flowise start

# Create a new flow by visiting: http://localhost:3001
```

### Using Graphite
```bash
# Send metrics to Graphite
echo "my.test.metric 42 $(date +%s)" | nc localhost 2003
```

## Advanced Usage Patterns

### Multi-container workflows
```yaml
# Example docker-compose.yml for complex workflows
version: '3.8'
services:
  app:
    build: ./my-app
    depends_on:
      - redis
      - postgres
    environment:
      - REDIS_URL=redis://redis:6379
      - DATABASE_URL=postgresql://user:password@postgres:5432/mydb

  redis:
    image: redis:alpine
  
  postgres:
    image: postgres:13
    environment:
      POSTGRES_DB: mydb
      POSTGRES_USER: user
      POSTGRES_PASSWORD: password

  monitoring-agent:
    build: ./monitoring
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
    environment:
      - PROMETHEUS_TARGETS=app:3000
```

### Database Integration
```bash
# Ensure services can connect to external PostgreSQL
# Set up a connection test:
docker run --rm -it -e PGPASSWORD=yourpassword \
  monitoring-container psql -h 100.90.23.59 -p 5432 -U postgres -c "SELECT version();"
```

### Persistent Data Management
```bash
# Backup Grafana dashboards
docker exec monitoring-container tar -czf - /var/lib/grafana/orgs > grafana-backup.tar.gz

# Backup n8n workflows
docker exec automation-container pg_dump -U n8n -h 100.90.23.59 n8n > n8n-workflows.sql

# Backup Prometheus data
docker run --rm -v prometheus-data:/data -v $(pwd):/backup alpine tar czf /backup/prometheus-data.tar.gz -C /data .
```

## Best Practices

### Security
1. **Use environment variables for secrets**:
```bash
# Instead of hardcoding passwords
docker run -e DB_PASSWORD=$DB_PASSWORD container-name
```

2. **Run containers as non-root users** (already implemented in our containers)

3. **Limit container resources**:
```yaml
services:
  monitoring:
    deploy:
      resources:
        limits:
          cpus: '0.5'
          memory: 1G
```

4. **Use .dockerignore files** to exclude sensitive files

### Performance
1. **Use multi-stage builds to reduce image size**:
```
# Example for future improvements
FROM node:18-alpine AS builder
# Build steps
FROM node:18-alpine AS runtime
# Copy only necessary files from builder
```

2. **Mount volumes for persistent data** (already configured)

3. **Use appropriate storage drivers for your use case**

### Maintainability
1. **Use meaningful container names** (implemented in docker-compose.yml)

2. **Document your configurations** (this guide and README)

3. **Use health checks**:
```yaml
services:
  monitoring:
    healthcheck:
      test: ["CMD", "wget", "--quiet", "--tries=1", "--spider", "http://localhost:3000"]
      interval: 30s
      timeout: 10s
      retries: 3
```

4. **Keep images updated**:
```bash
# Regularly update base images and rebuild
docker-compose build --pull
```

### Networking
1. **Use custom networks** (already implemented)

2. **Avoid using host network unless necessary**

3. **Use DNS names instead of IP addresses within compose networks**

## Common Workflows

### CI/CD Pipeline
1. Build containers on code changes
2. Run tests in containerized environment
3. Deploy updated containers to staging
4. Promote to production after validation

### Monitoring and Alerting
1. Collect metrics from all services
2. Set up alerting rules in Prometheus
3. Create dashboards in Grafana
4. Set up notification channels

### Development Workflow
1. Code in code-server or local IDE
2. Test changes in containerized environment
3. Commit and push code
4. Use n8n/Flowise for automation workflows