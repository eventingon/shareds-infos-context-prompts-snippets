# API Reference

Complete API documentation for Context Cache.

## ContextCache Class

### Methods

#### `save(contextId: string, context: Partial<CachedContext>): Promise<void>`

Save a context for later reuse.

**Parameters:**
- `contextId`: Unique identifier (e.g., "feature-auth-login")
- `context`: Context data to cache

**Example:**
```typescript
await contextCache.save('feature-auth-login', {
  analysis: {
    files: [{ path: 'src/auth/login.ts', type: 'service', ... }],
    dependencies: { internal: [], external: ['jwt'], blocking: [] },
    architecture: { layers: ['service'], patterns: ['repository'], integrations: [] },
    validations: { scripts: ['test:auth'], tests: ['login.test.ts'], contracts: [] }
  }
});
```

#### `get(contextId: string): Promise<CachedContext | null>`

Retrieve cached context.

**Parameters:**
- `contextId`: Unique identifier

**Returns:** Cached context or null if not found/expired

**Example:**
```typescript
const cached = await contextCache.get('feature-auth-login');
if (cached) {
  console.log(contextCache.generateSummary(cached));
}
```

#### `list(): Promise<string[]>`

List all cached context IDs.

**Returns:** Array of context IDs

**Example:**
```typescript
const contexts = await contextCache.list();
console.log('Cached contexts:', contexts);
```

#### `invalidate(contextId: string): Promise<void>`

Delete a cached context.

**Parameters:**
- `contextId`: Unique identifier

**Example:**
```typescript
await contextCache.invalidate('feature-auth-login');
```

#### `cleanExpired(): Promise<void>`

Remove all expired contexts.

**Example:**
```typescript
await contextCache.cleanExpired();
```

#### `generateSummary(cached: CachedContext): string`

Generate optimized summary for token savings.

**Parameters:**
- `cached`: Cached context

**Returns:** Formatted summary string

**Example:**
```typescript
const summary = contextCache.generateSummary(cached);
console.log(summary);
```

#### `stats(): Promise<{total: number, valid: number, expired: number, totalSize: number}>`

Get cache statistics.

**Returns:** Statistics object

**Example:**
```typescript
const stats = await contextCache.stats();
console.log(`Total: ${stats.total}, Valid: ${stats.valid}`);
```

## Interfaces

### `CachedContext`

```typescript
interface CachedContext {
  id: string;
  analysis: {
    files: FileAnalysis[];
    dependencies: DependencyMap;
    architecture: ArchitecturePlan;
    validations: ValidationPlan;
  };
  timestamp: Date;
  ttl: number;
  version: string;
}
```

### `FileAnalysis`

```typescript
interface FileAnalysis {
  path: string;
  type: 'entity' | 'service' | 'controller' | 'dto' | 'migration' | 'other';
  dependencies: string[];
  modifications: string[];
  status: 'new' | 'update' | 'review';
}
```

### `DependencyMap`

```typescript
interface DependencyMap {
  internal: string[];
  external: string[];
  blocking: string[];
}
```

### `ArchitecturePlan`

```typescript
interface ArchitecturePlan {
  layers: string[];
  patterns: string[];
  integrations: string[];
}
```

### `ValidationPlan`

```typescript
interface ValidationPlan {
  scripts: string[];
  tests: string[];
  contracts: string[];
}
```

