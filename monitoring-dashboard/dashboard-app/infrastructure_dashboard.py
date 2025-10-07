import streamlit as st
import requests
import pandas as pd
import plotly.express as px
import plotly.graph_objects as go
import json
import time
from datetime import datetime, timedelta
import subprocess
import os
from typing import Dict, List, Optional

st.set_page_config(
    page_title="Infrastructure Dashboard",
    page_icon="📊",
    layout="wide",
    initial_sidebar_state="expanded"
)

class InfrastructureMonitor:
    def __init__(self):
        self.prometheus_url = os.getenv("PROMETHEUS_URL", "http://localhost:9090")
        self.grafana_url = os.getenv("GRAFANA_URL", "http://localhost:3000")
        self.container_services = [
            "dev-tools", "monitoring", "automation", 
            "ai-agents", "docker-tools", "coding-agents", 
            "dashboard-tools", "llama-stack"
        ]
    
    def get_docker_stats(self) -> List[Dict]:
        """Get container statistics from Docker"""
        try:
            result = subprocess.run(
                ["docker", "stats", "--format", "{{json .}}", "--no-stream"], 
                capture_output=True, text=True
            )
            if result.returncode == 0:
                stats = []
                for line in result.stdout.strip().split('\n'):
                    if line.strip():
                        try:
                            stat = json.loads(line)
                            stats.append(stat)
                        except json.JSONDecodeError:
                            continue
                return stats
            return []
        except Exception:
            return []
    
    def get_prometheus_metrics(self, query: str) -> Optional[Dict]:
        """Query Prometheus for metrics"""
        try:
            url = f"{self.prometheus_url}/api/v1/query"
            response = requests.get(url, params={"query": query})
            if response.status_code == 200:
                return response.json()
            return None
        except Exception:
            return None
    
    def get_container_status(self) -> pd.DataFrame:
        """Get container status and resource usage"""
        stats = self.get_docker_stats()
        if not stats:
            return pd.DataFrame()
        
        # Filter for our infrastructure containers
        infra_stats = []
        for stat in stats:
            for service in self.container_services:
                if service in stat.get("Name", "") or service in stat.get("Container", ""):
                    infra_stats.append(stat)
                    break
        
        if not infra_stats:
            return pd.DataFrame()
        
        df = pd.DataFrame(infra_stats)
        # Clean up memory and CPU values
        df['MemoryPerc'] = df['MemPerc'].str.replace('%', '').astype(float)
        df['CPUPerc'] = df['CPUPerc'].str.replace('%', '').astype(float)
        
        # Extract numeric memory values
        df['MemoryMB'] = df['MemUsage'].apply(self._parse_memory)
        
        return df[['Name', 'Status', 'CPUPerc', 'MemoryPerc', 'MemoryMB']]
    
    def _parse_memory(self, mem_str: str) -> float:
        """Parse memory string to MB"""
        try:
            # Handle format like "100MiB / 1GiB" or "512MB"
            mem_part = mem_str.split('/')[0].strip()
            
            if 'MiB' in mem_part or 'MB' in mem_part:
                return float(mem_part.replace('MiB', '').replace('MB', '').strip())
            elif 'GiB' in mem_part or 'GB' in mem_part:
                gb = float(mem_part.replace('GiB', '').replace('GB', '').strip())
                return gb * 1024
            else:
                return 0.0
        except:
            return 0.0
    
    def get_system_metrics(self) -> Dict:
        """Get system-level metrics"""
        metrics = {
            'timestamp': datetime.now(),
            'containers_running': 0,
            'total_cpu_percent': 0.0,
            'total_memory_percent': 0.0,
            'total_memory_mb': 0.0
        }
        
        df = self.get_container_status()
        if not df.empty:
            metrics['containers_running'] = len(df)
            metrics['total_cpu_percent'] = df['CPUPerc'].sum()
            metrics['total_memory_percent'] = df['MemoryPerc'].sum()
            metrics['total_memory_mb'] = df['MemoryMB'].sum()
        
        return metrics
    
    def get_service_health(self) -> Dict:
        """Check health of key services"""
        services = {}
        
        for service in self.container_services:
            # Check if service is running
            try:
                result = subprocess.run(
                    ["docker", "ps", "--filter", f"name={service}", "--format", "table {{.Names}}\t{{.Status}}"],
                    capture_output=True, text=True
                )
                if service in result.stdout:
                    services[service] = "running"
                else:
                    services[service] = "stopped"
            except:
                services[service] = "unknown"
        
        return services

