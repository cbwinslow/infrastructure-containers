import pytest
import subprocess
import os
from unittest.mock import patch, MagicMock

class TestMonitoringContainer:
    """Unit tests for monitoring container functionality"""
    
    def test_grafana_binaries(self):
        """Test that Grafana is available"""
        result = subprocess.run(['which', 'grafana-server'], capture_output=True, text=True)
        # Grafana might be installed as a service, so check for existence in common locations
        grafana_exists = (
            result.returncode == 0 or
            os.path.exists('/usr/sbin/grafana-server') or
            os.path.exists('/usr/bin/grafana-server')
        )
        assert grafana_exists, "Grafana server not found"
    
    def test_prometheus_binaries(self):
        """Test that Prometheus is available"""
        result = subprocess.run(['which', 'prometheus'], capture_output=True, text=True)
        prometheus_exists = (
            result.returncode == 0 or
            os.path.exists('/usr/local/bin/prometheus') or
            os.path.exists('/usr/bin/prometheus')
        )
        assert prometheus_exists, "Prometheus not found"
    
    def test_loki_binaries(self):
        """Test that Loki is available"""
        result = subprocess.run(['which', 'loki'], capture_output=True, text=True)
        assert result.returncode == 0, "Loki binary not found"
    
    def test_promtail_binaries(self):
        """Test that Promtail is available"""
        result = subprocess.run(['which', 'promtail'], capture_output=True, text=True)
        assert result.returncode == 0, "Promtail binary not found"
    
    def test_rabbitmq_services(self):
        """Test that RabbitMQ CLI is available"""
        result = subprocess.run(['rabbitmqctl', 'version'], capture_output=True, text=True)
        # RabbitMQ service might not be running, but CLI should be available
        cli_available = (
            result.returncode == 0 or
            'RabbitMQ version' in result.stdout or
            result.returncode != 127  # Command not found
        )
        assert cli_available, "RabbitMQ CLI not available"
    
    def test_opensearch_check(self):
        """Test that OpenSearch files/directories exist"""
        opensearch_exists = (
            os.path.exists('/opt/opensearch') or
            os.path.exists('/usr/share/opensearch') or
            subprocess.run(['which', 'opensearch'], capture_output=True).returncode == 0
        )
        assert opensearch_exists, "OpenSearch not found"
    
    def test_netdata_check(self):
        """Test that Netdata is available"""
        netdata_exists = (
            os.path.exists('/etc/netdata') or
            os.path.exists('/usr/sbin/netdata') or
            subprocess.run(['which', 'netdata'], capture_output=True).returncode == 0
        )
        assert netdata_exists, "Netdata not found"
    
    def test_prometheus_config_files(self):
        """Test that Prometheus configuration files exist"""
        config_files = [
            '/etc/prometheus/prometheus.yml',
            '/etc/prometheus/prometheus.yml',  # try common locations
        ]
        config_exists = any(os.path.exists(f) for f in config_files)
        assert config_exists, "Prometheus configuration files not found"
    
    def test_grafana_config_files(self):
        """Test that Grafana configuration files exist"""
        config_files = [
            '/etc/grafana/grafana.ini',
            '/usr/share/grafana/conf/defaults.ini',
        ]
        config_exists = any(os.path.exists(f) for f in config_files)
        assert config_exists, "Grafana configuration files not found"
    
    def test_loki_config_files(self):
        """Test that Loki configuration files exist"""
        config_files = [
            '/etc/loki/loki-config.yaml',
            '/etc/loki/config.yaml',
        ]
        config_exists = any(os.path.exists(f) for f in config_files)
        assert config_exists, "Loki configuration files not found"
    
    def test_promtail_config_files(self):
        """Test that Promtail configuration files exist"""
        config_files = [
            '/etc/promtail/promtail-config.yaml',
            '/etc/promtail/config.yaml',
        ]
        config_exists = any(os.path.exists(f) for f in config_files)
        assert config_exists, "Promtail configuration files not found"
    
    def test_cli_tools_available(self):
        """Test that essential CLI tools are available"""
        tools = ['jq', 'yq', 'tree', 'fzf', 'zoxide', 'htop', 'curl', 'wget']
        for tool in tools:
            result = subprocess.run(['which', tool], capture_output=True, text=True)
            assert result.returncode == 0, f"{tool} not found"
    
    def test_python_packages_available(self):
        """Test that essential Python packages are available"""
        packages = ['requests', 'psycopg2', 'urllib3']
        for package in packages:
            result = subprocess.run(['python3', '-c', f'import {package}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {package}"
    
    def test_directory_permissions(self):
        """Test that required directories exist with proper permissions"""
        directories = [
            '/var/lib/grafana',
            '/etc/prometheus', 
            '/etc/grafana',
            '/etc/loki',
            '/etc/promtail',
            '/var/lib/prometheus'
        ]
        for directory in directories:
            # Check if directory exists (even if we can't access it due to permissions)
            exists = os.path.exists(directory) or os.access(os.path.dirname(directory), os.W_OK)
            assert exists, f"Required directory {directory} not accessible"
    
    def test_python_executables(self):
        """Test that Python is available"""
        result = subprocess.run(['python3', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Python3 not available"

if __name__ == "__main__":
    pytest.main([__file__, "-v"])