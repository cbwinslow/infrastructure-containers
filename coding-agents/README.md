# Coding Terminal Agents Container

## Overview

The Coding Terminal Agents container includes AI-powered coding tools, terminal-based IDEs, and AI assistants for enhanced development workflows.

## Included AI Coding Tools

### 1. Cline
- **Purpose**: AI coding assistant in the terminal
- **Features**: Natural language to code conversion, contextual understanding
- **Usage**: `cline "write a python function to do X"`
- **Integration**: Works with git repositories and understands code context

### 2. Continue
- **Purpose**: AI pair programming for VS Code
- **Features**: Chat with AI, write code, explain code, generate tests
- **Usage**: VS Code extension that integrates with OpenAI/GPT models
- **Configuration**: Custom commands and model settings

### 3. Tabby
- **Purpose**: Self-hosted AI coding assistant
- **Features**: Code completion, chat, similar to GitHub Copilot
- **Usage**: Local model execution for privacy
- **API**: REST API for integration

### 4. Aider
- **Purpose**: AI pair programming in your terminal
- **Features**: Edit files, add tests, refactor code with AI assistance
- **Usage**: Command-line tool that maintains git repositories
- **Integration**: Built-in git support

### 5. GPT Engineer
- **Purpose**: Automatic programming agent
- **Features**: Generate entire codebases from specifications
- **Usage**: Define what you want, get complete implementation
- **Approach**: Multi-step code generation process

### 6. Codeium
- **Purpose**: AI-powered code acceleration
- **Features**: Code completion, chat, generation
- **Usage**: VS Code extension with 70+ languages
- **Benefits**: Free alternative to GitHub Copilot

## Development Environments

### 1. code-server (VS Code in browser)
- **Features**: Full VS Code experience in web browser
- **Extensions**: Pre-installed AI coding extensions
- **Access**: Web-based development environment
- **Collaboration**: Share development environments

### 2. Terminal Tools
- **ripgrep**: Fast text searching
- **fd-find**: Fast file finding
- **bat**: Better cat command
- **eza**: Better ls command
- **fzf**: Fuzzy finder
- **zoxide**: Smart directory jumping
- **direnv**: Environment management

## Usage Examples

### Basic Usage
```bash
# Run the container
docker run -it coding-agents

# Or with volume mounting for persistent work
docker run -it -v $(pwd)/projects:/home/coder/projects coding-agents

# With port access for web-based tools
docker run -it -p 8080:8080 -v $(pwd)/projects:/home/coder/projects coding-agents
```

### Using Cline
```bash
# Chat with AI in terminal
cline "Explain this code: $(cat mycode.py)"

# Generate code from description
cline "Write a Python function that validates email addresses"

# Fix code issues
cline "Fix the syntax error in this function: $(cat broken.py)"
```

### Using Aider
```bash
# Start AI pair programming session
aider /path/to/project/

# Add code to specific files
aider --message "Add a user model with email validation" models.py

# Edit multiple files
aider file1.py file2.py --message "Refactor to use a common base class"
```

### Using code-server
```bash
# Start code-server for web-based development
code-server --bind-addr 0.0.0.0:8080 --auth none /home/coder/projects

# Access via browser: http://localhost:8080
# Use Continue, Tabby, and other extensions in the web interface
```

### Using Continue
```bash
# Continue runs as a VS Code extension
# Available through code-server interface
# Use commands like:
# - Ctrl+Shift+P -> "Continue: Start Chat"
# - Use @ symbols to reference code context
# - Run custom commands defined in config
```

## Configuration

### Environment Variables
```bash
# AI Model Endpoints
export OPENAI_API_KEY=your_key_here
export ANTHROPIC_API_KEY=your_key_here
export OLLAMA_HOST=http://host.docker.internal:11434

# Continue Configuration
export CONTINUE_DISABLE_TELEMETRY=1

# Tabby Configuration
export TABBY_API_KEY=your_key_here
```

### Volume Mounts
```yaml
volumes:
  - ./projects:/home/coder/projects        # For development work
  - ./code-workspace:/home/coder/code-workspace  # For code-server
  - ./ai-configs:/home/coder/.continue     # For Continue configuration
  - ./extensions:/home/coder/.local/share/code-server/extensions  # For extensions
```

### Pre-installed VS Code Extensions
- ms-python.python
- ms-vscode.vscode-typescript-next
- github.copilot
- github.copilot-chat
- continue.continue
- tabbyml.inline-chat
- codeium.codeium
- ms-azuretools.vscode-docker
- golang.go

## Advanced Features

### AI-Powered Development Workflows
```bash
# Complete development cycle with AI
aider --message "Create a Flask app with user authentication" app.py models.py

# Generate tests with Aider
aider --message "Add unit tests for the user model" tests/test_models.py

# Document code with Continue
# In VS Code: @ Continue "add docstrings to all functions in this file"
```

### Multi-modal Development
```bash
# Use different AI models for different tasks
# Cline for quick questions
cline "How does this algorithm work?"

# Aider for complex changes
aider --message "Refactor this class to implement the Observer pattern" observer.py

# Continue for code explanation
# In VS Code: "Explain this code block"
```

