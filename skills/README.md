# Claude Code Skills

This directory contains documentation and examples for creating custom skills in Claude Code.

## What are Skills?

Skills are specialized capabilities that extend Claude Code's functionality for specific domains or tasks. They provide:

- **Domain expertise**: Deep knowledge about specific frameworks, languages, or tools
- **Task automation**: Streamlined workflows for complex operations
- **Context awareness**: Understanding of project-specific patterns and conventions
- **Interactive guidance**: Step-by-step assistance for multi-stage processes

Unlike slash commands (which are single prompts), skills can involve multiple interactions and maintain context throughout a session.

## Skills vs Commands vs Hooks

| Feature | Skills | Slash Commands | Hooks |
|---------|--------|---------------|-------|
| Complexity | Multi-step, interactive | Single prompt | Automated script |
| Use case | Complex workflows | Quick tasks | Event automation |
| State | Maintains context | Stateless | Script execution |
| Examples | Migration wizard, debugging assistant | Code review, explain | Pre-commit, session-start |

## Built-in Skills

Claude Code includes several built-in skills:

- **session-start-hook**: Creating and developing startup hooks for Claude Code
- Additional skills may be available depending on your installation

## Creating Custom Skills

Skills are more advanced than slash commands and typically require:

1. **Clear scope**: Define what the skill will accomplish
2. **Interaction model**: Plan the conversation flow
3. **Context requirements**: Identify what information is needed
4. **Error handling**: Handle edge cases gracefully

### Skill Design Principles

1. **Single Responsibility**: Each skill should focus on one domain or task
2. **Progressive Disclosure**: Start simple, add complexity as needed
3. **Context Awareness**: Understand the project structure and conventions
4. **User Guidance**: Provide clear next steps and options
5. **Error Recovery**: Help users fix problems when they occur

## Skill Use Cases

### Development Workflows

- **Migration Assistant**: Guide through framework or library upgrades
- **Refactoring Wizard**: Plan and execute large-scale code changes
- **Architecture Review**: Analyze and improve system design
- **Performance Optimization**: Identify and fix bottlenecks

### Testing & Quality

- **Test Generator**: Create comprehensive test suites
- **Bug Hunter**: Systematic debugging assistance
- **Security Auditor**: Comprehensive security analysis
- **Code Coverage**: Improve test coverage systematically

### Documentation

- **API Documentation**: Generate API docs from code
- **Tutorial Creator**: Build step-by-step guides
- **Architecture Diagrams**: Create system documentation
- **Changelog Generator**: Compile release notes

### DevOps & Infrastructure

- **Deployment Assistant**: Guide through deployment processes
- **Configuration Manager**: Manage environment configs
- **Monitoring Setup**: Configure logging and metrics
- **CI/CD Pipeline**: Set up automated workflows

## Example: Custom Skill Concept

Here's a conceptual example of a debugging skill:

```markdown
# Debugging Assistant Skill

## Purpose
Systematically debug issues by gathering information, forming hypotheses, and testing solutions.

## Workflow

1. **Problem Identification**
   - What's the observed behavior?
   - What's the expected behavior?
   - How to reproduce?

2. **Information Gathering**
   - Check logs and error messages
   - Review recent changes
   - Examine related code

3. **Hypothesis Formation**
   - List possible causes
   - Rank by likelihood
   - Identify tests for each

4. **Testing & Validation**
   - Test each hypothesis
   - Gather additional data
   - Narrow down root cause

5. **Solution Implementation**
   - Propose fix
   - Implement changes
   - Verify resolution
   - Add regression tests

6. **Prevention**
   - Identify how to prevent recurrence
   - Suggest monitoring or tests
   - Document lessons learned
```

## Best Practices

### For Skill Creators

1. **Start with User Needs**: What problem does this solve?
2. **Design the Conversation**: Map out the interaction flow
3. **Provide Examples**: Show typical usage patterns
4. **Handle Edge Cases**: Plan for unexpected inputs
5. **Test Thoroughly**: Try the skill on real projects
6. **Document Well**: Explain purpose, usage, and limitations

### For Skill Users

1. **Understand the Scope**: Know what the skill can and can't do
2. **Provide Context**: Give the skill relevant project information
3. **Follow the Flow**: Let the skill guide the process
4. **Give Feedback**: If the skill isn't working, explain why
5. **Iterate**: Skills often require multiple passes to refine

## Skill Development Tips

- **Keep it focused**: Better to do one thing well than many things poorly
- **Make it interactive**: Ask clarifying questions rather than making assumptions
- **Preserve flexibility**: Allow users to deviate from the standard flow
- **Include examples**: Show concrete usage scenarios
- **Plan for failure**: Help users recover when things go wrong

## Advanced Concepts

### Skill Composition

Skills can work together:
- A testing skill might use a code review skill
- A deployment skill might incorporate a security audit
- A refactoring skill might use a test generation skill

### Context Accumulation

Skills maintain context across interactions:
- Remember previous answers
- Build on earlier decisions
- Reference past conversations

### Adaptive Behavior

Skills can adjust based on:
- Project type and structure
- User experience level
- Previous interactions
- Available tools and frameworks

## Resources

- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
- [Custom Commands Guide](.claude/commands/)
- [Hooks Documentation](.claude/hooks/examples/)

## Contributing

If you create useful skills:

1. Document the skill's purpose and usage
2. Include examples and test cases
3. Note any dependencies or requirements
4. Consider sharing with the community

## Examples in This Repository

This sandbox repository focuses on slash commands and hooks. For skill examples, check:

- Built-in skills via the Skill tool
- Community-contributed skills
- Official Claude Code skill repository

---

**Note**: Skill development is an advanced topic. Start with slash commands and hooks to understand Claude Code's capabilities before creating complex skills.
