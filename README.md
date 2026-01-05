# Claude Code Sandbox

A comprehensive test repository for Claude Code context management tools, skills, and commands. This repository serves as both a learning resource and a template for setting up Claude Code in your own projects.

## What is This Repository?

This sandbox provides a complete example of how to configure and extend Claude Code with:

- **Custom slash commands** for common development tasks
- **Example hooks** for automation and workflow integration
- **Comprehensive documentation** for skills and best practices
- **Practical templates** you can adapt for your projects

Whether you're new to Claude Code or looking to optimize your setup, this repository demonstrates best practices for context management and workflow automation.

## Repository Structure

```
.
├── README.md                          # This file - getting started guide
├── CLAUDE.md                          # Project context for Claude
├── .claude/
│   ├── settings.json                  # Claude Code configuration
│   ├── commands/                      # Custom slash commands
│   │   ├── review.md                  # Code review command
│   │   ├── test.md                    # Test runner command
│   │   ├── explain.md                 # Code explanation command
│   │   └── refactor.md                # Refactoring assistant
│   └── hooks/
│       └── examples/                  # Example hook templates
│           ├── session-start.sh       # Session initialization
│           └── pre-commit.sh          # Pre-commit checks
└── skills/
    └── README.md                      # Skills documentation
```

## Getting Started

### 1. Explore the Structure

Start by examining the key files:

