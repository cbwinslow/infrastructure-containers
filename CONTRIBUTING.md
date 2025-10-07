# Contributing to Infrastructure Containers

Thank you for your interest in contributing to the Infrastructure Containers project! Your contributions help make this project better for everyone.

## 🤝 How to Contribute

### Reporting Issues
1. **Search existing issues** before creating a new one
2. **Provide detailed information** about the issue
3. **Include environment details** (OS, Docker version, etc.)
4. **Steps to reproduce** the issue
5. **Expected vs actual behavior**

### Feature Requests
1. **Explain the use case** clearly
2. **Describe the proposed solution**
3. **Consider impact** on existing functionality
4. **Check if similar features exist** already

### Code Contributions
1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/amazing-feature`)
3. **Make your changes** following the project's coding standards
4. **Test your changes** thoroughly
5. **Update documentation** if needed
6. **Commit your changes** with clear commit messages
7. **Push to your fork** (`git push origin feature/amazing-feature`)
8. **Open a Pull Request** with a detailed description

## 🧭 Development Guidelines

### Container Development
- All containers should run as **non-root users** where possible
- Follow **security best practices** (minimal base images, no sensitive data in image)
- **Document** new tools and configurations
- **Test** container builds locally before submitting
- Update **docker-compose.yml** if adding new services

### Documentation Standards
- Use **Markdown** format for documentation
- Keep explanations **clear and concise**
- Include **code examples** where helpful
- Update **README.md** and related documentation files
- Follow **consistent formatting**

### Code Standards
- Use **meaningful variable and function names**
- **Comment complex logic** appropriately
- Follow **existing coding patterns** in the project
- **Test configuration changes** thoroughly
- **Validate Dockerfile** builds successfully

## 🛠️ Getting Started

### Local Development Setup
```bash
# Clone your fork
git clone https://github.com/YOUR-USERNAME/infrastructure-containers.git
cd infrastructure-containers

# Build containers
docker-compose build

# Test changes
docker-compose up -d

# Run tests (if any exist)
# Add your testing commands here
```

### Testing Your Changes
1. **Build the container** with your changes
2. **Run the container** and verify functionality
3. **Test all exposed ports** work correctly
4. **Verify database connections** if applicable
5. **Check that new tools work** as expected

## 📝 Pull Request Process

1. **Ensure your PR addresses** a specific issue or adds value
2. **Update documentation** if you change functionality
3. **Include tests** if applicable
4. **Verify build passes** with your changes
5. **Keep PRs focused** on a single change or feature
6. **Use descriptive titles** and detailed descriptions

### PR Checklist
- [ ] Code follows project standards
- [ ] Changes are tested and working
- [ ] Documentation is updated
- [ ] No breaking changes to existing functionality
- [ ] README.md is updated (if needed)
- [ ] Dockerfiles build successfully

## 🎯 Areas for Contribution

### High Priority
- **New container templates** for additional tools
- **Security enhancements** for existing containers
- **Performance improvements** and optimization
- **Documentation improvements** and examples

### Medium Priority
- **Testing infrastructure** and CI/CD improvements
- **Additional AI agent frameworks** integration
- **Monitoring dashboard templates** for new services
- **Docker Compose examples** for different use cases

### New Container Ideas
- Security tools container (Vault, Fail2ban, etc.)
- Database tools container (multiple DB clients)
- CI/CD tools container (Jenkins, GitLab CI, etc.)
- Networking tools container (advanced routing)
- AI agents container (CrewAI, AutoGen, Crawl4ai)

## 🐳 Docker-Specific Guidelines

### Dockerfile Best Practices
- Use **specific base image tags** (not latest when possible)
- **Multi-stage builds** when appropriate
- **Minimize layers** for faster builds
- **Clean up** package manager cache
- **Non-root users** for security

### Configuration Files
- Use **environment variables** for configuration
- **Avoid hardcoded values** that users might change
- **Secure default configurations** but allow customization
- **Document environment variables** with examples

## 🚫 What Not to Contribute

- **Security vulnerabilities** (report privately instead)
- **Breaking changes** without discussion
- **Overly complex solutions** to simple problems
- **Proprietary software** or tools with restrictive licenses
- **Hardcoded credentials** or secrets

## 🆘 Getting Help

- **Check documentation** in the repository first
- **Open an issue** for questions or problems
- **Join discussions** on existing PRs or issues
- **Be respectful** and constructive in all interactions

## 📞 Contact

For questions about contributing:
- Open an issue on GitHub
- Tag maintainers in relevant discussions
- Be patient - maintainers are volunteers

Thank you for contributing to the Infrastructure Containers project! 🎉