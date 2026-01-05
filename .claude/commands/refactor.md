Analyze the code in {{arg1}} for refactoring opportunities.

## Refactoring Analysis

### 1. Code Smell Detection

Identify common code smells:
- **Long methods/functions**: Functions doing too much
- **Large classes**: Classes with too many responsibilities
- **Duplicate code**: Repeated logic that should be extracted
- **Long parameter lists**: Functions with too many parameters
- **Feature envy**: Methods using more data from other classes
- **Data clumps**: Groups of variables that appear together
- **Primitive obsession**: Overuse of primitives instead of objects
- **Switch statements**: Complex conditionals that could be polymorphic
- **Lazy classes**: Classes that don't do enough to justify existence
- **Speculative generality**: Unused abstraction layers

### 2. Suggested Refactoring Patterns

For each issue identified, suggest specific patterns:

**Extract Method**
- When: Long functions or duplicate code
- How: Extract code into named methods
- Benefit: Improved readability and reusability

**Extract Class**
- When: Class has multiple responsibilities
- How: Move related methods and data to new class
- Benefit: Better separation of concerns

**Introduce Parameter Object**
- When: Long parameter lists
- How: Group parameters into object
- Benefit: More maintainable function signatures

**Replace Conditional with Polymorphism**
- When: Complex switch/if-else on type
- How: Use inheritance or composition
- Benefit: More extensible and maintainable

**Simplify Conditional**
- When: Complex boolean logic
- How: Extract conditions to named methods
- Benefit: Clearer intent and easier testing

**Replace Magic Numbers with Constants**
- When: Unexplained literal values
- How: Define named constants
- Benefit: Self-documenting code

**Compose Method**
- When: Method does multiple things
- How: Break into single-purpose methods
- Benefit: Each method does one thing well

### 3. Refactoring Proposal

For each refactoring opportunity:

**Current State**
```
[Show current code snippet]
```

**Issue**: [Describe the problem]

**Proposed Refactoring**
```
[Show refactored code]
```

**Benefits**:
- [List specific improvements]

**Risks**:
- [Note any potential issues or breaking changes]

**Testing Strategy**:
- [Suggest how to verify behavior is preserved]

### 4. Prioritization

Rank refactorings by:
1. **Critical**: Security issues or bugs
2. **High**: Major maintainability improvements
3. **Medium**: Code quality enhancements
4. **Low**: Nice-to-have improvements

### 5. Implementation Steps

Provide a safe refactoring sequence:
1. [First refactoring - safest change]
2. [Second refactoring - builds on first]
3. [Continue in order of increasing complexity]

For each step:
- Ensure tests pass before proceeding
- Commit after each successful refactoring
- Verify no behavior changes

### 6. Architectural Improvements

Consider larger structural changes:
- Module organization
- Dependency direction
- Abstraction levels
- Interface design
- Error handling strategy

## Refactoring Principles

Follow these guidelines:
- **Preserve behavior**: No functional changes during refactoring
- **Small steps**: Make incremental changes
- **Test continuously**: Verify tests pass after each change
- **One refactoring at a time**: Don't mix multiple patterns
- **Keep code working**: Never break the build

## Output Format

```
REFACTORING ANALYSIS
====================

SUMMARY
- [X] code smells detected
- [Y] refactoring opportunities
- Estimated complexity: [Low/Medium/High]

CRITICAL ISSUES
[Issues that should be addressed immediately]

RECOMMENDED REFACTORINGS
[Prioritized list with code examples]

IMPLEMENTATION PLAN
[Step-by-step refactoring sequence]
```
