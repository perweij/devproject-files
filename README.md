# devproject-files

A comprehensive collection of modern development configuration files and templates for Python, Docker, CI/CD, and AI-assisted development.

## 📋 Overview

This repository contains a curated set of configuration files that modern developers need when starting new projects. These files provide sensible defaults and best practices for:

- Python development (linting, formatting, testing, type checking)
- Docker and containerization
- CI/CD with GitHub Actions
- Dependency management (Dependabot, Renovate)
- Code quality and security
- AI-assisted development (Cursor, Aider)
- IDE configuration (VS Code)

## 📁 Files Included

### Core Configuration Files

#### Development Environment
- **`.editorconfig`** - Consistent coding styles across editors
- **`.bashrc`** - Developer-friendly Bash configuration with aliases
- **`.env.example`** - Template for environment variables

#### Python Configuration
- **`pyproject.toml`** - Modern Python project configuration
- **`requirements.txt`** - Production dependencies
- **`requirements-dev.txt`** - Development dependencies
- **`.pylintrc`** - Pylint configuration
- **`.flake8`** - Flake8 linting configuration
- **`mypy.ini`** - MyPy type checking configuration
- **`pytest.ini`** - Pytest testing configuration
- **`.coveragerc`** - Coverage.py configuration
- **`.bandit`** - Security scanning configuration

#### Docker & Containers
- **`Dockerfile`** - Multi-stage Docker build
- **`.dockerignore`** - Files to exclude from Docker context
- **`docker-compose.yml`** - Multi-container orchestration
- **`.hadolint.yaml`** - Dockerfile linting

#### CI/CD & Automation
- **`.github/workflows/ci.yml`** - GitHub Actions CI pipeline
- **`.github/dependabot.yml`** - Automated dependency updates
- **`.pre-commit-config.yaml`** - Pre-commit hooks for code quality
- **`renovate.json`** - Renovate bot configuration
- **`Makefile`** - Common development tasks

#### Code Quality Tools
- **`.yamllint.yml`** - YAML linting
- **`.markdownlint.json`** - Markdown linting
- **`.shellcheckrc`** - Shell script linting

#### Git Configuration
- **`.gitignore`** - Comprehensive ignore patterns
- **`.gitattributes`** - Git attributes for consistent handling

#### AI-Assisted Development
- **`.cursorrules`** - Rules for Cursor AI editor
- **`.aider.conf.yml`** - Aider AI assistant configuration

#### IDE Configuration
- **`.vscode/settings.json`** - VS Code workspace settings
- **`.vscode/extensions.json`** - Recommended VS Code extensions
- **`.vscode/launch.json`** - Debug configurations

#### Project Documentation
- **`README.md`** - This file
- **`CONTRIBUTING.md`** - Contribution guidelines
- **`CODE_OF_CONDUCT.md`** - Community standards
- **`SECURITY.md`** - Security policy

## 🚀 Quick Start

### Using Individual Files

Copy the files you need to your project:

```bash
# Copy specific files
cp .editorconfig /path/to/your/project/
cp Makefile /path/to/your/project/
cp pyproject.toml /path/to/your/project/

# Or copy all files
cp -r . /path/to/your/project/
```

### Full Project Setup

1. **Clone this repository**:
   ```bash
   git clone https://github.com/perweij/devproject-files.git
   cd devproject-files
   ```

2. **Copy files to your project**:
   ```bash
   # Copy all configuration files
   rsync -av --exclude='.git' --exclude='README.md' . /path/to/your/project/
   ```

3. **Customize for your project**:
   - Update `pyproject.toml` with your project name and details
   - Modify `requirements.txt` with your dependencies
   - Adjust `.env.example` with your environment variables
   - Update `docker-compose.yml` service names and ports
   - Customize `Makefile` targets for your workflow

## 🛠️ Usage

### Python Development

```bash
# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
make install-dev

# Run tests
make test

# Run linters
make lint

# Format code
make format

# Type check
make type-check
```

### Docker

```bash
# Build Docker image
make docker-build

# Run container
make docker-run

# Start services with docker-compose
make docker-compose-up

# Stop services
make docker-compose-down
```

### Pre-commit Hooks

```bash
# Install pre-commit hooks
make pre-commit-install

# Run manually on all files
make pre-commit
```

### CI/CD

The GitHub Actions workflow automatically runs on push and pull requests:
- Linting (Black, isort, Flake8, Pylint, MyPy)
- Testing (pytest with multiple Python versions and OS)
- Security scanning (Bandit, Safety)
- Docker build validation
- Package building and validation

## 📝 Configuration Details

### Python Tools

- **Black**: Code formatter with 88 character line length
- **isort**: Import sorting compatible with Black
- **Flake8**: Style guide enforcement
- **Pylint**: Static code analysis
- **MyPy**: Static type checking
- **Bandit**: Security vulnerability scanning
- **pytest**: Testing framework with coverage

### Docker

- Multi-stage builds for smaller images
- Non-root user for security
- Health checks included
- Docker Compose for local development with PostgreSQL and Redis

### CI/CD

- **GitHub Actions**: Automated testing and linting
- **Dependabot**: Automatic dependency updates
- **Renovate**: Alternative dependency management
- **Pre-commit**: Local git hooks for code quality

## 🔧 Customization

### Adjusting Python Version

Update these files:
- `pyproject.toml`: `requires-python` and classifiers
- `.github/workflows/ci.yml`: Python version matrix
- `Dockerfile`: Base image version

### Changing Code Style

- Line length: Update in `pyproject.toml`, `.flake8`, `.pylintrc`, `.editorconfig`
- Indentation: Update in `.editorconfig`

### Adding New Tools

1. Add to `requirements-dev.txt`
2. Add configuration file if needed
3. Add to `.pre-commit-config.yaml` if applicable
4. Add to `Makefile` for easy execution

## 📚 Best Practices

### Environment Variables
- Never commit `.env` files
- Use `.env.example` as template
- Store secrets in secure vaults

### Dependencies
- Pin versions in `requirements.txt`
- Use `requirements-dev.txt` for development tools
- Keep dependencies updated with Dependabot/Renovate

### Git Workflow
- Use conventional commits
- Write descriptive commit messages
- Keep commits atomic and focused
- Use pull requests for code review

### Testing
- Write tests for new features
- Maintain high test coverage
- Test edge cases and error conditions
- Use meaningful test names

### Security
- Run security scans regularly
- Keep dependencies updated
- Follow principle of least privilege
- Never commit secrets

## 🤝 Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## 📄 License

This project is licensed under the GNU General Public License v3.0 - see the [LICENSE](LICENSE) file for details.

## 🔗 Resources

- [Python Packaging Guide](https://packaging.python.org/)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Pre-commit Documentation](https://pre-commit.com/)
- [Conventional Commits](https://www.conventionalcommits.org/)

## 🙏 Acknowledgments

These configurations are based on industry best practices and community standards from:
- Python community (PEPs, PyPA)
- Docker official documentation
- GitHub's recommended workflows
- Various open-source projects

## 📞 Support

For questions, issues, or suggestions:
- Open an issue on GitHub
- Check existing discussions
- Refer to the documentation links above

---

**Note**: These are template files with sensible defaults. Always review and customize them for your specific project needs.
