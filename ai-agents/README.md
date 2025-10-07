# AI Agents Container

## Overview

The AI Agents container includes modern AI agent frameworks and tools for building intelligent applications, including Crawl4ai, CrewAI, AutoGen, and more.

## Included AI Frameworks

### 1. Crawl4ai
- **Purpose**: Modern web scraping and data extraction
- **Features**: JavaScript rendering, content filtering, structured extraction
- **Usage**: Extract clean text, images, and structured data from websites
- **Documentation**: [crawl4ai.com](https://crawl4ai.com)

### 2. CrewAI
- **Purpose**: Multi-agent AI framework
- **Features**: Create AI agents with specific roles and tools
- **Usage**: Complex automation, research, data processing
- **Documentation**: [crewai.com](https://crewai.com)

### 3. AutoGen
- **Purpose**: Multi-agent conversation framework
- **Features**: Conversable agents for complex tasks
- **Usage**: Enable human productivity using LLMs
- **Documentation**: [microsoft.github.io/autogen](https://microsoft.github.io/autogen)

### 4. LangGraph
- **Purpose**: Stateful AI agents
- **Features**: Persistent memory, conditional logic, tool integration
- **Usage**: Complex workflows with memory
- **Documentation**: [langchain-ai.github.io/langgraph](https://langchain-ai.github.io/langgraph)

### 5. LlamaIndex
- **Purpose**: Data framework for LLMs
- **Features**: Data indexing, query engines, agents
- **Usage**: Build applications with custom data sources
- **Documentation**: [llamaindex.ai](https://llamaindex.ai)

## Additional AI Tools

### Vector Databases
- ChromaDB: Embedding database
- Weaviate: Vector database for AI applications
- Qdrant: Vector similarity search engine
- Pinecone: Managed vector database

### Model Processing
- Transformers: State-of-the-art NLP models
- Sentence Transformers: Sentence embeddings
- Torch: PyTorch for deep learning
- Optimum: Model optimization

### Web Processing
- Selenium: Web browser automation
- Playwright: Cross-browser testing
- Beautiful Soup: HTML parsing
- Requests-HTML: HTML parsing with JavaScript support

## Usage Examples

### Basic Usage
```bash
# Run the container
docker run -it ai-agents

# Or with volume mounting for persistent work
docker run -it -v $(pwd)/workspace:/home/aiagent/ai-workspace ai-agents
```

### Using Crawl4ai
```python
from crawl4ai import WebCrawler

crawler = WebCrawler()
result = crawler.run(url="https://example.com")
print(result.extracted_content)
```

### Using CrewAI
```python
from crewai import Agent, Task, Crew

researcher = Agent(
    role="Researcher",
    goal="Find relevant information",
    backstory="You are an expert researcher"
)

task = Task(
    description="Research the topic of AI agents",
    agent=researcher
)

crew = Crew(
    agents=[researcher],
    tasks=[task]
)

result = crew.kickoff()
```

### Using AutoGen
```python
import autogen

config_list = [{"model": "gpt-3.5-turbo", "api_key": "sk-..."}]  # or use local models

assistant = autogen.AssistantAgent(
    name="assistant",
    llm_config={"config_list": config_list}
)

user_proxy = autogen.UserProxyAgent(
    name="user_proxy",
    code_execution_config={"work_dir": "coding"}
)
```

### Using LangGraph
```python
from langgraph.graph import StateGraph, END

# Define a graph
workflow = StateGraph(MyState)

# Add nodes
workflow.add_node("agent", call_model)
workflow.add_node("action", execute_action)

# Add edges
workflow.add_edge("agent", "action")
workflow.add_edge("action", END)

# Compile the graph
app = workflow.compile()
```

## Configuration

### Environment Variables
```bash
# OpenAI API key (for cloud models)
OPENAI_API_KEY=your_key_here

# Model endpoints (for local models)
OLLAMA_HOST=http://host.docker.internal:11434

# Database connections
PGHOST=100.90.23.59
PGPORT=5432
PGUSER=postgres
PGPASSWORD=password
PGDATABASE=ai_data
```

### Volume Mounts
```yaml
volumes:
  - ./models:/home/aiagent/models      # For storing models
  - ./data:/home/aiagent/data          # For data processing
  - ./workspace:/home/aiagent/ai-workspace  # For projects
  - ./logs:/home/aiagent/logs          # For logs
```

## Testing

### Verify Installation
```bash
# Run test script
docker run --rm ai-agents /home/aiagent/test_ai_frameworks.py

# Or run specific tests
docker run --rm ai-agents python3 -c "import crawl4ai; print('Crawl4ai OK')"
docker run --rm ai-agents python3 -c "import crewai; print('CrewAI OK')"
docker run --rm ai-agents python3 -c "import autogen; print('AutoGen OK')"
```

### Interactive Testing
```bash
# Start container interactively
docker run -it ai-agents bash

# Run Python and test
python3 -c "
import crawl4ai
import crewai
import autogen
print('All frameworks imported successfully!')
"
```

## Integration with Other Containers

The AI Agents container can work with other infrastructure containers:

### With Development Tools
- Share models and data
- Use Ollama from dev-tools container
- Access code-server for development

### With Monitoring
- Send metrics to Prometheus
- Log to Loki
- Monitor AI workload performance

### With Automation
- Integrate with n8n workflows
- Connect to Flowise for UI
- Use PostgreSQL for state management

## Best Practices

### Security
- Use environment variables for API keys
- Limit resource usage
- Validate all inputs
- Use non-root execution

### Performance
- Use GPU acceleration when available
- Cache embeddings when possible
- Optimize model loading
- Monitor token usage

### Development
- Use virtual environments
- Version control for prompts
- Test with multiple models
- Document agent behaviors

## Troubleshooting

### Common Issues
1. **Memory issues**: Increase container memory limits
2. **Model loading**: Check model cache and permissions
3. **Network issues**: Verify network connectivity for web scraping
4. **Permission errors**: Ensure proper volume permissions

### Debugging Commands
```bash
# Check container logs
docker logs ai-agents-container

# Run container with increased logging
docker run -e LOG_LEVEL=DEBUG ai-agents

# Check installed packages
docker run --rm ai-agents pip list | grep -E "(crawl4ai|crewai|autogen)"
```

## Examples

### Web Scraping with Crawl4ai
```python
from crawl4ai import WebCrawler

def scrape_news(url):
    crawler = WebCrawler()
    result = crawler.run(
        url=url,
        bypass_robots=True,
        extract_hidden=True,
    )
    return result.extracted_content

content = scrape_news("https://example-news-site.com")
print(content)
```

### Research Agent with CrewAI
```python
from crewai import Agent, Task, Crew
from langchain.tools import tool

@tool("SearchTool")
def search_tool(query: str) -> str:
    """Search the web for information"""
    # Implementation here
    pass

researcher = Agent(
    role="Senior Research Analyst",
    goal="Find and analyze market trends",
    backstory="You are an expert analyst",
    tools=[search_tool]
)

task = Task(
    description="Analyze AI agent market trends",
    expected_output="Detailed analysis report",
    agent=researcher
)

crew = Crew(
    agents=[researcher],
    tasks=[task]
)

result = crew.kickoff()
```

This container provides a comprehensive environment for developing AI agents and intelligent applications.