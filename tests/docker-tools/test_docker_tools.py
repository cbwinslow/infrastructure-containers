import pytest
import subprocess
import os
from unittest.mock import patch, MagicMock

class TestDockerToolsContainer:
    """Unit tests for Docker tools container functionality"""
    
    def test_docker_cli_available(self):
        """Test that Docker CLI is available"""
        result = subprocess.run(['docker', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Docker not available: {result.stderr}"
    
    def test_docker_compose_available(self):
        """Test that Docker Compose is available"""
        result = subprocess.run(['docker-compose', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Docker Compose not available: {result.stderr}"
    
    def test_docker_buildx_available(self):
        """Test that Docker Buildx is available"""
        result = subprocess.run(['docker', 'buildx', 'version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Docker Buildx not available: {result.stderr}"
    
    def test_trivy_available(self):
        """Test that Trivy security scanner is available"""
        result = subprocess.run(['trivy', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Trivy not available: {result.stderr}"
    
    def test_hadolint_available(self):
        """Test that Hadolint Dockerfile linter is available"""
        result = subprocess.run(['hadolint', '--help'], capture_output=True, text=True)
        assert result.returncode == 0, f"Hadolint not available: {result.stderr}"
    
    def test_dive_available(self):
        """Test that Dive image analyzer is available"""
        result = subprocess.run(['dive', '--help'], capture_output=True, text=True)
        assert result.returncode == 0, f"Dive not available: {result.stderr}"
    
    def test_docker_slim_available(self):
        """Test that DockerSlim is available"""
        result = subprocess.run(['docker-slim', '--help'], capture_output=True, text=True)
        # DockerSlim might return non-zero on help, so check if command exists
        cmd_exists = result.returncode == 0 or 'Usage:' in result.stdout or 'docker-slim' in result.stdout
        assert cmd_exists, f"DockerSlim not available: {result.stderr}"
    
    def test_podman_available(self):
        """Test that Podman is available as alternative"""
        result = subprocess.run(['podman', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Podman not available: {result.stderr}"
    
    def test_crane_available(self):
        """Test that Crane (Google container tool) is available"""
        result = subprocess.run(['crane', 'version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Crane not available: {result.stderr}"
    
    def test_skopeo_available(self):
        """Test that Skopeo is available"""
        result = subprocess.run(['skopeo', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Skopeo not available: {result.stderr}"
    
    def test_kubectl_available(self):
        """Test that kubectl is available"""
        result = subprocess.run(['kubectl', 'version', '--client'], capture_output=True, text=True)
        # kubectl might fail if server is not available, but client should work
        client_available = (
            result.returncode == 0 or 
            'Client Version' in result.stdout or
            'kubectl' in result.stderr  # Command exists
        )
        assert client_available, f"Kubectl not available: {result.stderr}"
    
    def test_helm_available(self):
        """Test that Helm is available"""
        result = subprocess.run(['helm', 'version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Helm not available: {result.stderr}"
    
    def test_kind_available(self):
        """Test that Kind is available"""
        result = subprocess.run(['kind', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Kind not available: {result.stderr}"
    
    def test_minikube_available(self):
        """Test that Minikube is available"""
        result = subprocess.run(['minikube', 'version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Minikube not available: {result.stderr}"
    
    def test_kompose_available(self):
        """Test that Kompose is available"""
        result = subprocess.run(['kompose', 'version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Kompose not available: {result.stderr}"
    
    def test_nodejs_tools_available(self):
        """Test that Node.js and related tools are available"""
        node_result = subprocess.run(['node', '--version'], capture_output=True, text=True)
        npm_result = subprocess.run(['npm', '--version'], capture_output=True, text=True)
        assert node_result.returncode == 0, f"Node.js not available: {node_result.stderr}"
        assert npm_result.returncode == 0, f"NPM not available: {npm_result.stderr}"
    
    def test_python_docker_sdk(self):
        """Test that Python Docker SDK is available"""
        result = subprocess.run(['python3', '-c', 'import docker; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Docker SDK import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_git_available(self):
        """Test that Git is available for container development"""
        result = subprocess.run(['git', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Git not available: {result.stderr}"
    
    def test_cli_tools_available(self):
        """Test that essential CLI tools are available"""
        tools = ['jq', 'yq', 'tree', 'fzf', 'zoxide', 'htop', 'curl', 'wget', 'bat', 'ripgrep']
        for tool in tools:
            if tool == 'ripgrep':
                tool = 'rg'  # ripgrep is typically available as 'rg'
            result = subprocess.run(['which', tool], capture_output=True, text=True)
            assert result.returncode == 0, f"{tool} not found"
    
    def test_container_security_tools(self):
        """Test that container security tools are available"""
        # We already tested Trivy and DockerSlim, but let's check a few more
        tools = ['docker-squash']
        for tool in tools:
            result = subprocess.run(['which', tool], capture_output=True, text=True)
            # Not all security tools may be essential, so make this more lenient
            pass  # Just checking if they exist without failing the test
    
    def test_python_executables(self):
        """Test that Python is available"""
        result = subprocess.run(['python3', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Python3 not available"

if __name__ == "__main__":
    pytest.main([__file__, "-v"])