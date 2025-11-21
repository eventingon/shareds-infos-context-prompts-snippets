# Contributing Guide

Thank you for your interest in contributing to **Context Cache Strategy**! 🎉

This project helps developers save **30-40% on AI token costs** and **20-30% of their time**. Your contributions help make this tool better for everyone!

## 🌟 Ways to Contribute

### 1. Report Bugs 🐛
Found an issue? Help us fix it:
- Check if the issue already exists
- Create a detailed bug report with:
  - Steps to reproduce
  - Expected vs actual behavior
  - Environment details (OS, Node version, etc.)
  - Error messages or screenshots

### 2. Suggest Features 💡
Have an idea to improve the project?
- Start a [Discussion](https://github.com/eventingon/shareds-infos-context-prompts-snippets/discussions)
- Describe the feature and its benefits
- Explain how it would work

### 3. Improve Documentation 📝
Documentation is crucial! Help others understand:
- Fix typos or unclear explanations
- Add examples or use cases
- Translate to other languages
- Create tutorials or guides

### 4. Submit Code Changes 🔧
Fix bugs, add features, or improve code quality:
- Follow the contribution process below
- Write clean, maintainable code
- Add tests when applicable
- Update documentation

### 5. Spread the Word 📢
- ⭐ Star the repository
- 🐦 Share on social media
- 💬 Tell your colleagues
- 📝 Write blog posts or articles

## 🚀 Contribution Process

### Step 1: Fork the Repository

1. Click the "Fork" button on GitHub
2. Clone your fork:
   ```bash
   git clone https://github.com/YOUR_USERNAME/shareds-infos-context-prompts-snippets.git
   cd shareds-infos-context-prompts-snippets
   ```

### Step 2: Set Up Development Environment

```bash
# Install dependencies
npm install

# Run tests (if available)
npm test

# Verify everything works
npm run cache:stats
```

### Step 3: Create a Branch

```bash
# Create a new branch for your changes
git checkout -b feature/your-feature-name
# or
git checkout -b fix/bug-description
# or
git checkout -b docs/improvement-description
```

**Branch naming:**
- `feature/` - New features
- `fix/` - Bug fixes
- `docs/` - Documentation changes
- `refactor/` - Code refactoring
- `test/` - Test additions/changes

### Step 4: Make Your Changes

- Follow the existing code style
- Write clear, self-documenting code
- Add comments for complex logic
- Update relevant documentation
- Add tests for new features

### Step 5: Commit Your Changes

Use [Conventional Commits](https://www.conventionalcommits.org/):

```bash
feat: add new caching strategy
fix: resolve memory leak in context cache
docs: update quick start guide
refactor: simplify context retrieval logic
test: add unit tests for cache expiration
```

**Commit types:**
- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation only
- `style:` - Code style (formatting, etc.)
- `refactor:` - Code refactoring
- `test:` - Adding/updating tests
- `chore:` - Maintenance tasks

### Step 6: Push and Create Pull Request

```bash
# Push your branch
git push origin feature/your-feature-name
```

Then:
1. Go to the repository on GitHub
2. Click "New Pull Request"
3. Fill out the PR template
4. Link any related issues
5. Request review if needed

## 📋 Pull Request Guidelines

### PR Title
Use conventional commit format:
```
feat: Add support for Redis cache backend
fix: Resolve token counting issue
```

### PR Description
Include:
- **What** - What does this PR do?
- **Why** - Why is this change needed?
- **How** - How does it work?
- **Testing** - How was it tested?
- **Screenshots** - If UI changes

### Code Review
- Address review comments promptly
- Keep PRs focused and small when possible
- Update documentation if needed
- Ensure all tests pass

## 🎨 Code Style

### TypeScript
- Use TypeScript strict mode
- Follow existing patterns
- Use meaningful variable names
- Add JSDoc comments for public APIs

### Formatting
- Use 2 spaces for indentation
- Use single quotes for strings
- Add trailing commas
- Keep lines under 100 characters when possible

### Example:
```typescript
/**
 * Saves context to cache with TTL
 * @param key - Cache key
 * @param context - Context data to cache
 * @param ttl - Time to live in seconds (default: 3600)
 */
async save(key: string, context: ContextData, ttl: number = 3600): Promise<void> {
  // Implementation
}
```

## 📚 Documentation Standards

- Update README.md if adding features
- Add examples for new functionality
- Update API reference if changing APIs
- Include usage examples in code comments

## ✅ Checklist Before Submitting

- [ ] Code follows the project style
- [ ] Self-review completed
- [ ] Comments added for complex code
- [ ] Documentation updated
- [ ] No console.logs or debug code
- [ ] Tests pass (if applicable)
- [ ] Commit messages follow conventions
- [ ] PR description is clear and complete

## 🐛 Reporting Bugs

Use the GitHub issue template and include:

1. **Description** - Clear description of the bug
2. **Steps to Reproduce** - Detailed steps
3. **Expected Behavior** - What should happen
4. **Actual Behavior** - What actually happens
5. **Environment**:
   - OS and version
   - Node.js version
   - Package versions
6. **Screenshots/Logs** - If applicable

## 💡 Suggesting Features

When suggesting features:
1. Check if it's already requested
2. Explain the problem it solves
3. Describe the proposed solution
4. Discuss alternatives considered
5. Show how it benefits users

## 🤝 Code of Conduct

- Be respectful and inclusive
- Welcome newcomers
- Focus on constructive feedback
- Help others learn and grow

## ❓ Questions?

- Open an [Issue](https://github.com/eventingon/shareds-infos-context-prompts-snippets/issues)
- Start a [Discussion](https://github.com/eventingon/shareds-infos-context-prompts-snippets/discussions)
- Check existing documentation

## 🙏 Thank You!

Your contributions make this project better for everyone. Whether you're fixing a typo, adding a feature, or reporting a bug - **every contribution matters!**

---

**Together, we're helping developers save time and money! 🚀**

