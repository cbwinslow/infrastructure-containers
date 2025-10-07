FROM ubuntu:24.04

LABEL maintainer="cbwinslow" \
      description="Monitoring stack with Grafana, Loki, Netdata, Prometheus, RabbitMQ, OpenSearch"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/monitor
ENV PROMETHEUS_CONFIG_FILE=/etc/prometheus/prometheus.yml
ENV GRAFANA_CONFIG_FILE=/etc/grafana/grafana.ini

# Install base packages
RUN apt-get update && apt-get install -y \
    # Essential packages
    curl \
    wget \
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
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    # For configuration
    jq \
    yq \
    tree \
    rsync \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create non-root user
RUN groupadd -r monitor && useradd -r -g monitor -d $HOME -s /bin/bash monitor

# Install Prometheus
RUN mkdir -p /tmp/prometheus && \
    cd /tmp/prometheus && \
    wget https://github.com/prometheus/prometheus/releases/latest/download/prometheus-*.linux-amd64.tar.gz && \
    tar xvfz prometheus-*.linux-amd64.tar.gz && \
    cd prometheus-*.linux-amd64 && \
    cp prometheus /usr/local/bin/ && \
    cp promtool /usr/local/bin/ && \
    mkdir -p /etc/prometheus /var/lib/prometheus && \
    cp -r consoles /etc/prometheus && \
    cp -r console_libraries /etc/prometheus && \
    rm -rf /tmp/prometheus

