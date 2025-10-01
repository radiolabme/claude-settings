# Semantic Boundary Analyzer Agent

A specialized Claude Code sub-agent for analyzing architectural boundaries and code organization.

## Purpose

The Semantic Boundary Analyzer helps you understand and improve the logical structure of your codebase by:

- Identifying module and component boundaries
- Detecting coupling and cohesion issues
- Finding architectural boundary violations
- Recommending refactoring strategies

## When to Use

Use this agent when you need to:

- **Review architecture** before making significant changes
- **Refactor code** and want to understand current boundaries
- **Assess technical debt** related to code organization
- **Onboard to a codebase** and understand its structure
- **Design new features** that respect existing boundaries
- **Debug cross-cutting concerns** that span multiple modules

## How to Invoke

### Automatic Invocation
Claude Code will automatically delegate to this agent when you ask questions like:
- "Analyze the architecture of this project"
- "What are the boundaries in this codebase?"
- "Is there tight coupling between modules?"
- "Review the code organization"

### Explicit Invocation
You can explicitly request this agent:
```
> Use the semantic-boundary-analyzer to review the src/ directory
```

## What It Analyzes

### 1. Module Boundaries
- Directory structure and file organization
- Import/export patterns
- Package/namespace boundaries
- Public vs private interfaces

### 2. Coupling Issues
- Circular dependencies
- Deep import chains
- Shared mutable state
- Inappropriate cross-boundary access

### 3. Cohesion Assessment
- Related functionality grouping
- Separation of concerns
- Abstraction levels
- Naming consistency

### 4. Boundary Violations
- Leaked implementation details
- Layer violations (e.g., UI accessing database directly)
- Mixed concerns (e.g., business logic in UI)

## Analysis Methodology

The agent follows a systematic 4-phase approach:

1. **Discovery** - Understand project structure using file scanning
2. **Boundary Mapping** - Identify logical groupings and dependencies
3. **Issue Detection** - Find coupling smells and cohesion problems
4. **Recommendation** - Suggest prioritized refactoring strategies

## Example Usage

### Basic Analysis
```
> Analyze the semantic boundaries in my Express.js API
```

The agent will:
1. Map out route handlers, middleware, services, and data layers
2. Check if separation of concerns is maintained
3. Identify any boundary violations
4. Recommend improvements

### Focused Analysis
```
> Use semantic-boundary-analyzer to check if my domain logic is leaking into the UI components
```

The agent will:
1. Examine UI component files
2. Look for business logic patterns
3. Trace dependencies to domain/service layers
4. Report violations with specific file:line references

### Before Refactoring
```
> I want to split the UserService module. Analyze its boundaries first.
```

The agent will:
1. Analyze UserService dependencies and dependents
2. Identify related functionality clusters
3. Suggest how to split while minimizing disruption
4. Show which files will be affected

## Output Format

The agent provides structured reports:

```
## Semantic Boundary Analysis Report

### Architecture Overview
[High-level structure description]

### Identified Boundaries
[List of major modules/layers]

### Key Findings
- Critical issues (must fix)
- Warnings (should fix)
- Suggestions (nice to have)

### Refactoring Priorities
[Ordered list with specific steps]
```

## Tool Access

This agent has access to:
- **Read** - Examine file contents in detail
- **Grep** - Search for patterns across files
- **Glob** - Discover project structure
- **Sequential Thinking** - Complex multi-step architectural analysis

The agent **cannot**:
- Write or modify code (analysis only)
- Execute commands or run tests
- Access network resources

## Best Practices

### For Best Results:

1. **Be specific** about what to analyze:
   - ✅ "Analyze boundaries in src/features/auth/"
   - ❌ "Check my code"

2. **Provide context** about your concerns:
   - ✅ "I'm seeing circular dependencies, find them"
   - ❌ "Something is wrong"

3. **Use for mid-sized to large projects**:
   - Works best with 10+ files
   - Meaningful analysis requires discernible boundaries

4. **Follow up** on recommendations:
   - Ask for clarification on specific findings
   - Request code examples for suggested refactorings
   - Prioritize based on your project needs

### Common Patterns:

```bash
# Architecture review
> Run semantic boundary analysis on the entire project

# Pre-refactor assessment
> Analyze coupling between src/services and src/controllers

# Design validation
> Check if my new feature follows existing boundaries

# Technical debt audit
> Find all boundary violations in the codebase
```

## Configuration

The agent is configured in `.claude/agents/semantic-boundary-analyzer.md`

To customize:
1. Edit the agent file's YAML frontmatter to change tools or model
2. Modify the system prompt to adjust analysis focus
3. Add project-specific patterns or conventions

## Related Resources

- [Sub-agents Documentation](https://docs.claude.com/en/docs/claude-code/sub-agents.md)
- [Architecture Patterns](https://martinfowler.com/architecture/)
- [Code Smells](https://refactoring.guru/refactoring/smells)

## Tips

- **Run early and often** - Don't wait until code is a mess
- **Combine with other tools** - Use with linters, type checkers, and tests
- **Iterate** - Analysis may reveal new questions
- **Document decisions** - Use findings to inform architecture docs
