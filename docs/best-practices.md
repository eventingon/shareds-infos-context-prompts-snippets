# Best Practices

Tips and tricks for maximizing Context Cache effectiveness.

## 1. Context Preparation

**Always prepare context before starting implementation:**

```bash
npm run cache:prep feature-name
```

**Benefits:**
- Saves ~30% tokens in subsequent steps
- Reduces analysis time by ~20%
- Ensures consistent context

## 2. Context Naming

**Use descriptive, consistent names:**

✅ **Good:**
- `feature-auth-login`
- `module-payment-processing`
- `fix-user-validation`

❌ **Bad:**
- `feature1`
- `temp`
- `test`

## 3. Context Reuse

**Reuse context across related features:**

```typescript
// Feature 1: Auth Login
await contextCache.save('feature-auth-login', {...});

// Feature 2: Auth Logout (reuses login context)
const loginContext = await contextCache.get('feature-auth-login');
// Adapt and reuse
```

## 4. TTL Configuration

**Set appropriate TTL based on context type:**

```typescript
// Short-lived (features)
ttl: 24 * 60 * 60 * 1000 // 24 hours

// Medium-lived (modules)
ttl: 7 * 24 * 60 * 60 * 1000 // 7 days

// Long-lived (architecture)
ttl: 30 * 24 * 60 * 60 * 1000 // 30 days
```

## 5. Regular Cleanup

**Clean expired contexts regularly:**

```bash
npm run cache:clean
```

## 6. Snippet Usage

**Use snippets consistently:**

1. Type snippet prefix (e.g., `ready`)
2. Press `Tab`
3. Fill placeholders
4. Copy to AI chat

## 7. Command Scripts

**Use command scripts for automation:**

```bash
npm run cmd ready "Feature Name"
npm run cmd implement "Feature Name"
npm run cmd validate "Feature Name"
```

## 8. Monitoring

**Monitor cache statistics:**

```bash
npm run cache:stats
```

**Check regularly:**
- Total contexts
- Valid vs expired
- Total size

## 9. Error Handling

**Always check if context exists:**

```typescript
const cached = await contextCache.get('feature-name');
if (!cached) {
  // Prepare context first
  await contextCache.save('feature-name', {...});
}
```

## 10. Documentation

**Document context structure:**

```typescript
// Document what each context contains
// Makes it easier to reuse later
```

