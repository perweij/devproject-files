# Quick Reference Guide

A quick reference for using the configuration files in this repository.

## 📋 File Categories

### Python Development (13 files)
- `pyproject.toml` - Modern Python project config (Black, isort, pytest, mypy, ruff)
- `requirements.txt` - Production dependencies
- `requirements-dev.txt` - Development dependencies
- `setup.py` - Legacy setup file (use pyproject.toml instead)
- `.pylintrc` - Pylint configuration
- `.flake8` - Flake8 configuration
- `mypy.ini` - MyPy type checking
- `pytest.ini` - Pytest configuration
- `.coveragerc` - Coverage.py configuration
- `.bandit` - Security scanning
- `.python-version` - Python version for pyenv
- `.tool-versions` - Tool versions for asdf
- `tox.ini` - Multi-environment testing

### Docker & Containers (3 files)
- `Dockerfile` - Multi-stage Docker build
- `.dockerignore` - Docker context exclusions
- `docker-compose.yml` - Multi-container setup
- `.hadolint.yaml` - Dockerfile linting

### CI/CD & Automation (5 files)
- `.github/workflows/ci.yml` - GitHub Actions pipeline
- `.github/dependabot.yml` - Dependency updates
- `renovate.json` - Renovate configuration
- `.pre-commit-config.yaml` - Pre-commit hooks
- `Makefile` - Task automation

### Code Quality (4 files)
- `.yamllint.yml` - YAML linting
- `.markdownlint.json` - Markdown linting
- `.shellcheckrc` - Shell script linting
- `.secrets.baseline` - Secret detection baseline

### Development Environment (4 files)
- `.editorconfig` - Editor configuration
- `.bashrc` - Bash aliases and functions
- `.env.example` - Environment variable template
- `.tool-versions` - Version manager config

### Git Configuration (2 files)
- `.gitignore` - Files to ignore
- `.gitattributes` - File handling rules

### AI-Assisted Development (2 files)
- `.cursorrules` - Cursor AI rules
- `.aider.conf.yml` - Aider configuration

### VS Code (3 files)
- `.vscode/settings.json` - Workspace settings
- `.vscode/extensions.json` - Recommended extensions
- `.vscode/launch.json` - Debug configurations

### GitHub Templates (4 files)
- `.github/pull_request_template.md` - PR template
- `.github/ISSUE_TEMPLATE/bug_report.md` - Bug report template
- `.github/ISSUE_TEMPLATE/feature_request.md` - Feature request template
- `.github/ISSUE_TEMPLATE/config.yml` - Issue config

### Documentation (5 files)
- `README.md` - Project overview
- `CONTRIBUTING.md` - Contribution guidelines
- `CODE_OF_CONDUCT.md` - Community standards
- `SECURITY.md` - Security policy
- `CHANGELOG.md` - Version history

### Coverage Services (2 files)
- `.codecov.yml` - Codecov configuration
- `.coveralls.yml` - Coveralls configuration

## 🚀 Common Commands

### Setup
```bash
# Create virtual environment
python -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt
pip install -r requirements-dev.txt

# Install pre-commit hooks
pre-commit install
```

### Development
```bash
# Format code
make format

# Run linters
make lint

# Run tests
make test

# Run tests with coverage
make test-coverage

# Type check
make type-check
```

### Docker
```bash
# Build image
make docker-build

# Run container
make docker-run

# Start services
make docker-compose-up

# Stop services
make docker-compose-down
```

### Git Workflow
```bash
# Create feature branch
git checkout -b feature/my-feature

# Make changes and commit
git add .
git commit -m "feat: add new feature"

# Push and create PR
git push origin feature/my-feature
```

## 🔧 Quick Customization

### 1. Project Name
Update in these files:
- `pyproject.toml`: `[project] name`
- `setup.py`: `name` parameter
- `README.md`: Title and references

### 2. Python Version
Update in these files:
- `.python-version`
- `pyproject.toml`: `requires-python`
- `.github/workflows/ci.yml`: version matrix
- `Dockerfile`: base image
- `tox.ini`: envlist

### 3. Line Length
Update in these files:
- `pyproject.toml`: `[tool.black] line-length`
- `.flake8`: `max-line-length`
- `.pylintrc`: `max-line-length`
- `.editorconfig`: `max_line_length`

### 4. Dependencies
Update in these files:
- `requirements.txt`: production dependencies
- `requirements-dev.txt`: development dependencies
- `pyproject.toml`: `dependencies` section

### 5. GitHub Actions
Update in these files:
- `.github/workflows/ci.yml`: workflows
- `.github/dependabot.yml`: reviewers/assignees
- `renovate.json`: assignees/reviewers

## 📝 File Selection Guide

### Minimal Setup (8 files)
- `.gitignore`
- `.editorconfig`
- `pyproject.toml`
- `requirements.txt`
- `requirements-dev.txt`
- `Makefile`
- `.pre-commit-config.yaml`
- `README.md`

### Standard Setup (20 files)
Minimal + 
- `Dockerfile`
- `.dockerignore`
- `docker-compose.yml`
- `.env.example`
- `.github/workflows/ci.yml`
- `.github/dependabot.yml`
- `pytest.ini`
- `mypy.ini`
- `.flake8`
- `CONTRIBUTING.md`
- `LICENSE`
- `CHANGELOG.md`

### Complete Setup (48 files)
All files in the repository

## 🎯 Usage Tips

1. **Start Small**: Begin with minimal setup and add files as needed
2. **Customize**: Don't use files blindly - adjust to your needs
3. **Version Control**: Commit .gitignore first to avoid accidentally committing sensitive files
4. **Documentation**: Update README.md with your project-specific information
5. **CI/CD**: Test GitHub Actions locally before pushing (use act or similar tools)
6. **Pre-commit**: Install hooks early to catch issues before committing
7. **Dependencies**: Keep requirements.txt minimal, use requirements-dev.txt for tooling

## 🔗 External Resources

- [Python Packaging Guide](https://packaging.python.org/)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [GitHub Actions Docs](https://docs.github.com/en/actions)
- [Pre-commit Hooks](https://pre-commit.com/)
- [Conventional Commits](https://www.conventionalcommits.org/)

## ⚡ Keyboard Shortcuts

### Make Commands
- `make` or `make help` - Show all available commands
- `make test` - Run tests
- `make lint` - Run all linters
- `make format` - Format code
- `make clean` - Clean build artifacts

### Pre-commit
- `pre-commit run --all-files` - Run all hooks on all files
- `pre-commit run <hook-id>` - Run specific hook
- `SKIP=<hook-id> git commit` - Skip specific hook for one commit

## 📊 Tool Comparison

### Code Formatters
- **Black**: Opinionated, fast, consistent
- **autopep8**: PEP 8 compliant, less opinionated
- **yapf**: Google style, highly configurable

### Linters
- **Flake8**: Fast, plugin ecosystem
- **Pylint**: Comprehensive, slower
- **Ruff**: Very fast, Rust-based

### Type Checkers
- **MyPy**: Most popular, comprehensive
- **Pyright**: Fast, Microsoft
- **Pyre**: Facebook, focused on performance

### Testing
- **pytest**: Most popular, rich features
- **unittest**: Built-in, standard library
- **nose2**: Extension of unittest

## 🎨 Color Scheme
Most tools support color output:
- ✅ Green: Passed
- ❌ Red: Failed
- ⚠️ Yellow: Warning
- ℹ️ Blue: Info

Enable with:
- `export FORCE_COLOR=1` (general)
- `pytest --color=yes`
- `pylint --output-format=colorized`

---

**Last Updated**: 2025-01-12
