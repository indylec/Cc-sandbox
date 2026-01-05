#!/bin/bash
#
# Pre-Commit Hook Example
# ========================
# This is a template for a pre-commit hook that runs before git commits.
#
# To activate this hook:
# 1. Review and customize the script for your project
# 2. Copy to .claude/hooks/pre-commit.sh
# 3. Make it executable: chmod +x .claude/hooks/pre-commit.sh
# 4. Enable hooks in .claude/settings.json
#
# This hook is useful for:
# - Running linters and formatters
# - Executing tests
# - Checking for common issues
# - Preventing commits with errors

set -e  # Exit on error (will abort commit)

echo "===================================================="
echo "  Running pre-commit checks"
echo "===================================================="
echo ""

# Track if any checks fail
CHECKS_FAILED=0

# Function to print colored output
print_status() {
    local status=$1
    local message=$2
    if [ "$status" = "ok" ]; then
        echo "✓ $message"
    elif [ "$status" = "fail" ]; then
        echo "✗ $message"
        CHECKS_FAILED=1
    elif [ "$status" = "skip" ]; then
        echo "⊘ $message"
    else
        echo "  $message"
    fi
}

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Get list of staged files
STAGED_FILES=$(git diff --cached --name-only --diff-filter=ACM)

if [ -z "$STAGED_FILES" ]; then
    print_status "skip" "No files staged for commit"
    exit 0
fi

echo "Staged files:"
echo "$STAGED_FILES" | sed 's/^/  - /'
echo ""

# ============================================================
# JavaScript/TypeScript checks
# ============================================================

JS_FILES=$(echo "$STAGED_FILES" | grep -E '\.(js|jsx|ts|tsx)$' || true)

if [ -n "$JS_FILES" ]; then
    echo "JavaScript/TypeScript Checks:"
    echo "-----------------------------"

    # ESLint
    if [ -f ".eslintrc.js" ] || [ -f ".eslintrc.json" ] || [ -f "eslint.config.js" ]; then
        if command_exists eslint; then
            echo "Running ESLint..."
            if echo "$JS_FILES" | xargs eslint --max-warnings=0; then
                print_status "ok" "ESLint passed"
            else
                print_status "fail" "ESLint found issues"
            fi
        else
            print_status "skip" "ESLint not installed"
        fi
    fi

    # Prettier
    if [ -f ".prettierrc" ] || [ -f ".prettierrc.json" ] || [ -f "prettier.config.js" ]; then
        if command_exists prettier; then
            echo "Running Prettier..."
            if echo "$JS_FILES" | xargs prettier --check; then
                print_status "ok" "Prettier formatting correct"
            else
                print_status "fail" "Prettier found formatting issues"
                echo "  Run: prettier --write <files>"
            fi
        else
            print_status "skip" "Prettier not installed"
        fi
    fi

    # TypeScript type checking
    if [ -f "tsconfig.json" ] && command_exists tsc; then
        echo "Running TypeScript compiler..."
        if tsc --noEmit; then
            print_status "ok" "TypeScript type check passed"
        else
            print_status "fail" "TypeScript type errors found"
        fi
    fi

    echo ""
fi

# ============================================================
# Python checks
# ============================================================

PY_FILES=$(echo "$STAGED_FILES" | grep -E '\.py$' || true)

if [ -n "$PY_FILES" ]; then
    echo "Python Checks:"
    echo "--------------"

    # Black formatter
    if command_exists black; then
        echo "Running Black..."
        if echo "$PY_FILES" | xargs black --check; then
            print_status "ok" "Black formatting correct"
        else
            print_status "fail" "Black found formatting issues"
            echo "  Run: black <files>"
        fi
    fi

    # Flake8 linter
    if command_exists flake8; then
        echo "Running Flake8..."
        if echo "$PY_FILES" | xargs flake8; then
            print_status "ok" "Flake8 passed"
        else
            print_status "fail" "Flake8 found issues"
        fi
    fi

    # Pylint
    if command_exists pylint; then
        echo "Running Pylint..."
        if echo "$PY_FILES" | xargs pylint; then
            print_status "ok" "Pylint passed"
        else
            print_status "fail" "Pylint found issues"
        fi
    fi

    # MyPy type checking
    if command_exists mypy; then
        echo "Running MyPy..."
        if echo "$PY_FILES" | xargs mypy; then
            print_status "ok" "MyPy type check passed"
        else
            print_status "fail" "MyPy found type errors"
        fi
    fi

    echo ""
fi

# ============================================================
# General checks
# ============================================================

echo "General Checks:"
echo "---------------"

# Check for merge conflict markers
if echo "$STAGED_FILES" | xargs grep -l "^<<<<<<< " >/dev/null 2>&1; then
    print_status "fail" "Merge conflict markers found"
else
    print_status "ok" "No merge conflict markers"
fi

# Check for debugging statements
DEBUG_PATTERNS="console\.log|debugger|pdb\.set_trace|binding\.pry|var_dump"
if echo "$STAGED_FILES" | xargs grep -n -E "$DEBUG_PATTERNS" >/dev/null 2>&1; then
    print_status "fail" "Debugging statements found (console.log, debugger, etc.)"
    echo "$STAGED_FILES" | xargs grep -n -E "$DEBUG_PATTERNS" | sed 's/^/  /'
else
    print_status "ok" "No debugging statements found"
fi

# Check for trailing whitespace
if echo "$STAGED_FILES" | xargs grep -l " $" >/dev/null 2>&1; then
    print_status "fail" "Trailing whitespace found"
else
    print_status "ok" "No trailing whitespace"
fi

# Check for large files (>5MB)
LARGE_FILES=$(echo "$STAGED_FILES" | while read -r file; do
    if [ -f "$file" ]; then
        SIZE=$(stat -f%z "$file" 2>/dev/null || stat -c%s "$file" 2>/dev/null || echo 0)
        if [ "$SIZE" -gt 5242880 ]; then
            echo "$file ($((SIZE / 1024 / 1024))MB)"
        fi
    fi
done)

if [ -n "$LARGE_FILES" ]; then
    print_status "fail" "Large files detected (>5MB):"
    echo "$LARGE_FILES" | sed 's/^/  /'
else
    print_status "ok" "No large files"
fi

# Check for secrets or sensitive data
SECRETS_PATTERNS="(password|secret|api_key|private_key|token).*=.*['\"][^'\"]+['\"]"
if echo "$STAGED_FILES" | xargs grep -i -n -E "$SECRETS_PATTERNS" >/dev/null 2>&1; then
    print_status "fail" "Potential secrets found - review carefully:"
    echo "$STAGED_FILES" | xargs grep -i -n -E "$SECRETS_PATTERNS" | sed 's/^/  /'
else
    print_status "ok" "No obvious secrets detected"
fi

echo ""

# ============================================================
# Run tests (optional - can be slow)
# ============================================================

# Uncomment to run tests before each commit
# echo "Running tests:"
# echo "--------------"
# if [ -f "package.json" ] && command_exists npm; then
#     if npm test; then
#         print_status "ok" "Tests passed"
#     else
#         print_status "fail" "Tests failed"
#     fi
# fi

# ============================================================
# Final result
# ============================================================

echo "===================================================="
if [ $CHECKS_FAILED -eq 0 ]; then
    echo "  ✓ All checks passed - proceeding with commit"
    echo "===================================================="
    exit 0
else
    echo "  ✗ Some checks failed - commit aborted"
    echo "===================================================="
    echo ""
    echo "Fix the issues above and try again."
    echo "To skip these checks, use: git commit --no-verify"
    exit 1
fi