- **CLAUDE.md**: Review the project context that Claude reads
- **.claude/commands/**: See examples of custom slash commands
- **.claude/hooks/examples/**: Check out automation templates
- **skills/README.md**: Learn about skills vs commands vs hooks

### 2. Try the Commands

This repository includes four custom slash commands:

#### `/review [file_path]`
Performs comprehensive code review covering:
- Security vulnerabilities
- Bug detection
- Code quality
- Performance issues
- Best practices

**Example usage:**
```
/review src/app.js
```

#### `/test`
Runs your project's test suite with:
- Automatic framework detection
- Detailed failure analysis
- Suggested fixes
- Coverage reporting

**Example usage:**
```
/test
```

#### `/explain [file_or_function]`
Provides clear explanations including:
- High-level overview
- Functionality breakdown
- Dependencies and side effects
- Usage examples

**Example usage:**
```
/explain utils/parser.js
/explain calculateTotal
```

#### `/refactor [file_path]`
Analyzes code for refactoring opportunities:
- Code smell detection
- Specific refactoring patterns
- Prioritized improvements
- Step-by-step implementation plan

**Example usage:**
```
/refactor src/legacy/helpers.js
```

### 3. Set Up Hooks (Optional)

The `.claude/hooks/examples/` directory contains template scripts:

**To activate a hook:**

1. Review the example script
2. Customize for your project needs
3. Copy to `.claude/hooks/` (remove `/examples/` from path)
4. Make it executable:
   ```bash
   chmod +x .claude/hooks/session-start.sh
   ```
5. Enable hooks in `.claude/settings.json`:
   ```json
   {
     "hooks": {
       "enabled": true
     }
   }
   ```

**Available hook examples:**

- **session-start.sh**: Runs when a Claude Code session begins
  - Checks environment setup
  - Displays project info
  - Validates dependencies

- **pre-commit.sh**: Runs before git commits
  - Runs linters and formatters
  - Checks for common issues
  - Prevents commits with errors

## Configuration

### .claude/settings.json

This file controls Claude Code behavior:

```json
{
  "description": "Claude Code settings for the sandbox repository",
  "permissions": {
    "allowedDirectories": [],
    "blockedDirectories": [],
    "allowedCommands": [],
    "blockedCommands": []
  },
  "behavior": {
    "autoReadContext": true,
    "respectGitignore": true
  },
  "commands": {
    "enabled": true
  },
  "hooks": {
    "enabled": false
  }
}
```

**Key settings:**

- `permissions`: Control file and command access
- `autoReadContext`: Automatically read CLAUDE.md
- `respectGitignore`: Ignore files in .gitignore
- `commands.enabled`: Enable/disable slash commands
- `hooks.enabled`: Enable/disable automation hooks

## Creating Custom Commands

Slash commands are markdown files in `.claude/commands/` that contain prompts for Claude.

**Basic structure:**

```markdown
Brief description of what the command does.

{{arg1}} - First argument
{{arg2}} - Second argument

## Instructions

Detailed instructions for Claude on how to:
1. Process the input
2. Analyze the code
3. Format the output

## Output Format

Specify the desired output structure.
```

**Best practices:**

- Keep commands focused on single responsibilities
- Use clear, descriptive names
- Provide structured output formats
- Include examples in documentation
- Handle edge cases gracefully

## Creating Hooks

Hooks are shell scripts that run at specific events:

**Hook types:**

- `session-start.sh`: Runs when Claude Code session begins
- `pre-commit.sh`: Runs before git commits
- `post-commit.sh`: Runs after git commits
- Custom hooks as needed

**Best practices:**

- Make hooks idempotent (safe to run multiple times)
- Provide clear, actionable error messages
- Exit with appropriate status codes (0 = success)
- Include helpful comments and documentation
- Test thoroughly before activating

## Skills vs Commands vs Hooks

Understanding when to use each:

| Use Case | Solution | Example |
|----------|----------|---------|
| Single prompt task | Slash Command | Code review, explain function |
| Complex multi-step workflow | Skill | Migration wizard, debugging assistant |
| Automated event response | Hook | Pre-commit checks, session setup |
| Quick information retrieval | Slash Command | Show test results, explain code |
| Interactive guidance | Skill | Refactoring workflow, architecture review |

See `skills/README.md` for detailed information about skills.

## Use Cases

### For Learning

- Study example commands to understand Claude Code capabilities
- Experiment with different prompt structures
- Learn hook automation patterns
- Practice context management

### For Development

- Use as a template for new projects
- Copy and adapt commands for your needs
- Customize hooks for your workflow
- Build your own command library

### For Testing

- Test Claude Code features in isolation
- Experiment with new command ideas
- Validate hook scripts safely
- Benchmark performance

## Tips & Best Practices

### Context Management

1. **Keep CLAUDE.md updated**: Ensure it reflects current project state
2. **Be specific**: Provide relevant details about your project
3. **Organize logically**: Structure information for easy scanning
4. **Update regularly**: Reflect significant changes

### Command Design

1. **Single responsibility**: Each command does one thing well
2. **Clear parameters**: Make arguments obvious and well-documented
3. **Structured output**: Consistent formatting helps readability
4. **Error handling**: Gracefully handle missing or invalid inputs

### Hook Safety

1. **Test thoroughly**: Run hooks manually before activating
2. **Fail gracefully**: Provide helpful error messages
3. **Make reversible**: Avoid destructive operations
4. **Document well**: Explain what each hook does

### Performance

1. **Keep commands focused**: Avoid overly complex prompts
2. **Cache when possible**: Don't repeat expensive operations
3. **Optimize hooks**: Fast execution improves workflow
4. **Monitor token usage**: Be aware of context limits

## Troubleshooting

### Commands Not Working

- Verify `.claude/commands/` directory exists
- Check command file has `.md` extension
- Ensure `commands.enabled: true` in settings.json
- Restart Claude Code session

### Hooks Not Running

- Verify hooks are in `.claude/hooks/` (not `/examples/`)
- Check hooks are executable: `chmod +x .claude/hooks/*.sh`
- Ensure `hooks.enabled: true` in settings.json
- Review hook script for errors

### Permission Issues

- Check `permissions` section in settings.json
- Verify file paths are correct
- Ensure Claude has access to required directories

## Advanced Usage

### Chaining Commands

Combine multiple commands for complex workflows:

```
/review src/api.js
[Review results...]

/refactor src/api.js
[Refactoring suggestions...]

/test
[Verify changes...]
```

### Custom Skills

For complex, multi-step workflows, consider creating custom skills. See `skills/README.md` for details.

### Hook Integration

Integrate hooks with existing tools:

- Run tests in pre-commit hooks
- Format code automatically
- Update documentation
- Notify team of changes

## Contributing

This is a sandbox repository for learning and experimentation. Feel free to:

- Adapt commands for your projects
- Share improvements and new commands
- Report issues or suggestions
- Create pull requests with enhancements

## Resources

- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
- [CLAUDE.md Template](CLAUDE.md)
- [Skills Guide](skills/README.md)

## License

This repository is provided as-is for educational and reference purposes. Adapt and use as needed for your projects.

---

**Quick Start Checklist:**

- [ ] Read CLAUDE.md to understand project context
- [ ] Try each slash command: `/review`, `/test`, `/explain`, `/refactor`
- [ ] Review hook examples in `.claude/hooks/examples/`
- [ ] Customize settings.json for your needs
- [ ] Create your own custom commands
- [ ] Set up hooks for your workflow

**Happy coding with Claude!**
