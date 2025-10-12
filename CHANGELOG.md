# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial collection of modern development configuration files
- Python development configurations (pytest, mypy, pylint, flake8, black, isort)
- Docker and docker-compose setup
- GitHub Actions CI/CD workflow
- Dependabot and Renovate configurations
- Pre-commit hooks
- AI-assisted development configurations (Cursor, Aider)
- VS Code workspace settings and extensions
- Comprehensive documentation (README, CONTRIBUTING, CODE_OF_CONDUCT, SECURITY)

### Changed
- Nothing yet

### Deprecated
- Nothing yet

### Removed
- Nothing yet

### Fixed
- Nothing yet

### Security
- Nothing yet

## [1.0.0] - YYYY-MM-DD

### Added
- Initial release

---

## How to Update This Changelog

When making changes to the project:

1. Add entries under the `[Unreleased]` section
2. Use the following categories:
   - `Added` for new features
   - `Changed` for changes in existing functionality
   - `Deprecated` for soon-to-be removed features
   - `Removed` for now removed features
   - `Fixed` for any bug fixes
   - `Security` for vulnerability fixes

3. When releasing a new version:
   - Create a new version section below `[Unreleased]`
   - Move relevant changes from `[Unreleased]` to the new version
   - Add the release date
   - Update version links at the bottom

Example entry format:
```markdown
### Added
- New feature description [#123](link-to-issue-or-pr)
```
