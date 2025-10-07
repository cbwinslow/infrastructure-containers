# Infrastructure Monitoring System

A comprehensive monitoring solution for the Infrastructure Containers ecosystem, providing real-time visibility into container health, performance metrics, and system status.

## Overview

The monitoring system consists of multiple components working together:

- **Grafana**: Dashboard and visualization platform
- **Prometheus**: Metrics collection and storage
- **Alertmanager**: Alert notification system
- **Infrastructure Dashboard**: Custom Streamlit dashboard for container monitoring
- **Loki**: Log aggregation system
- **Node Exporter**: System metrics collection
- **Docker Exporter**: Container metrics collection

## Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│ Infrastructure  │    │  Monitoring      │    │   Visualization │
│ Dashboard       │◄───┤  Services        │───►│   Tools         │
│ (Streamlit)     │    │                  │    │ (Grafana)       │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                            │                          ▲
                            │                          │
                            ▼                          │
                      ┌─────────────────┐              │
                      │   Storage &     │              │
                      │   Alerting      │              │
                      │(Prometheus &    │              │
                      │  Alertmanager)  │              │
                      └─────────────────┘              │
                            │                          │
                            ▼                          │
                      ┌─────────────────┐              │
                      │   Data Sources  │              │
                      │(Node Exporter,  │              │
                      │ Docker Exporter,│              │
                      │ Loki, Promtail) │──────────────┘
                      └─────────────────┘
```

## Components

### 1. Infrastructure Dashboard (Custom Streamlit App)

A custom dashboard that provides:
- Real-time container status
- Resource usage visualization
- Quick actions for container management
- System health overview

**Access**: http://localhost:8085

### 2. Grafana Dashboards

Pre-configured dashboards for different aspects:

- **Infrastructure Overview**: General container monitoring
- **AI Agents Dashboard**: AI-specific metrics and performance
- **Automation Dashboard**: Workflow and monitoring service metrics

**Access**: http://localhost:3000 (admin/admin)

### 3. Prometheus Monitoring

- **Metrics Collection**: Container, system, and application metrics
- **Alerting Rules**: Pre-configured alerting for infrastructure health
- **Data Retention**: 200 hours of metric storage

### 4. Log Aggregation (Loki + Promtail)

- **Centralized Logging**: Collect logs from all containers
- **Searchable Logs**: Query logs across all services
- **Retention**: Configurable log retention

## Quick Start

### Starting the Monitoring System

```bash
# Start monitoring services
docker-compose -f monitoring-compose.yml up -d

# Access different components:
# - Infrastructure Dashboard: http://localhost:8085
# - Grafana: http://localhost:3000 (admin/admin)
# - Prometheus: http://localhost:9090
# - Alertmanager: http://localhost:9093
# - Loki: http://localhost:3100
```

### Using the Custom Dashboard

The infrastructure dashboard provides:

```python
# The custom dashboard application provides:
- Container status and health
- Real-time resource usage (CPU, Memory, Network)
- Service health indicators
- Quick actions (restart, logs, stats)
- System load monitoring
```

## Configuration

### Prometheus Rules

The monitoring system includes pre-configured alerting rules:

- **Container Health**: Alerts when containers go down
- **Resource Usage**: High CPU/memory alerts
- **Service Availability**: Service-specific health checks
- **AI Metrics**: Model loading, request latency, etc.
- **Workflow Health**: n8n workflow execution metrics

### Grafana Dashboards

Dashboard files are located in `grafana-dashboards/`:

- `infrastructure-overview.json`: General infrastructure monitoring
- `ai-agents-dashboard.json`: AI-specific metrics
- `automation-monitoring-dashboard.json`: Workflow and monitoring metrics

### Alerting

Alerts are configured in `prometheus-rules/infrastructure-rules.yml` and managed by Alertmanager.

## Development

### Adding New Metrics

1. **Export Metrics**: Ensure your container exports Prometheus-compatible metrics
2. **Configure Prometheus**: Add the container to Prometheus configuration
3. **Create Dashboard**: Add new panels to existing dashboards or create new ones
4. **Set Alerts**: Add appropriate alerting rules

### Custom Dashboard

The custom Streamlit dashboard can be extended by modifying `dashboard-app/infrastructure_dashboard.py`:

```python
# Add new monitoring functions to InfrastructureMonitor class
def get_custom_metrics(self):
    # Your custom metric collection logic
    pass

# Add new visualizations to the main() function
def main():
    # Your dashboard layout and components
```

## Production Deployment

For production use, consider:

1. **Security**: Change default passwords, enable authentication
2. **Storage**: Configure external storage for metrics and logs
3. **Backup**: Set up backup strategies for monitoring data
4. **Alerting**: Configure notification channels in Alertmanager
5. **Monitoring**: Monitor the monitoring system itself

## Troubleshooting

### Common Issues

1. **Dashboard Not Loading**: Check if Docker socket is mounted properly
2. **Metrics Missing**: Verify container labels and Prometheus configuration
3. **High Resource Usage**: Adjust retention periods and scrape intervals
4. **Alerting Not Working**: Check Alertmanager configuration and routes

### Useful Commands

```bash
# Check monitoring service status
docker-compose -f monitoring-compose.yml ps

# View monitoring logs
docker-compose -f monitoring-compose.yml logs -f

# Test Prometheus connectivity
curl http://localhost:9090/api/v1/query?query=up

# Check Alertmanager
curl http://localhost:9093/api/v2/alerts
```

## Integration

The monitoring system is designed to integrate with the main infrastructure:

- **Automatic Discovery**: Containers with appropriate labels are automatically monitored
- **Centralized Logging**: All container logs are aggregated in Loki
- **Unified Dashboard**: Single view for all infrastructure components

## Performance Tuning

- **Retention**: Adjust Prometheus retention settings based on storage capacity
- **Scraping Intervals**: Optimize scrape intervals for your use case
- **Resource Limits**: Set appropriate limits for monitoring containers
- **Storage**: Use SSD storage for Prometheus and Grafana databases