# Contributing Guidelines

Thank you for your interest in contributing to this project! This document provides guidelines and instructions for contributing.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Process](#development-process)
- [Coding Standards](#coding-standards)
- [Testing](#testing)
- [Pull Request Process](#pull-request-process)
- [Reporting Issues](#reporting-issues)

## Code of Conduct

Please read and follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## Getting Started

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/your-username/repository-name.git
   cd repository-name
   ```
3. **Set up development environment**:
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   pip install -r requirements-dev.txt
   ```
4. **Install pre-commit hooks**:
   ```bash
   pre-commit install
   ```

## Development Process

1. **Create a new branch** for your feature or bugfix:
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/your-bugfix-name
   ```

2. **Make your changes** following the coding standards below

3. **Write or update tests** for your changes

4. **Run tests locally**:
   ```bash
   make test
   ```

5. **Run linters**:
   ```bash
   make lint
   ```

6. **Commit your changes** with clear, descriptive commit messages:
   ```bash
   git commit -m "feat: add new feature"
   # or
   git commit -m "fix: resolve bug in module"
   ```

   Follow [Conventional Commits](https://www.conventionalcommits.org/) format:
   - `feat:` for new features
   - `fix:` for bug fixes
   - `docs:` for documentation changes
   - `test:` for test changes
   - `chore:` for maintenance tasks
   - `refactor:` for code refactoring

7. **Push to your fork**:
   ```bash
   git push origin feature/your-feature-name
   ```

8. **Open a Pull Request** on GitHub

## Coding Standards

### Python

- Follow [PEP 8](https://pep8.org/) style guide
- Use [Black](https://black.readthedocs.io/) for code formatting (line length: 88)
- Use [isort](https://pycqa.github.io/isort/) for import sorting
- Use type hints wherever possible
- Write docstrings for all public modules, functions, classes, and methods (Google style)

### General

- Use meaningful variable and function names
- Keep functions small and focused on a single task
- Add comments for complex logic
- Avoid premature optimization
- Write self-documenting code

## Testing

- Write unit tests for all new features
- Maintain or improve code coverage
- Test edge cases and error conditions
- Use descriptive test names

Run tests:
```bash
# All tests
make test

# With coverage
make test-coverage

# Specific test file
pytest tests/test_specific.py

# Specific test
pytest tests/test_specific.py::test_function_name
```

## Pull Request Process

1. **Update documentation** if needed
2. **Add tests** for new features
3. **Ensure all tests pass** and code meets quality standards
4. **Update CHANGELOG.md** if applicable
5. **Fill out the PR template** completely
6. **Request review** from maintainers
7. **Address review comments** promptly
8. **Squash commits** if requested

### PR Checklist

- [ ] Code follows the project's style guidelines
- [ ] Self-review of code completed
- [ ] Comments added for complex code
- [ ] Documentation updated
- [ ] Tests added/updated and passing
- [ ] No new warnings generated
- [ ] Dependent changes merged and published

## Reporting Issues

### Bug Reports

When reporting bugs, please include:

- **Clear title** describing the issue
- **Description** of the bug
- **Steps to reproduce** the behavior
- **Expected behavior**
- **Actual behavior**
- **Screenshots** if applicable
- **Environment details** (OS, Python version, etc.)
- **Additional context**

### Feature Requests

When requesting features, please include:

- **Clear title** describing the feature
- **Problem description** - what problem does this solve?
- **Proposed solution** - how should it work?
- **Alternatives considered** - what other solutions did you consider?
- **Additional context**

## Development Tools

### Makefile Targets

```bash
make help           # Show all available targets
make install        # Install dependencies
make test           # Run tests
make lint           # Run linters
make format         # Format code
make clean          # Remove build artifacts
make build          # Build the project
```

### Pre-commit Hooks

Pre-commit hooks run automatically before each commit:

- Trailing whitespace removal
- File end fixer
- YAML/JSON validation
- Code formatting (Black, isort)
- Linting (Flake8)
- Type checking (MyPy)
- Security checks (Bandit)

Run manually:
```bash
pre-commit run --all-files
```

## Questions?

If you have questions, feel free to:

- Open a discussion on GitHub Discussions
- Open an issue for clarification
- Contact the maintainers

Thank you for contributing! 🎉
