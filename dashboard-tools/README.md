# Dashboard Tools Container

## Overview

The Dashboard Tools container includes multiple dashboard frameworks and visualization libraries for creating interactive dashboards and data visualization applications.

## Included Dashboard Frameworks

### 1. Streamlit
- **Purpose**: Python web apps made easy
- **Features**: Rapid prototyping, built-in caching, interactive widgets
- **Use Cases**: Data science dashboards, ML model interfaces, data exploration
- **Port**: 8501 (default)

### 2. Dash by Plotly
- **Purpose**: Analytical web applications
- **Features**: Reactive UI, callback system, enterprise-ready
- **Use Cases**: Business dashboards, real-time monitoring, analytics
- **Port**: 8050 (default)

### 3. Flask
- **Purpose**: Lightweight web framework for custom dashboards
- **Features**: Flexibility, extensive ecosystem, easy deployment
- **Use Cases**: Custom web applications, API backends, lightweight dashboards
- **Port**: 5000 (default)

### 4. Gradio
- **Purpose**: Machine learning model interfaces
- **Features**: Auto-generated UI, model sharing, easy deployment
- **Use Cases**: ML model demos, API testing, rapid prototyping
- **Port**: 7860 (default)

### 5. Bokeh
- **Purpose**: Interactive visualizations and dashboards
- **Features**: Statistical graphics, interactive plots, web-ready
- **Use Cases**: Scientific visualization, complex charts, web apps
- **Port**: 5006 (default)

### 6. Apache Superset
- **Purpose**: Enterprise analytics platform
- **Features**: SQL editor, charting, dashboarding, data exploration
- **Use Cases**: Business intelligence, data exploration, enterprise reporting
- **Port**: 8088 (default)

## Visualization Libraries

### 1. Plotly
- **Features**: Interactive, publication-quality graphs
- **Support**: 40+ chart types, 3D plots, animations
- **Integration**: Works with Dash, Streamlit, Jupyter

### 2. Matplotlib/Seaborn
- **Features**: Statistical data visualization
- **Support**: Static, animated, interactive plots
- **Integration**: Core Python visualization

### 3. Pandas Integration
- **Features**: Data manipulation and analysis
- **Support**: Data frames, statistical analysis, data cleaning
- **Integration**: Works with all dashboard frameworks

### 4. Geospatial Visualization
- **Folium**: Interactive maps
- **Geopandas**: Geospatial data
- **Contextily**: Basemaps for geospatial data

## Usage Examples

### Basic Usage
```bash
# Run the container
docker run -it dashboard-tools

# Or with volume mounting for persistent work
docker run -it -v $(pwd)/dashboards:/home/dashboard/dashboards dashboard-tools

# With port access for web interfaces
docker run -it -p 8501:8501 -p 8050:8050 -p 5000:5000 dashboard-tools
```

### Using Streamlit
```bash
# Run a Streamlit app
streamlit run my_dashboard.py

# Run with custom port
streamlit run my_dashboard.py --server.port 8080

# Use built-in sample
streamlit run $HOME/templates/streamlit/basic_dashboard.py
```

### Using Dash
```bash
# Run a Dash app
python my_dash_app.py

# Or use the development server
python my_dash_app.py --debug

# Use built-in sample
python $HOME/templates/dash/basic_dashboard.py
```

### Using Flask
```bash
# Run a Flask app
python my_flask_app.py

# Or with gunicorn for production
gunicorn my_flask_app:app -b 0.0.0.0:5000

# Use built-in sample
python $HOME/templates/flask/basic_dashboard.py
```

### Using Gradio
```bash
# Create a simple interface
python -c "
import gradio as gr
gr.Interface(lambda x: x, 'text', 'text').launch(share=True)
"

# Run a more complex app
python my_gradio_app.py
```

## Dashboard Templates

### Streamlit Templates
```python
# Basic template
import streamlit as st
import pandas as pd
import plotly.express as px

st.title("My Dashboard")
df = pd.read_csv("data.csv")
fig = px.line(df, x="date", y="value")
st.plotly_chart(fig)
```

### Dash Templates
```python
# Basic template
import dash
from dash import dcc, html
import plotly.express as px

app = dash.Dash(__name__)
# Dashboard code here
app.run_server()
```

### Flask Templates
```python
# Basic template
from flask import Flask, render_template
import plotly.graph_objs as go

app = Flask(__name__)
# Dashboard code here
app.run()
```

## Configuration

