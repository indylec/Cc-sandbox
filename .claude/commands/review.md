Perform a comprehensive code review of the file: {{arg1}}

Your review should cover:

## Security Analysis
- Check for common security vulnerabilities (SQL injection, XSS, CSRF, etc.)
- Identify hardcoded secrets or credentials
- Verify input validation and sanitization
- Check for insecure dependencies or API usage

## Bug Detection
- Look for logic errors and edge cases
- Identify potential null/undefined reference errors
- Check for race conditions or concurrency issues
- Verify error handling completeness

## Code Quality
- Assess code readability and maintainability
- Check for code duplication and opportunities for DRY
- Evaluate naming conventions and clarity
- Review function/method complexity

## Performance
- Identify potential performance bottlenecks
- Look for inefficient algorithms or data structures
- Check for unnecessary computations or redundant operations
- Suggest optimization opportunities

## Best Practices
- Verify adherence to language/framework conventions
- Check for proper separation of concerns
- Assess test coverage requirements
- Review documentation completeness

## Output Format

Structure your feedback as:

### Critical Issues
[List any security vulnerabilities or bugs that must be fixed]

### Improvements
[Suggest code quality and performance enhancements]

### Recommendations
[Provide best practice suggestions and optional improvements]

For each item, include:
- Line number or code snippet
- Clear description of the issue
- Suggested fix or improvement
- Rationale for the change
