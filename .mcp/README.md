# MCP Runtime Directory

This directory isolates TypeScript/Node.js runtime dependencies from the project root.

## Strategy

**Goal:** Keep runtime files (node_modules, package.json) separate from source-controlled project files.

**Implementation:**
- TypeScript language server workspace: `./` (sees entire project)
- Runtime dependencies location: `./.mcp/` (isolated)
- Discovery mechanism: `NODE_PATH=.mcp/node_modules` environment variable

## How It Works

The TypeScript language server is configured with `NODE_PATH` pointing to `.mcp/node_modules`, allowing it to:
1. Analyze TypeScript/JavaScript files in the root project directory
2. Find TypeScript compiler and dependencies in `.mcp/node_modules`
3. Avoid polluting the root directory with Node.js runtime files

## Setup

Run the setup script from the project root:

```bash
.mcp/setup.sh
```

This will:
- Create a Python virtual environment at `.mcp/venv`
- Install Python MCP servers (e.g., `semgrep-mcp`)
- Install Node.js dependencies (TypeScript, language servers)

### Manual Setup

If needed, you can set up components individually:

**Node.js dependencies:**
```bash
cd .mcp
pnpm install
```

**Python dependencies:**
```bash
python3 -m venv .mcp/venv
.mcp/venv/bin/pip install semgrep-mcp
```

TypeScript and other tools will be available via `NODE_PATH` without polluting the root directory.

## Configuration

See `../.mcp.json` for the MCP server configuration with `NODE_PATH` environment variable.
