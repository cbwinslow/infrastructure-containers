#!/bin/bash
set -e

echo "Starting Monitoring Stack Container..."

# Check if required services are available
if command -v prometheus >/dev/null 2>&1; then
    echo "Prometheus is available. Run 'prometheus --config.file=/etc/prometheus/prometheus.yml' to start."
fi

if command -v grafana-server >/dev/null 2>&1; then
    echo "Grafana is available. Run 'grafana-server' to start."
fi

if command -v loki >/dev/null 2>&1; then
    echo "Loki is available. Run 'loki -config.file=/etc/loki/loki-config.yaml' to start."
fi

if command -v promtail >/dev/null 2>&1; then
    echo "Promtail is available. Run 'promtail -config.file=/etc/promtail/promtail-config.yaml' to start."
fi

if command -v rabbitmq-server >/dev/null 2>&1; then
    echo "RabbitMQ is available. Run 'rabbitmq-server' in background or use systemctl."
fi

if [ -d "/opt/opensearch" ]; then
    echo "OpenSearch is available. Run from /opt/opensearch/bin/opensearch"
fi

# Allow the container to run with custom commands
exec "$@"