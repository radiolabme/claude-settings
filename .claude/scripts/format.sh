#!/bin/bash

# Simple file formatting hook for Claude Code
# Formats files based on extension using common formatters

# Read JSON input and extract file path
file_path=$(cat | jq -r '.tool_input.file_path // .tool_response.filePath // empty')

# Skip if no file path or file doesn't exist
if [[ -z "$file_path" ]] || [[ ! -f "$file_path" ]]; then
    exit 0
fi

# Get file extension
ext="${file_path##*.}"

# Format based on extension (only if formatter is installed)
case "$ext" in
    js|jsx|ts|tsx|json|css|html)
        if command -v prettier >/dev/null 2>&1; then
            prettier --write "$file_path" 2>/dev/null && echo "✓ Formatted: $file_path"
        fi
        ;;
    go)
        if command -v gofmt >/dev/null 2>&1; then
            gofmt -w "$file_path" 2>/dev/null && echo "✓ Formatted: $file_path"
        fi
        ;;
    py)
        if command -v black >/dev/null 2>&1; then
            black "$file_path" 2>/dev/null && echo "✓ Formatted: $file_path"
        fi
        ;;
    sh)
        if command -v shfmt >/dev/null 2>&1; then
            shfmt -w "$file_path" 2>/dev/null && echo "✓ Formatted: $file_path"
        fi
        ;;
    rs)
        if command -v rustfmt >/dev/null 2>&1; then
            rustfmt "$file_path" 2>/dev/null && echo "✓ Formatted: $file_path"
        fi
        ;;
    yml|yaml)
        if command -v prettier >/dev/null 2>&1; then
            prettier --write "$file_path" 2>/dev/null && echo "✓ Formatted: $file_path"
        fi
        ;;
    md)
        if command -v prettier >/dev/null 2>&1; then
            prettier --write "$file_path" 2>/dev/null && echo "✓ Formatted: $file_path"
        fi
        ;;
esac

exit 0  # Always succeed, even if no formatter available
