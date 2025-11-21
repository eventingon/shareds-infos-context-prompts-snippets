# Quick Start Guide

Get started with Context Cache in 5 minutes.

## Installation

```bash
# Clone the repository
git clone https://github.com/eventingon/shareds-infos-context-prompts-snippets.git
cd shareds-infos-context-prompts-snippets

# Install dependencies
npm install
```

## Install Snippets

1. Open VS Code/Cursor
2. Press `Ctrl/Cmd + Shift + P`
3. Type: `Preferences: Configure User Snippets`
4. Choose: `New Global Snippets file...`
5. Copy content from `snippets/vscode-snippets.json`
6. Save

## Basic Usage

### 1. Prepare Context

```bash
npm run cache:prep feature-auth-login
```

### 2. Use in AI Prompts

```bash
# Generate READY prompt (uses cached context)
npm run cmd ready "JWT Login"

# Generate implementation prompt (uses cached context)
npm run cmd implement "JWT Login"

# Generate validation prompt (uses cached context)
npm run cmd validate "JWT Login"
```

### 3. Check Statistics

```bash
npm run cache:stats
```

## Next Steps

- Read the [API Reference](api-reference.md)
- Check [Best Practices](best-practices.md)
- Explore [Advanced Strategies](advanced-strategies.md)

