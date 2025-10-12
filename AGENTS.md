# GitHub Copilot Agents

This document describes the custom agents available in this project for GitHub Copilot.

## What are Agents?

GitHub Copilot Agents are specialized assistants that can help with specific tasks in your project. They can be configured to have expertise in particular areas or workflows.

## Available Agents

### General Purpose Agent
- **Purpose**: Handles general coding tasks and questions
- **Capabilities**: 
  - Code generation and modification
  - Bug fixes
  - Code review
  - Documentation

## Creating Custom Agents

Custom agents can be defined in the `.github/agents/` directory. Each agent is defined by a YAML configuration file that specifies:

- Agent name and description
- Specialized knowledge areas
- Custom instructions
- Tools and capabilities

## Using Agents

To use an agent in GitHub Copilot:
1. Open the Copilot chat
2. Type `@agent-name` followed by your question or request
3. The specialized agent will respond based on its configuration

## Best Practices

- Keep agent configurations focused on specific domains
- Document agent capabilities clearly
- Update agent instructions as project needs evolve
- Test agent responses regularly to ensure quality

## See Also

- [GitHub Copilot Documentation](https://docs.github.com/en/copilot)
- [.github/copilot-instructions.md](/.github/copilot-instructions.md) - Project-specific Copilot instructions
