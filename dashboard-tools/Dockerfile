FROM ubuntu:24.04

LABEL maintainer="cbwinslow" \
      description="Dashboard tools container with multiple dashboard frameworks and visualization tools"

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV HOME=/home/dashboard
ENV PATH=$HOME/.local/bin:$PATH
ENV NODE_ENV=production

# Create non-root user
RUN groupadd -r dashboard && useradd -r -g dashboard -d $HOME -s /bin/bash dashboard

# Install system dependencies
RUN apt-get update && apt-get install -y \
    # Essential packages
    curl \
    wget \
    git \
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
    # For Node.js and development
    nodejs \
    npm \
    build-essential \
    g++ \
    gcc \
    make \
    pkg-config \
    # For Python development
    python3 \
    python3-pip \
    python3-venv \
    python3-dev \
    # For Go development
    golang-go \
    # Network tools
    iputils-ping \
    net-tools \
    dnsutils \
    # For configuration and processing
    jq \
    yq \
    tree \
    rsync \
    # For various dashboard tools
    libxml2-dev \
    libxslt1-dev \
    libffi-dev \
    libssl-dev \
    libjpeg-dev \
    zlib1g-dev \
    # For database clients
    postgresql-client \
    mysql-client \
    sqlite3 \
    && rm -rf /var/lib/apt/lists/*

# Create locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create directories
RUN mkdir -p $HOME/.config \
           $HOME/dashboards \
           $HOME/data-sources \
           $HOME/reports \
           $HOME/templates \
           $HOME/logs \
           $HOME/nginx/conf.d

# Install Node.js packages for dashboard tools
RUN npm install -g \
    # Package managers
    npm@latest \
    npx \
    yarn \
    pnpm \
    # Dashboard frameworks
    @grafbase/cli \
    # React-based dashboard tools
    create-react-app \
    # Static site generators
    @11ty/eleventy \
    # CLI dashboard tools
    nodemon \
    pm2 \
    serve \
    http-server \
    # For dashboard development
    webpack \
    vite \
    parcel \
    # Charting libraries CLI
    chart.js-cli \
    # For monitoring dashboards
    @pm2/io \
    && npm cache clean --force

# Install Python packages for dashboard tools
RUN pip3 install \
    # Web frameworks
    flask \
    fastapi \
    streamlit \
    gradio \
    dash \
    # Data processing
    pandas \
    numpy \
    scipy \
    # Charting and visualization
    plotly \
    matplotlib \
    seaborn \
    bokeh \
    altair \
    # Database connectors
    psycopg2-binary \
    mysql-connector-python \
    sqlalchemy \
    # Configuration
    python-dotenv \
    pyyaml \
    toml \
    # API clients for data sources
    requests \
    httpx \
    aiohttp \
    # For dashboard automation
    jupyter \
    jupyterlab \
    nbformat \
    # For data processing
    openpyxl \
    xlrd \
    beautifulsoup4 \
    lxml \
    # For reporting
    weasyprint \
    reportlab \
    # For dashboard deployment
    gunicorn \
    uvicorn \
    # For automation
    schedule \
    # For data caching
    diskcache \
    # For testing dashboards
    pytest \
    pytest-asyncio \
    && rm -rf ~/.cache/pip

# Install specific dashboard tools

# 1. Streamlit - Python dashboard framework
RUN pip3 install streamlit

# 2. Gradio - For machine learning demos and dashboards
RUN pip3 install gradio

# 3. Dash by Plotly - Python dashboard framework
RUN pip3 install dash

# 4. Bokeh - Interactive visualization library
RUN pip3 install bokeh

# 5. Panel - High-level dashboarding for Python
RUN pip3 install panel

# 6. Streamlit Components for advanced dashboards
RUN pip3 install streamlit-aggrid streamlit-folium streamlit-extras

# Install R (for R-based dashboards with Shiny)
RUN apt-get update && \
    apt-get install -y r-base r-base-dev && \
    rm -rf /var/lib/apt/lists/*

# Install R packages for Shiny
RUN R -e "install.packages(c('shiny', 'plotly', 'DT', 'dplyr', 'ggplot2', 'shinydashboard', 'shinyWidgets'), repos='https://cran.rstudio.com/')"

# Install additional visualization tools
RUN pip3 install \
    # Geospatial visualization
    folium \
    geopandas \
    contextily \
    # Advanced charting
    pygal \
    plotly-express \
    # Statistical visualization
    plotnine \
    # Network graph visualization
    pyvis \
    networkx \
    # 3D visualization
    plotly \
    kaleido \
    # Real-time dashboards
    websocket-client \
    # For dashboard themes
    streamlit-theme \
    streamlit-option-menu \
    && rm -rf ~/.cache/pip

# Install dashboard automation tools
RUN pip3 install \
    # Dashboard scheduling
    schedule \
    # Web scraping for data sources
    requests-html \
    selenium \
    playwright \
    # For automated reporting
    python-docx \
    python-pptx \
    reportlab \
    weasyprint \
    # For email reports
    yagmail \
    # For data pipeline automation
    apache-airflow \
    prefect \
    # For dashboard monitoring
    prometheus-client \
    && rm -rf ~/.cache/pip

# Install additional Node.js dashboard tools
RUN npm install -g \
    # Static dashboard generators
    @statoscope/cli \
    # Dashboard monitoring
    sitespeed.io \
    # Performance dashboards
    lighthouse \
    # CLI dashboard tools
    http-server \
    serve \
    # For dashboard testing
    cypress \
    playwright \
    # Dashboard deployment
    pm2 \
    # For dashboard management
    nodemon \
    # For reporting
    @puppeteer/browsers \
    && npm cache clean --force

# Install specific dashboard frameworks as applications
# Superset (Apache)
RUN pip3 install apache-superset

# Install additional data visualization tools
RUN pip3 install \
    # Time series visualization
    plotly \
    cufflinks \
    # Advanced analytics
    scikit-learn \
    statsmodels \
    # For dashboard theming
    streamlit-authenticator \
    streamlit-agraph \
    # For dashboard extensions
    streamlit-javascript \
    streamlit-embedcode \
    # For dashboard security
    passlib \
    bcrypt \
    # For dashboard widgets
    streamlit-tags \
    streamlit-toggle-switch \
    streamlit-folium \
    && rm -rf ~/.cache/pip

# Install dashboard templates and examples
RUN mkdir -p $HOME/templates/streamlit $HOME/templates/dash $HOME/templates/flask

# Create sample Streamlit app
RUN cat > $HOME/templates/streamlit/basic_dashboard.py << 'EOF'
import streamlit as st
import pandas as pd
import plotly.express as px
import numpy as np

st.set_page_config(page_title="Basic Dashboard", page_icon="📈", layout="wide")

st.title("📈 Basic Dashboard Example")
st.markdown("This is a sample dashboard built with Streamlit")

# Generate sample data
np.random.seed(42)
dates = pd.date_range(start="2023-01-01", periods=100, freq="D")
values = np.random.randn(100).cumsum()
df = pd.DataFrame({"Date": dates, "Value": values})

# Create columns for metrics
col1, col2, col3, col4 = st.columns(4)

with col1:
    st.metric("Total Value", f"${df['Value'].sum():.2f}")

with col2:
    st.metric("Average Value", f"${df['Value'].mean():.2f}")

with col3:
    st.metric("Max Value", f"${df['Value'].max():.2f}")

with col4:
    st.metric("Min Value", f"${df['Value'].min():.2f}")

# Create chart
fig = px.line(df, x="Date", y="Value", title="Sample Line Chart")
st.plotly_chart(fig, use_container_width=True)

# Add some interactivity
st.sidebar.header("Dashboard Controls")
selected_range = st.sidebar.slider("Select date range", 0, len(df)-1, (0, len(df)-1))
filtered_df = df.iloc[selected_range[0]:selected_range[1]+1]

st.subheader("Filtered Data")
st.dataframe(filtered_df)

st.sidebar.info("Basic Streamlit dashboard example")
EOF

# Create sample Dash app
RUN cat > $HOME/templates/dash/basic_dashboard.py << 'EOF'
import dash
from dash import dcc, html, Input, Output
import plotly.express as px
import pandas as pd
import numpy as np

# Generate sample data
np.random.seed(42)
dates = pd.date_range(start="2023-01-01", periods=100, freq="D")
values = np.random.randn(100).cumsum()
df = pd.DataFrame({"Date": dates, "Value": values})

app = dash.Dash(__name__)

app.layout = html.Div([
    html.H1("📈 Basic Dash Dashboard"),
    
    html.Div([
        dcc.Graph(
            id="line-chart",
            figure=px.line(df, x="Date", y="Value", title="Sample Line Chart")
        )
    ]),
    
    html.Div([
        html.H3("Data Table"),
        dcc.Graph(
            id="bar-chart",
            figure=px.bar(df.tail(10), x="Date", y="Value", title="Recent Values")
        )
    ])
])

if __name__ == "__main__":
    app.run_server(host="0.0.0.0", port=8050, debug=True)
EOF

# Create sample Flask dashboard
RUN cat > $HOME/templates/flask/basic_dashboard.py << 'EOF'
from flask import Flask, render_template, jsonify
import pandas as pd
import numpy as np
import json

app = Flask(__name__)

# Generate sample data
np.random.seed(42)
dates = pd.date_range(start="2023-01-01", periods=100, freq="D")
values = np.random.randn(100).cumsum()
df = pd.DataFrame({"Date": dates.strftime("%Y-%m-%d"), "Value": values})

@app.route('/')
def dashboard():
    return '''
    <html>
        <head>
            <title>Basic Flask Dashboard</title>
            <script src="https://cdn.plot.ly/plotly-latest.min.js"></script>
        </head>
        <body>
            <h1>📈 Basic Flask Dashboard</h1>
            <div id="chart"></div>
            <script>
                var data = [{{
                    x: {dates},
                    y: {values},
                    type: 'scatter',
                    mode: 'lines+markers'
                }}];
                
                var layout = {{title: 'Sample Line Chart'}};
                
                Plotly.newPlot('chart', data, layout);
            </script>
        </body>
    </html>
    '''.format(
        dates=json.dumps(df["Date"].tolist()),
        values=json.dumps(df["Value"].tolist())
    )

@app.route('/api/data')
def get_data():
    return jsonify(df.to_dict(orient='records'))

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
EOF

# Install dashboard deployment tools
RUN pip3 install \
    # WSGI servers
    gunicorn \
    waitress \
    # Container deployment
    docker \
    # For dashboard deployment automation
    fabric \
    invoke \
    # For cloud deployment
    boto3 \
    google-cloud-storage \
    azure-storage-blob \
    && rm -rf ~/.cache/pip

# Install additional dashboard utilities
RUN apt-get update && \
    apt-get install -y \
    # For image processing in dashboards
    imagemagick \
    graphicsmagick \
    # For PDF generation
    wkhtmltopdf \
    # For dashboard monitoring
    netcat-openbsd \
    socat \
    # For data processing
    csvkit \
    && rm -rf /var/lib/apt/lists/*

# Set up Superset configuration
RUN mkdir -p $HOME/.superset && \
    cat > $HOME/.superset/superset_config.py << 'EOF'
import os

# Database configuration
SQLALCHEMY_DATABASE_URI = 'sqlite:///' + os.path.join(os.path.expanduser('~'), '.superset', 'superset.db')

# Redis for async features (optional)
# CELERY_BROKER_URL = 'redis://localhost:6379/0'
# RESULT_BACKEND = 'redis://localhost:6379/0'

# Flask secret key
SECRET_KEY = 'your-super-secret-key-here'

# Enable chart export
ENABLE_TIME_RANGE_ENDPOINTS = True

# Set up basic configuration
ROW_LIMIT = 5000
FILE_UPLOAD_FOLDER = os.path.join(os.path.expanduser('~'), 'uploads')
EOF

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set working directory
WORKDIR $HOME

# Switch to non-root user
USER dashboard

# Expose common dashboard ports
EXPOSE 8501 8050 5000 8088 3000 8080

# Create a startup script that shows what's available
RUN echo '#!/bin/bash\nset -e\n\necho "Dashboard Tools Container Started"\necho "Available frameworks: $(streamlit --version 2>/dev/null && echo "Streamlit"), $(python3 -c "import dash; print(\\\"Dash\\\")" 2>/dev/null || echo "Dash"), $(python3 -c "import flask; print(\\\"Flask\\\")" 2>/dev/null || echo "Flask")"\necho "To start Streamlit: streamlit run app.py"\necho "To start Dash: python -m dash.run app.py"\necho "To start Flask: python app.py"\necho "Available tools: Streamlit, Dash, Flask, Bokeh, Plotly, Superset, Gradio"\nexec "$@"' > /usr/local/bin/container-info.sh && \
    chmod +x /usr/local/bin/container-info.sh

# Default command
CMD ["/bin/bash", "-c", "/usr/local/bin/container-info.sh && exec bash"]