### Environment Variables
```bash
# Dashboard settings
export STREAMLIT_SERVER_PORT=8501
export DASH_PORT=8050
export FLASK_PORT=5000

# Database connections
export DATABASE_URL=postgresql://user:pass@host:port/dbname
export REDIS_URL=redis://localhost:6379/0

# Dashboard options
export DASHBOARD_THEME=dark
export DASHBOARD_REFRESH_INTERVAL=30
```

### Volume Mounts
```yaml
volumes:
  - ./dashboards:/home/dashboard/dashboards    # For dashboard code
  - ./data-sources:/home/dashboard/data-sources # For data files
  - ./reports:/home/dashboard/reports          # For generated reports
  - ./templates:/home/dashboard/templates      # For templates
  - ./logs:/home/dashboard/logs                # For logs
```

### Sample Data Sources
The container includes clients for:
- PostgreSQL (`psql` command)
- MySQL (`mysql` command)
- SQLite (`sqlite3` command)
- CSV files
- JSON data
- REST APIs
- Database connectors for Python

## Advanced Features

### Real-time Dashboards
```python
# Streamlit real-time example
import streamlit as st
import time
import random

placeholder = st.empty()

while True:
    with placeholder.container():
        st.metric("Current Value", random.random() * 100)
        time.sleep(1)
```

### Multi-page Dashboards
```python
# Streamlit multi-page
# Save as pages/page1.py, pages/page2.py
import streamlit as st

st.title("Page 1")
st.write("This is page 1")
```

### Dashboard Theming
```python
# Streamlit theming
st.set_page_config(
    page_title="My Dashboard",
    page_icon="📊",
    layout="wide",
    initial_sidebar_state="expanded"
)
```

### Deployment Ready Dashboards
```bash
# Production deployment with gunicorn
gunicorn --workers 4 --bind 0.0.0.0:8000 my_dashboard:app

# Or with uvicorn for FastAPI dashboards
uvicorn my_dashboard:app --host 0.0.0.0 --port 8000
```

## Testing

### Verify Installation
```bash
# Run test script
docker run --rm dashboard-tools /home/dashboard/test_dashboard_tools.py

# Or test specific frameworks
docker run --rm dashboard-tools python3 -c "import streamlit; print('Streamlit OK')"
docker run --rm dashboard-tools python3 -c "import dash; print('Dash OK')"
docker run --rm dashboard-tools python3 -c "import flask; print('Flask OK')"
```

### Interactive Testing
```bash
# Start container interactively
docker run -it dashboard-tools bash

# Test dashboard frameworks
docker run -it dashboard-tools streamlit hello
docker run -it dashboard-tools python3 -c "
import pandas as pd
import plotly.express as px
df = pd.DataFrame({'x': [1,2,3], 'y': [1,4,2]})
print('Data visualization ready')
"
```

## Integration with Other Containers

### With Development Tools
- Share data and models
- Use Ollama for AI-powered dashboards
- Access code-server for dashboard development

### With Monitoring
- Create custom Grafana panels
- Build monitoring dashboards
- Integrate with Prometheus data

### With Automation
- n8n triggers for dashboard updates
- Automated dashboard generation
- Scheduled report generation

## Best Practices

### Security
- Validate all user inputs
- Use environment variables for secrets
- Regular security updates
- Proper authentication for dashboards

### Performance
- Optimize data queries
- Use caching mechanisms
- Minimize data transfer
- Implement lazy loading

### Development
- Version control for dashboards
- Modular code organization
- Comprehensive testing
- Documentation and examples

## Docker Compose Examples

### Development Setup
```yaml
version: '3.8'

services:
  dashboard-tools:
    build: ./dashboard-tools
    ports:
      - "8501:8501"  # Streamlit
      - "8050:8050"  # Dash
      - "5000:5000"  # Flask
    volumes:
      - ./dashboards:/home/dashboard/dashboards
      - ./data:/home/dashboard/data-sources
    environment:
      - STREAMLIT_SERVER_PORT=8501
      - DASH_DEBUG=true
    command: bash
```

### Production Deployment
```yaml
version: '3.8'

services:
  dashboard-app:
    build: ./dashboard-tools
    ports:
      - "80:8501"
    volumes:
      - ./app:/home/dashboard/app
      - ./data:/home/dashboard/data-sources
    environment:
      - STREAMLIT_SERVER_HEADLESS=true
      - STREAMLIT_SERVER_ENABLE_CORS=false
    command: streamlit run /home/dashboard/app/main.py --server.port 8501 --server.address 0.0.0.0
```

## Dashboard Examples

