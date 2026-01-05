# Claude Code Sandbox

A test repository for Claude Code context management tools, skills, and commands.

## Project Overview

This repository serves as a comprehensive sandbox environment for testing and demonstrating Claude Code's context management capabilities. It includes:

- Custom slash commands for common development tasks
- Example hooks for automation and workflow integration
- Skills documentation and examples
- Best practices for Claude Code configuration

The goal is to provide a practical template that can be adapted for real-world projects.

## Development Guidelines

### Code Organization

- Keep commands focused on single responsibilities
- Make hooks idempotent and safe to run multiple times
- Document all custom commands and skills thoroughly
- Use meaningful file and directory names

### Best Practices

1. **Context Management**: Provide Claude with relevant context through CLAUDE.md
2. **Command Design**: Create reusable, parameterized commands
3. **Hook Safety**: Ensure hooks fail gracefully and provide clear error messages
4. **Documentation**: Keep README and command descriptions up to date

### File Structure

```
.
├── CLAUDE.md                          # This file - project context
├── README.md                          # User-facing documentation
├── .claude/
│   ├── settings.json                  # Claude Code configuration
│   ├── commands/                      # Custom slash commands
│   │   ├── review.md
│   │   ├── test.md
│   │   ├── explain.md
│   │   └── refactor.md
│   └── hooks/
│       └── examples/                  # Example hook templates
│           ├── session-start.sh
│           └── pre-commit.sh
└── skills/
    └── README.md                      # Skills documentation
```

## Available Commands

### /review [file_path]
Performs comprehensive code review of the specified file, checking for bugs, security issues, and improvement opportunities.

### /test
Runs the project's test suite and provides detailed failure analysis with suggested fixes.

### /explain [file_or_function]
Provides clear explanations of code functionality, including dependencies and side effects.

### /refactor [file_path]
Analyzes code for refactoring opportunities and suggests specific patterns to improve structure while preserving behavior.

## Testing Guidelines

### Running Tests

Use the `/test` command to run the test suite. The command will:
- Execute all tests in the project
- Report failures with context
- Suggest potential fixes

### Writing Tests

- Write tests that are isolated and repeatable
- Use descriptive test names that explain intent
- Include both positive and negative test cases
- Mock external dependencies appropriately

## Hook Usage

Hooks are located in `.claude/hooks/examples/` as templates. To use them:

1. Review the example hook scripts
2. Customize for your project needs
3. Move to `.claude/hooks/` to activate
4. Ensure hooks are executable: `chmod +x .claude/hooks/*.sh`

## Skills

Skills are specialized capabilities that extend Claude Code's functionality. See `skills/README.md` for detailed documentation on creating and using custom skills.

## Configuration

Project settings are managed in `.claude/settings.json`. This includes:
- Permission configurations
- Custom behavior settings
- Environment-specific options

Review and modify settings based on your project requirements.
