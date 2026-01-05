Run the project's test suite and provide detailed analysis.

## Test Execution Steps

1. **Identify test framework**: Detect the testing framework used (Jest, pytest, pytest, RSpec, Go test, etc.)

2. **Run tests**: Execute the appropriate test command based on the framework

3. **Analyze results**: Parse test output and identify failures

4. **Provide context**: For each failure, show:
   - Test name and location
   - Failure message and stack trace
   - Relevant code context
   - Related test files

## Failure Analysis

For each failing test:

### Test Details
- Test file and line number
- Test description
- Expected vs actual behavior

### Root Cause
- Analyze why the test is failing
- Identify the code causing the failure
- Consider environmental or setup issues

### Suggested Fixes
- Provide specific code changes to fix the failure
- Explain the reasoning behind each fix
- Consider edge cases that might be missed

### Prevention
- Suggest how to prevent similar failures
- Recommend additional test cases if needed

## Success Summary

If all tests pass:
- Report total number of tests executed
- Highlight test coverage metrics if available
- Note any warnings or deprecations

## Additional Checks

- Verify test isolation (no interdependencies)
- Check for skipped or ignored tests
- Identify slow-running tests
- Suggest performance improvements for test suite

## Output Format

```
TEST RESULTS
============

Status: [PASS/FAIL]
Total: [X] tests
Passed: [X]
Failed: [X]
Skipped: [X]
Duration: [X]s

[If failures exist, provide detailed analysis for each]

RECOMMENDATIONS
===============
[Suggestions for improving tests or fixing failures]
```