### Business Intelligence Dashboard
```python
# bi_dashboard.py
import streamlit as st
import pandas as pd
import plotly.express as px

st.title("📊 Business Intelligence Dashboard")

# Load data
@st.cache_data
def load_data():
    # Load your business data here
    return pd.DataFrame({
        'Date': pd.date_range('2023-01-01', periods=100),
        'Revenue': [1000 + i * 10 + (i % 7) * 100 for i in range(100)],
        'Region': ['North', 'South', 'East', 'West'] * 25
    })

df = load_data()

# Create interactive charts
col1, col2 = st.columns(2)

with col1:
    fig1 = px.line(df, x='Date', y='Revenue', title='Revenue Trend')
    st.plotly_chart(fig1, use_container_width=True)

with col2:
    fig2 = px.bar(df.groupby('Region').sum().reset_index(), 
                  x='Region', y='Revenue', title='Revenue by Region')
    st.plotly_chart(fig2, use_container_width=True)

# Add filters
st.sidebar.header("Filters")
region_filter = st.sidebar.multiselect("Select Regions", df['Region'].unique())
```

### Real-time Monitoring Dashboard
```python
# monitoring_dashboard.py
import streamlit as st
import time
import random
import pandas as pd
import plotly.graph_objects as go

st.title("📈 Real-time Monitoring Dashboard")

# Create placeholders
metric1 = st.empty()
metric2 = st.empty()
chart = st.empty()

# Real-time updates
for i in range(1000):
    with metric1:
        st.metric("Current Load", f"{random.randint(1, 100)}%", 
                 f"{random.choice(['+', '-'])}{random.randint(1, 5)}%")
    
    with metric2:
        st.metric("Active Users", f"{random.randint(100, 1000)}", 
                 f"{random.choice(['+', '-'])}{random.randint(1, 10)}")
    
    with chart:
        # Create real-time chart
        df = pd.DataFrame({
            'Time': range(max(0, i-20), i+1),
            'Value': [random.random() * 100 for _ in range(min(i+1, 21))]
        })
        fig = go.Figure(data=go.Scatter(x=df['Time'], y=df['Value'], mode='lines'))
        fig.update_layout(title="Real-time Data", height=400)
        st.plotly_chart(fig, use_container_width=True)
    
    time.sleep(1)
```

### Machine Learning Model Dashboard
```python
# ml_dashboard.py
import streamlit as st
import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LinearRegression
import plotly.express as px

st.title("🤖 ML Model Dashboard")

# Sample data generation
@st.cache_data
def generate_sample_data():
    X = np.random.randn(100, 3)
    y = X[:, 0] * 2 + X[:, 1] * -1 + X[:, 2] * 0.5 + np.random.randn(100) * 0.1
    return pd.DataFrame({'feature1': X[:, 0], 'feature2': X[:, 1], 'feature3': X[:, 2], 'target': y})

df = generate_sample_data()

# Model training
if st.button("Train Model"):
    X = df[['feature1', 'feature2', 'feature3']]
    y = df['target']
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)
    
    model = LinearRegression()
    model.fit(X_train, y_train)
    
    # Predictions
    y_pred = model.predict(X_test)
    
    # Display results
    col1, col2 = st.columns(2)
    with col1:
        st.write("Model Coefficients:", model.coef_)
        st.write("Model Intercept:", model.intercept_)
    
    with col2:
        # Create prediction vs actual plot
        comparison_df = pd.DataFrame({'Actual': y_test, 'Predicted': y_pred})
        fig = px.scatter(comparison_df, x='Actual', y='Predicted', title='Prediction vs Actual')
        st.plotly_chart(fig, use_container_width=True)
```

## Troubleshooting

### Common Issues
1. **Port conflicts**: Check if ports are already in use
2. **Memory issues**: Large datasets may require memory optimization
3. **Database connections**: Verify connection strings and credentials
4. **Caching problems**: Clear Streamlit cache when needed

### Debugging Commands
```bash
# Check container logs
docker logs dashboard-tools-container

# Test dashboard connectivity
docker run -it dashboard-tools streamlit run $HOME/templates/streamlit/basic_dashboard.py --server.headless=true --server.port=8501

# Check installed packages
docker run dashboard-tools pip list | grep -E "(streamlit|dash|plotly|flask)"

# Run with debug mode
docker run -it -e STREAMLIT_SERVER_LOG_LEVEL=debug dashboard-tools streamlit run app.py
```

This container provides a comprehensive environment for creating interactive dashboards and data visualization applications using multiple frameworks and technologies.