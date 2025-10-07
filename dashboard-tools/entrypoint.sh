#!/bin/bash
set -e

echo "Starting Dashboard Tools Container..."
echo "Available frameworks: Streamlit, Dash, Flask, Bokeh, Plotly, Superset, Gradio"

# Initialize dashboard configurations
if [ ! -d "$HOME/.config/dashboards" ]; then
    mkdir -p "$HOME/.config/dashboards"
    cat > "$HOME/.config/dashboards/config.json" << EOF
{
    "default_port": 8501,
    "template_dir": "$HOME/templates",
    "dashboard_dir": "$HOME/dashboards",
    "data_dir": "$HOME/data-sources",
    "report_dir": "$HOME/reports",
    "log_level": "INFO"
}
EOF
fi

# Test if dashboard tools are available
echo "Testing dashboard tools availability..."
python3 -c "import streamlit; print('✓ Streamlit available')" 2>/dev/null || echo "⚠ Streamlit import failed"
python3 -c "import dash; print('✓ Dash available')" 2>/dev/null || echo "⚠ Dash import failed"
python3 -c "import flask; print('✓ Flask available')" 2>/dev/null || echo "⚠ Flask import failed"
python3 -c "import plotly; print('✓ Plotly available')" 2>/dev/null || echo "⚠ Plotly import failed"
python3 -c "import bokeh; print('✓ Bokeh available')" 2>/dev/null || echo "⚠ Bokeh import failed"
python3 -c "import gradio; print('✓ Gradio available')" 2>/dev/null || echo "⚠ Gradio import failed"

# Create a simple test script
cat > "$HOME/test_dashboard_tools.py" << 'EOF'
#!/usr/bin/env python3
"""
Test script to verify dashboard frameworks are working properly
"""

def test_streamlit():
    try:
        import streamlit
        print("✓ Streamlit: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Streamlit: Import failed - {e}")
        return False

def test_dash():
    try:
        import dash
        print("✓ Dash: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Dash: Import failed - {e}")
        return False

def test_flask():
    try:
        from flask import Flask
        print("✓ Flask: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Flask: Import failed - {e}")
        return False

def test_plotly():
    try:
        import plotly
        print("✓ Plotly: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Plotly: Import failed - {e}")
        return False

def test_bokeh():
    try:
        import bokeh
        print("✓ Bokeh: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Bokeh: Import failed - {e}")
        return False

def test_gradio():
    try:
        import gradio
        print("✓ Gradio: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Gradio: Import failed - {e}")
        return False

def test_pandas():
    try:
        import pandas as pd
        print("✓ Pandas: Successfully imported")
        return True
    except ImportError as e:
        print(f"✗ Pandas: Import failed - {e}")
        return False

def main():
    print("Dashboard Frameworks Test Results:")
    print("="*40)
    
    tests = [
        test_streamlit,
        test_dash,
        test_flask,
        test_plotly,
        test_bokeh,
        test_gradio,
        test_pandas
    ]
    
    passed = 0
    total = len(tests)
    
    for test in tests:
        if test():
            passed += 1
    
    print("="*40)
    print(f"Results: {passed}/{total} frameworks working")
    
    if passed == total:
        print("🎉 All dashboard frameworks are ready to use!")
        print("\nQuick start commands:")
        print("  - Streamlit: streamlit run $HOME/templates/streamlit/basic_dashboard.py")
        print("  - Dash: python $HOME/templates/dash/basic_dashboard.py")
        print("  - Flask: python $HOME/templates/flask/basic_dashboard.py")
        print("  - Gradio: python -c \"import gradio as gr; gr.Interface(lambda x: x, 'text', 'text').launch()\"")
    else:
        print("⚠️  Some frameworks may need additional setup")

if __name__ == "__main__":
    main()
EOF

chmod +x "$HOME/test_dashboard_tools.py"

echo "Run '$HOME/test_dashboard_tools.py' to verify all frameworks are working"
echo "Dashboard tools container is ready for development!"

# Show available tools summary
echo ""
echo "Key Dashboard Frameworks Available:"
echo "- Streamlit: Python web apps made easy"
echo "- Dash: Analytical web applications"
echo "- Flask: Lightweight web framework"
echo "- Bokeh: Interactive visualizations"
echo "- Plotly: Interactive plotting"
echo "- Gradio: Machine learning demos"
echo "- Apache Superset: Enterprise analytics"
echo ""
echo "Available templates in $HOME/templates/"
echo "Sample dashboards provided in templates directory"

# Show template information
echo ""
echo "Available Dashboard Templates:"
echo "- Streamlit: $HOME/templates/streamlit/"
echo "- Dash: $HOME/templates/dash/"
echo "- Flask: $HOME/templates/flask/"

# Allow the container to run with custom commands
exec "$@"