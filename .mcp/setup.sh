#!/bin/bash
set -e

# MCP Setup Script
# This script installs all MCP dependencies

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Setting up MCP servers..."

# Create Python virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo "Creating Python virtual environment..."
    python3 -m venv venv
fi

# Install Python MCP servers
echo "Installing Python MCP servers (semgrep-mcp)..."
./venv/bin/pip install --upgrade pip
./venv/bin/pip install semgrep-mcp

# Install Node.js dependencies
if [ -f "package.json" ]; then
    echo "Installing Node.js dependencies..."
    pnpm install
fi

echo "✓ MCP setup complete!"
