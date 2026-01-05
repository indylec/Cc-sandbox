#!/bin/bash
#
# Session Start Hook Example
# ==========================
# This is a template for a session-start hook that runs when a Claude Code session begins.
#
# To activate this hook:
# 1. Review and customize the script for your project
# 2. Copy to .claude/hooks/session-start.sh
# 3. Make it executable: chmod +x .claude/hooks/session-start.sh
# 4. Enable hooks in .claude/settings.json
#
# This hook is useful for:
# - Checking project dependencies and environment setup
# - Displaying helpful project information
# - Validating required tools are installed
# - Setting up development environment

set -e  # Exit on error

echo "===================================================="
echo "  Claude Code Session Starting"
echo "===================================================="
echo ""

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to print colored output
print_status() {
    local status=$1
    local message=$2
    if [ "$status" = "ok" ]; then
        echo "✓ $message"
    elif [ "$status" = "warn" ]; then
        echo "⚠ $message"
    elif [ "$status" = "error" ]; then
        echo "✗ $message"
    else
        echo "  $message"
    fi
}

# Display project information
echo "Project Information:"
echo "--------------------"
if [ -f "package.json" ]; then
    PROJECT_NAME=$(grep -m 1 '"name"' package.json | sed 's/.*: "\(.*\)".*/\1/')
    print_status "info" "Project: $PROJECT_NAME"
fi

# Check Git status
if [ -d ".git" ]; then
    BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")
    print_status "info" "Git branch: $BRANCH"

    # Check for uncommitted changes
    if ! git diff-index --quiet HEAD -- 2>/dev/null; then
        print_status "warn" "Uncommitted changes detected"
    fi
fi

echo ""
echo "Environment Checks:"
echo "-------------------"

# Check for common development tools
# Customize this section based on your project's requirements

if command_exists node; then
    NODE_VERSION=$(node --version)
    print_status "ok" "Node.js: $NODE_VERSION"
else
    print_status "warn" "Node.js not found"
fi

if command_exists npm; then
    NPM_VERSION=$(npm --version)
    print_status "ok" "npm: v$NPM_VERSION"
fi

if command_exists python3; then
    PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
    print_status "ok" "Python: $PYTHON_VERSION"
fi

if command_exists docker; then
    print_status "ok" "Docker: installed"
fi

if command_exists git; then
    GIT_VERSION=$(git --version | cut -d' ' -f3)
    print_status "ok" "Git: $GIT_VERSION"
fi

# Check for project-specific dependencies
echo ""
echo "Dependency Checks:"
echo "------------------"

if [ -f "package.json" ] && [ -d "node_modules" ]; then
    print_status "ok" "Node modules installed"
elif [ -f "package.json" ]; then
    print_status "warn" "package.json found but node_modules missing - run 'npm install'"
fi

if [ -f "requirements.txt" ]; then
    if [ -d "venv" ] || [ -d ".venv" ]; then
        print_status "ok" "Python virtual environment detected"
    else
        print_status "warn" "requirements.txt found but no venv detected"
    fi
fi

if [ -f "Gemfile" ]; then
    if command_exists bundle; then
        print_status "ok" "Bundler available"
    else
        print_status "warn" "Gemfile found but bundler not installed"
    fi
fi

# Display helpful commands
echo ""
echo "Available Custom Commands:"
echo "--------------------------"
if [ -d ".claude/commands" ]; then
    for cmd in .claude/commands/*.md; do
        if [ -f "$cmd" ]; then
            CMD_NAME=$(basename "$cmd" .md)
            print_status "info" "/$(basename "$cmd" .md)"
        fi
    done
fi

# Display project-specific help
echo ""
echo "Quick Start:"
echo "------------"
print_status "info" "Review CLAUDE.md for project context"
print_status "info" "Check README.md for setup instructions"
print_status "info" "Use /help to see all available commands"

echo ""
echo "===================================================="
echo "  Session initialized successfully"
echo "===================================================="
echo ""

# Exit with success
exit 0
