#!/bin/bash

# Cleanup orphaned MCP language server processes
# These can accumulate when VSCode extension crashes or reloads
# Only kills processes with parent PID = 1 (orphaned by init/launchd)

# Find orphaned MCP processes (parent PID = 1)
ORPHANED_PIDS=$(ps -o pid=,ppid=,command= | grep -E "mcp-language-server.*workspace" | grep -v grep | awk '$2 == 1 {print $1}')

if [ -n "$ORPHANED_PIDS" ]; then
    ORPHANED_COUNT=$(echo "$ORPHANED_PIDS" | wc -l | xargs)
    echo "🧹 Found $ORPHANED_COUNT orphaned MCP language server processes. Cleaning up..."
    echo "$ORPHANED_PIDS" | xargs kill 2>/dev/null
    echo "✅ Cleanup complete"
else
    echo "✓ No orphaned MCP processes found"
fi
