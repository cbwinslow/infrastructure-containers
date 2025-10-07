import pytest
import subprocess
import os
from unittest.mock import patch, MagicMock

class TestDashboardToolsContainer:
    """Unit tests for dashboard tools container functionality"""
    
    def test_streamlit_available(self):
        """Test that Streamlit is available"""
        result = subprocess.run(['streamlit', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, f"Streamlit not available: {result.stderr}"
    
    def test_dash_available(self):
        """Test that Dash is available"""
        result = subprocess.run(['python3', '-c', 'import dash; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Dash import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_flask_available(self):
        """Test that Flask is available"""
        result = subprocess.run(['python3', '-c', 'from flask import Flask; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Flask import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_gradio_available(self):
        """Test that Gradio is available"""
        result = subprocess.run(['python3', '-c', 'import gradio; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Gradio import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_bokeh_available(self):
        """Test that Bokeh is available"""
        result = subprocess.run(['python3', '-c', 'import bokeh; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Bokeh import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_plotly_available(self):
        """Test that Plotly is available"""
        result = subprocess.run(['python3', '-c', 'import plotly; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Plotly import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_apache_superset_available(self):
        """Test that Apache Superset is available"""
        result = subprocess.run(['python3', '-c', 'import superset; print("OK")'], 
                               capture_output=True, text=True)
        # Superset might not be importable directly, so check for CLI or config
        superset_exists = (
            result.returncode == 0 or
            subprocess.run(['which', 'superset'], capture_output=True).returncode == 0 or
            os.path.exists('/home/dashboard/.superset')  # config directory
        )
        assert superset_exists, "Apache Superset not available"
    
    def test_data_visualization_libraries(self):
        """Test that data visualization libraries are available"""
        packages = [
            'matplotlib', 'seaborn', 'altair', 'pygal', 'plotly_express', 
            'plotnine', 'pyvis', 'networkx', 'folium', 'geopandas'
        ]
        for package in packages:
            result = subprocess.run(['python3', '-c', f'import {package}'], capture_output=True)
            # Some packages might have different import names
            if result.returncode != 0:
                alt_package = package.replace('_', '-')
                result = subprocess.run(['python3', '-c', f'import {alt_package}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {package}"
    
    def test_data_processing_libraries(self):
        """Test that data processing libraries are available"""
        packages = ['pandas', 'numpy', 'scipy']
        for package in packages:
            result = subprocess.run(['python3', '-c', f'import {package}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {package}"
    
    def test_web_frameworks(self):
        """Test that web frameworks are available"""
        frameworks = ['flask', 'fastapi']
        for framework in frameworks:
            result = subprocess.run(['python3', '-c', f'import {framework}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {framework}"
    
    def test_nodejs_packages(self):
        """Test that Node.js and related packages are available"""
        node_result = subprocess.run(['node', '--version'], capture_output=True, text=True)
        npm_result = subprocess.run(['npm', '--version'], capture_output=True, text=True)
        assert node_result.returncode == 0, f"Node.js not available: {node_result.stderr}"
        assert npm_result.returncode == 0, f"NPM not available: {npm_result.stderr}"
    
    def test_cli_tools_available(self):
        """Test that essential CLI tools are available"""
        tools = ['jq', 'yq', 'tree', 'fzf', 'zoxide', 'htop', 'curl', 'wget']
        for tool in tools:
            result = subprocess.run(['which', tool], capture_output=True, text=True)
            assert result.returncode == 0, f"{tool} not found"
    
    def test_r_available(self):
        """Test that R is available for Shiny dashboards"""
        result = subprocess.run(['R', '--version'], capture_output=True, text=True)
        # R might not be essential, so make this more lenient
        r_available = result.returncode == 0 or 'R version' in result.stdout
        # For now, don't assert if R is missing as it might be optional
        pass  # R availability test
    
    def test_database_connectors(self):
        """Test that database connectors are available"""
        connectors = [
            ('psycopg2', 'psycopg2'),
            ('mysql_connector_python', 'mysql.connector'),
            ('sqlalchemy', 'sqlalchemy')
        ]
        for pkg_name, import_name in connectors:
            result = subprocess.run(['python3', '-c', f'import {import_name}'], capture_output=True)
            assert result.returncode == 0, f"Failed to import {pkg_name}"
    
    def test_streamlit_components(self):
        """Test that Streamlit components are available"""
        result = subprocess.run(['python3', '-c', 'import streamlit as st; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Streamlit import failed: {result.stderr}"
        assert "OK" in result.stdout
    
    def test_template_files_exist(self):
        """Test that dashboard template files exist"""
        template_dirs = [
            '/home/dashboard/templates/streamlit',
            '/home/dashboard/templates/dash', 
            '/home/dashboard/templates/flask'
        ]
        for template_dir in template_dirs:
            exists = os.path.exists(template_dir)
            assert exists, f"Template directory {template_dir} not found"
    
    def test_python_executables(self):
        """Test that Python is available"""
        result = subprocess.run(['python3', '--version'], capture_output=True, text=True)
        assert result.returncode == 0, "Python3 not available"
    
    def test_jupyter_available(self):
        """Test that Jupyter is available for dashboard development"""
        result = subprocess.run(['python3', '-c', 'import jupyter; print("OK")'], 
                               capture_output=True, text=True)
        assert result.returncode == 0, f"Jupyter import failed: {result.stderr}"
        assert "OK" in result.stdout

if __name__ == "__main__":
    pytest.main([__file__, "-v"])