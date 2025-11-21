# Advanced Strategies

Advanced techniques for maximizing Context Cache benefits.

## 1. Pending Analysis (STEP 0)

Before starting, check if feature is already partially implemented:

```typescript
async analyzePending(featureId: string) {
  // 1. Read feature document
  // 2. Check mentioned files
  // 3. Compare real vs documented implementation
  // 4. Identify pending items
  // 5. Decide: Update or create new
}
```

**Savings:** ~15% tokens (avoids unnecessary re-analysis)

## 2. Incremental Validation

Validate after each step, not just at the end:

```typescript
async validateIncremental(featureId: string, step: Step) {
  // Validate only what was implemented in this step
  // Update context with results
}
```

**Savings:** ~10% tokens (focused validation)

## 3. Shared Context Between Related Features

Related features can reuse context:

```typescript
async reuseRelatedContext(featureId: string) {
  const related = await findRelatedFeatures(featureId);
  // Adapt related context for new feature
}
```

**Savings:** ~15% additional tokens

## 4. Smart Cache with TTL

Configure TTL based on context type:

```typescript
const TTL_CONFIG = {
  feature: 24 * 60 * 60 * 1000, // 24 hours
  module: 7 * 24 * 60 * 60 * 1000, // 7 days
  architecture: 30 * 24 * 60 * 60 * 1000, // 30 days
};
```

## 5. Automatic Invalidation

Invalidate cache when relevant files change:

```typescript
async invalidateOnFileChange(filePath: string): Promise<void> {
  const contexts = await contextCache.listAll();
  for (const context of contexts) {
    if (context.analysis.files.some(f => f.path === filePath)) {
      await contextCache.invalidate(context.id);
    }
  }
}
```

## 6. Hierarchical Snippets

Create snippets that reference other snippets:

```json
{
  "full-workflow": {
    "prefix": "workflow",
    "body": [
      "${1:ready-analysis}",
      "",
      "${2:implementation}",
      "",
      "${3:validation}"
    ]
  }
}
```

## 7. Git Hooks Integration

Invalidate cache when files change in Git:

```bash
# .git/hooks/post-merge
#!/bin/bash
npm run cache:invalidate-changed
```

## Total Savings

With all improvements:

- **Base Context Cache:** 20%
- **Pending Analysis:** 15% (accumulated: 32%)
- **Incremental Validation:** 10% (accumulated: 42%)
- **Shared Context:** 15% (accumulated: **53%**)

**Result:** Save **~50-55% tokens**!