### Automated Code Generation
```bash
# Using GPT Engineer for complete implementations
gpt-engineer /path/to/project "Create a todo app with CRUD operations in python"

# Using Aider for iterative development
aider --message "Create a REST API with FastAPI" main.py
aider --message "Add database models" models.py
aider --message "Add authentication middleware" auth.py
```

## Testing

### Verify Installation
```bash
# Run test script
docker run --rm coding-agents /home/coder/test_coding_tools.sh

# Or test specific tools
docker run --rm coding-agents code-server --version
docker run --rm coding-agents cline --version 2>/dev/null || echo "Cline available"
docker run --rm coding-agents python3 -c "import aider_chat; print('Aider available')"
```

### Interactive Testing
```bash
# Start container interactively
docker run -it coding-agents bash

# Test AI coding tools
docker run -it coding-agents cline --help
docker run -it coding-agents python3 -c "
import openai
print('OpenAI SDK available')
"
```

## Integration with Other Containers

### With Development Tools
- Share code-server with dev-tools container
- Use Ollama models from dev-tools container
- Access common project volumes

### With AI Agents
- Use AI models for code generation
- Integrate with CrewAI for code workflows
- Connect to vector databases for code search

### With Automation
- n8n triggers for code changes
- Automated testing workflows
- Continuous integration with AI assistance

## Best Practices

### Security
- Use environment variables for API keys
- Run containers with minimal permissions
- Validate AI-generated code before deployment
- Use local models when possible for sensitive code

### Development
- Use version control with AI tools
- Review AI suggestions critically
- Maintain coding standards
- Document AI-assisted changes

### Performance
- Use appropriate model sizes for tasks
- Cache AI responses when possible
- Optimize prompts for better results
- Monitor token usage costs

## Common Commands

### Development Setup
```bash
# Start development environment
docker run -it -p 8080:8080 -v $(pwd):/home/coder/projects coding-agents

# Start code-server
docker exec -it container_name code-server --bind-addr 0.0.0.0:8080 --auth none /home/coder/projects

# Use Aider for existing project
docker exec -it container_name aider /home/coder/projects/myproject
```

### AI-Assisted Workflows
```bash
# Generate documentation
aider --message "Add comprehensive docstrings to all functions" *.py

# Refactor code
aider --message "Modernize this Python 2 code to Python 3" legacy.py

# Add tests
aider --message "Create pytest tests for the API endpoints" tests/test_api.py

# Fix bugs
cline "I'm getting a 'ModuleNotFoundError' for 'requests'. How do I fix this?"
```

### Code Quality
```bash
# Lint code
docker exec -it container_name flake8 your_code.py

# Format code
docker exec -it container_name black your_code.py

# Search across files
docker exec -it container_name rg "function_name" --type py

# Find files
docker exec -it container_name fd ".py$" /path/to/search
```

## Troubleshooting

### Common Issues
1. **API keys not working**: Set environment variables with `-e` flag
2. **code-server not accessible**: Ensure proper port mapping and authentication
3. **AI tools not responding**: Check model availability and API connectivity
4. **Permission errors**: Ensure proper volume permissions

### Debugging Commands
```bash
# Check container logs
docker logs coding-agents-container

# Test AI connectivity
docker run -e OPENAI_API_KEY=your_key coding-agents python3 -c "
import openai
openai.Completion.create(engine='text-davinci-003', prompt='test', max_tokens=5)
print('API connection working')
"

# Check installed tools
docker run coding-agents which cline aider code-server
```

## Examples

### Complete Web App Development
```bash
#!/bin/bash
# ai-web-dev.sh

set -e

PROJECT_DIR="/home/coder/projects/myapp"
APP_NAME="myapp"

# Create project directory
mkdir -p $PROJECT_DIR

# Use Aider to create the application
docker run -it -v $(pwd)/projects:/home/coder/projects coding-agents aider \
  --message "Create a Flask web application with a home page, about page, and contact form in $APP_NAME" \
  $PROJECT_DIR/app.py $PROJECT_DIR/models.py $PROJECT_DIR/templates/

# Add user authentication
docker run -it -v $(pwd)/projects:/home/coder/projects coding-agents aider \
  --message "Add user registration and login functionality with database" \
  $PROJECT_DIR/auth.py $PROJECT_DIR/models.py

# Generate tests
docker run -it -v $(pwd)/projects:/home/coder/projects coding-agents aider \
  --message "Add pytest tests for all routes and authentication functions" \
  $PROJECT_DIR/tests/test_auth.py $PROJECT_DIR/tests/test_routes.py

# Add documentation
docker run -it -v $(pwd)/projects:/home/coder/projects coding-agents aider \
  --message "Add comprehensive README.md with setup instructions and API documentation" \
  $PROJECT_DIR/README.md

echo "AI-assisted web application development complete!"
```

### Code Refactoring with Multiple Tools
```bash
# Complex refactoring example
cline "Analyze this Python class and suggest improvements: $(cat old_class.py)"

# Use Aider for the actual refactoring
aider --message "Refactor this class to follow SOLID principles and add proper error handling" complex_class.py

# Add tests for the refactored code
aider --message "Create comprehensive tests that cover all the new features and error cases" tests/test_refactored.py

# Document the changes
aider --message "Update the docstring and add examples for each method" complex_class.py
```

This container provides a comprehensive environment for AI-assisted software development with multiple tools for different preferences and use cases.