# Install Grafana
RUN mkdir -p /tmp/grafana && \
    cd /tmp && \
    wget -q -O - https://packages.grafana.com/gpg.key | gpg --dearmor > /etc/apt/trusted.gpg.d/grafana.gpg && \
    echo "deb https://packages.grafana.com/oss/deb stable main" | tee -a /etc/apt/sources.list.d/grafana.list && \
    apt-get update && \
    apt-get install -y grafana && \
    rm -rf /var/lib/apt/lists/*

# Install Loki (as a binary)
RUN curl -fSL https://github.com/grafana/loki/releases/latest/download/loki-linux-amd64.zip -o /tmp/loki.zip && \
    cd /tmp && \
    unzip loki.zip && \
    chmod +x loki-linux-amd64 && \
    mv loki-linux-amd64 /usr/local/bin/loki && \
    rm /tmp/loki.zip

# Install Promtail (Loki's log shipper)
RUN curl -fSL https://github.com/grafana/loki/releases/latest/download/promtail-linux-amd64.zip -o /tmp/promtail.zip && \
    cd /tmp && \
    unzip promtail.zip && \
    chmod +x promtail-linux-amd64 && \
    mv promtail-linux-amd64 /usr/local/bin/promtail && \
    rm /tmp/promtail.zip

# Install Netdata
RUN curl -fsSL https://netdata.cloud/install.sh | bash && \
    # Clean up installation files
    rm -rf /tmp/netdata-kickstart.sh

# Install RabbitMQ server
RUN curl -fsSL https://packagecloud.io/rabbitmq/rabbitmq-server/gpgkey | gpg --dearmor -o /usr/share/keyrings/rabbitmq-archive-keyring.gpg && \
    echo "deb [signed-by=/usr/share/keyrings/rabbitmq-archive-keyring.gpg] https://packagecloud.io/rabbitmq/rabbitmq-server/ubuntu/ $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/rabbitmq.list && \
    # Install Erlang first (RabbitMQ dependency)
    apt-get update && \
    apt-get install -y erlang && \
    apt-get install -y rabbitmq-server && \
    rm -rf /var/lib/apt/lists/*

# Install OpenSearch
RUN apt-get update && \
    apt-get install -y openjdk-17-jdk && \
    mkdir -p /tmp/opensearch && cd /tmp/opensearch && \
    # Download and install OpenSearch (this is a simplified approach)
    curl -fsSL https://artifacts.opensearch.org/releases/bundle/opensearch/2.x/opensearch-2.x-linux-x64.deb -o /tmp/opensearch.deb && \
    if [ -f /tmp/opensearch.deb ]; then \
        dpkg -i /tmp/opensearch.deb; \
    else \
        echo "OpenSearch installation failed, installing basic version" && \
        echo "OpenSearch will be installed via different method"; \
    fi && \
    rm -rf /var/lib/apt/lists/* /tmp/opensearch

# Alternative OpenSearch setup using tarball if deb fails
RUN if ! command -v opensearch >/dev/null 2>&1; then \
        mkdir -p /opt/opensearch && \
        cd /tmp && \
        curl -fsSL https://artifacts.opensearch.org/releases/bundle/opensearch/2.11.0/opensearch-2.11.0-linux-x64.tar.gz -o opensearch.tar.gz && \
        tar -xzf opensearch.tar.gz -C /opt/ && \
        mv /opt/opensearch-* /opt/opensearch; \
    fi

# Create directories
RUN mkdir -p /var/lib/prometheus \
           /etc/prometheus \
           /var/lib/grafana \
           /etc/grafana \
           /etc/loki \
           /etc/promtail \
           /var/lib/netdata \
           /var/log/prometheus \
           /var/log/grafana \
           /var/log/loki \
           /home/monitor/projects

# Create default Prometheus configuration
RUN cat > /etc/prometheus/prometheus.yml << 'EOF'
global:
  scrape_interval: 15s
  evaluation_interval: 15s

rule_files:
  # - "first_rules.yml"
  # - "second_rules.yml"

scrape_configs:
  - job_name: 'prometheus'
    static_configs:
      - targets: ['localhost:9090']
  
  - job_name: 'node-exporter'
    static_configs:
      - targets: ['localhost:9100']
  
  - job_name: 'container-exporter'
    static_configs:
      - targets: ['localhost:9104']
  
  - job_name: 'blackbox-exporter'
    metrics_path: /probe
    params:
      module: [http_2xx]
    static_configs:
      - targets:
        - http://localhost:8080
        - http://localhost:3000
    relabel_configs:
      - source_labels: [__address__]
        target_label: __param_target
      - source_labels: [__param_target]
        target_label: instance
      - target_label: __address__
        replacement: localhost:9115

remote_write:
  - url: "postgresql://postgres:password@100.90.23.59:5432/prometheus_data?sslmode=disable"
    send_exemplars: true
EOF

# Create default Loki configuration
RUN cat > /etc/loki/loki-config.yaml << 'EOF'
auth_enabled: false

server:
  http_listen_port: 3100

common:
  path_prefix: /tmp/loki
  storage:
    filesystem:
      chunks_directory: /tmp/loki/chunks
      rules_directory: /tmp/loki/rules
  replication_factor: 1
  ring:
    instance_addr: 127.0.0.1
    kvstore:
      store: inmemory

schema_config:
  configs:
    - from: 2020-10-24
      store: boltdb-shipper
      object_store: filesystem
      schema: v11
      index:
        prefix: index_
        period: 24h

ruler:
  alertmanager_url: http://localhost:9093

# Uncomment the below lines to enable the Loki bigtable index store
# and to remove the boltdb-shipper index store as only one index store
# can be configured.
#
# spec:
#   bigtable:
#     project: <gcp-project-id>
#     instance: <gcp-bigtable-instance>
#   period: 24h
#   prefix: loki_index_
EOF

# Create default Promtail configuration
RUN cat > /etc/promtail/promtail-config.yaml << 'EOF'
server:
  http_listen_port: 9080
  grpc_listen_port: 0

positions:
  filename: /tmp/positions.yaml

clients:
  - url: http://localhost:3100/loki/api/v1/push

scrape_configs:
  - job_name: system
    static_configs:
    - targets:
        - localhost
      labels:
        job: varlogs
        __path__: /var/log/*log
    - targets:
        - localhost
      labels:
        job: containers
        __path__: /var/log/containers/*log
EOF

# Configure Grafana
RUN cat > /etc/grafana/grafana.ini << 'EOF'
[paths]
data = /var/lib/grafana
logs = /var/log/grafana
plugins = /var/lib/grafana/plugins
[server]
http_addr = 0.0.0.0
http_port = 3000
enable_gzip = true
[database]
type = postgres
host = 100.90.23.59:5432
name = grafana
user = grafana
password = grafana123
ssl_mode = disable
[security]
admin_user = admin
admin_password = admin
[users]
allow_sign_up = false
auto_assign_org_role = Admin
[auth.anonymous]
enabled = false
[analytics]
reporting_enabled = false
check_for_updates = false
EOF

# Configure RabbitMQ for monitoring
RUN rabbitmq-plugins enable rabbitmq_management && \
    rabbitmqctl add_user monitor_user monitor_password && \
    rabbitmqctl set_permissions -p / monitor_user ".*" ".*" ".*" && \
    rabbitmqctl set_user_tags monitor_user monitoring

# Copy configurations and entrypoint
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set up Grafana provisioning
RUN mkdir -p /etc/grafana/provisioning/datasources \
           /etc/grafana/provisioning/dashboards \
           /var/lib/grafana/dashboards

# Create datasource provisioning for Grafana
RUN cat > /etc/grafana/provisioning/datasources/datasources.yml << 'EOF'
apiVersion: 1

datasources:
  - name: Prometheus
    type: prometheus
    access: proxy
    orgId: 1
    url: http://localhost:9090
    basicAuth: false
    isDefault: true
    version: 1
    editable: false
  - name: Loki
    type: loki
    access: proxy
    orgId: 1
    url: http://localhost:3100
    basicAuth: false
    version: 1
    editable: false
  - name: PostgreSQL
    type: postgres
    access: proxy
    orgId: 1
    url: 100.90.23.59:5432
    database: monitoring
    user: grafana
    secureJsonData:
      password: grafana123
    jsonData:
      sslmode: "disable"
      postgresVersion: 1200
EOF

# Create dashboard provisioning for Grafana
RUN cat > /etc/grafana/provisioning/dashboards/default.yaml << 'EOF'
apiVersion: 1

providers:
  - name: 'default'
    orgId: 1
    folder: ''
    type: file
    disableDeletion: false
    updateIntervalSeconds: 10
    allowUiUpdates: true
    options:
      path: /var/lib/grafana/dashboards
EOF

# Add some default dashboards
RUN mkdir -p /var/lib/grafana/dashboards && \
    cat > /var/lib/grafana/dashboards/node-exporter.json << 'NODE_DASHBOARD'
{
  "dashboard": {
    "id": null,
    "title": "Node Exporter Dashboard",
    "tags": ["monitoring", "infrastructure"],
    "style": "dark",
    "timezone": "browser",
    "refresh": "30s",
    "schemaVersion": 16,
    "version": 0,
    "links": [],
    "panels": [
      {
        "id": 1,
        "title": "CPU Usage",
        "type": "graph",
        "gridPos": {"h": 8, "w": 12, "x": 0, "y": 0},
        "targets": [
          {
            "expr": "100 - (avg by(instance) (irate(node_cpu_seconds_total{mode=\"idle\"}[5m])) * 100)",
            "legendFormat": "{{instance}}"
          }
        ],
        "yAxes": [
          {
            "label": "Percentage",
            "min": 0,
            "max": 100
          }
        ]
      },
      {
        "id": 2,
        "title": "Memory Usage",
        "type": "graph",
        "gridPos": {"h": 8, "w": 12, "x": 12, "y": 0},
        "targets": [
          {
            "expr": "(node_memory_MemTotal_bytes - node_memory_MemFree_bytes) / node_memory_MemTotal_bytes * 100",
            "legendFormat": "{{instance}}"
          }
        ],
        "yAxes": [
          {
            "label": "Percentage",
            "min": 0,
            "max": 100
          }
        ]
      }
    ]
  }
}
NODE_DASHBOARD

# Expose ports
EXPOSE 3000 9090 3100 9080 15672 9200 9300

WORKDIR /home/monitor

# Use the monitor user
USER monitor

# Default command
CMD ["/bin/bash", "-c", "echo 'Monitoring Stack Container Started' && echo 'Services available: Grafana (3000), Prometheus (9090), Loki (3100), RabbitMQ (15672)' && exec bash"]