def main():
    st.title("📊 Infrastructure Monitoring Dashboard")
    
    monitor = InfrastructureMonitor()
    
    # Sidebar with refresh control
    st.sidebar.header("Controls")
    refresh_interval = st.sidebar.slider("Refresh Interval (seconds)", 5, 60, 30)
    auto_refresh = st.sidebar.checkbox("Auto Refresh", value=True)
    
    if auto_refresh:
        time.sleep(refresh_interval)
        st.rerun()
    
    # Main metrics row
    col1, col2, col3, col4 = st.columns(4)
    
    system_metrics = monitor.get_system_metrics()
    
    with col1:
        st.metric(
            label="Containers Running",
            value=system_metrics.get('containers_running', 0)
        )
    
    with col2:
        st.metric(
            label="Total CPU %",
            value=f"{system_metrics.get('total_cpu_percent', 0):.1f}"
        )
    
    with col3:
        st.metric(
            label="Total Memory %",
            value=f"{system_metrics.get('total_memory_percent', 0):.1f}"
        )
    
    with col4:
        st.metric(
            label="Total Memory (MB)",
            value=f"{system_metrics.get('total_memory_mb', 0):.0f}"
        )
    
    # Container status table
    st.header("Container Status")
    container_df = monitor.get_container_status()
    
    if not container_df.empty:
        st.dataframe(container_df, use_container_width=True)
        
        # Charts
        col1, col2 = st.columns(2)
        
        with col1:
            if 'CPUPerc' in container_df.columns:
                fig_cpu = px.bar(
                    container_df, 
                    x='Name', 
                    y='CPUPerc',
                    title="CPU Usage by Container",
                    color='CPUPerc',
                    color_continuous_scale='Reds'
                )
                st.plotly_chart(fig_cpu, use_container_width=True)
        
        with col2:
            if 'MemoryPerc' in container_df.columns:
                fig_mem = px.bar(
                    container_df, 
                    x='Name', 
                    y='MemoryPerc',
                    title="Memory Usage % by Container",
                    color='MemoryPerc',
                    color_continuous_scale='Blues'
                )
                st.plotly_chart(fig_mem, use_container_width=True)
    else:
        st.warning("No container statistics available. Make sure Docker is running and containers are started.")
    
    # Service health
    st.header("Service Health")
    service_health = monitor.get_service_health()
    
    # Create health grid
    cols = st.columns(4)
    for i, (service, status) in enumerate(service_health.items()):
        with cols[i % 4]:
            color = "green" if status == "running" else "red" if status == "stopped" else "orange"
            status_icon = "🟢" if status == "running" else "🔴" if status == "stopped" else "🟡"
            st.markdown(f"**{status_icon} {service}**")
            st.markdown(f"<span style='color:{color}'>{status}</span>", unsafe_allow_html=True)
    
    # Resource trends (if Prometheus is available)
    st.header("Resource Trends")
    if st.button("Refresh Metrics"):
        with st.spinner("Loading metrics..."):
            # This would integrate with Prometheus when available
            st.info("Connect to Prometheus for detailed metrics trends")
    
    # Quick actions
    st.header("Quick Actions")
    col1, col2, col3, col4 = st.columns(4)
    
    with col1:
        if st.button("🔄 Restart All"):
            with st.spinner("Restarting all containers..."):
                os.system("cd /home/cbwinslow/Projects/Infrastructure/containers && docker-compose restart")
            st.success("All containers restarted!")
    
    with col2:
        if st.button("📊 Show Docker Stats"):
            stats = monitor.get_docker_stats()
            if stats:
                st.json(stats[:5])  # Show first 5 results
    
    with col3:
        if st.button("📋 Container List"):
            result = subprocess.run(["docker", "ps", "--format", "table {{.Names}}\t{{.Image}}\t{{.Status}}"], 
                                  capture_output=True, text=True)
            st.code(result.stdout)
    
    with col4:
        if st.button("⚙️ System Info"):
            result = subprocess.run(["docker", "info"], capture_output=True, text=True)
            st.text_area("Docker Info", result.stdout[:500] + "..." if len(result.stdout) > 500 else result.stdout, height=200)

if __name__ == "__main__":
    main()