/**
 * Context Cache Manager
 * 
 * Manages context cache between sessions to reduce tokens
 * and execution time in feature implementations.
 * 
 * Expected savings: ~30% tokens, ~20% time
 */

import * as fs from 'fs';
import * as path from 'path';

export interface CachedContext {
  id: string; // Unique ID (e.g., "feature-auth-login")
  analysis: {
    files: FileAnalysis[];
    dependencies: DependencyMap;
    architecture: ArchitecturePlan;
    validations: ValidationPlan;
  };
  timestamp: Date;
  ttl: number; // Time to live in ms (default: 24 hours)
  version: string; // Model version
}

export interface FileAnalysis {
  path: string;
  type: 'entity' | 'service' | 'controller' | 'dto' | 'migration' | 'other';
  dependencies: string[];
  modifications: string[];
  status: 'new' | 'update' | 'review';
}

export interface DependencyMap {
  internal: string[]; // Internal dependencies
  external: string[]; // External dependencies
  blocking: string[]; // Blocking dependencies
}

export interface ArchitecturePlan {
  layers: string[]; // Domain, Data, Presentation, etc.
  patterns: string[]; // Repository, Service, etc.
  integrations: string[]; // APIs, services, etc.
}

export interface ValidationPlan {
  scripts: string[]; // Required validation scripts
  tests: string[]; // Required tests
  contracts: string[]; // Contracts to validate
}

const CACHE_DIR = path.join(process.cwd(), '.cache/contexts');
const DEFAULT_TTL = 24 * 60 * 60 * 1000; // 24 hours

export class ContextCache {
  private ensureCacheDir(): void {
    if (!fs.existsSync(CACHE_DIR)) {
      fs.mkdirSync(CACHE_DIR, { recursive: true });
    }
  }

  /**
   * Save context for a feature/module
   */
  async save(contextId: string, context: Partial<CachedContext>): Promise<void> {
    this.ensureCacheDir();
    
    const cached: CachedContext = {
      id: contextId,
      analysis: context.analysis || {
        files: [],
        dependencies: { internal: [], external: [], blocking: [] },
        architecture: { layers: [], patterns: [], integrations: [] },
        validations: { scripts: [], tests: [], contracts: [] }
      },
      timestamp: new Date(),
      ttl: context.ttl || DEFAULT_TTL,
      version: context.version || '1.0'
    };

    const filePath = path.join(CACHE_DIR, `${contextId}.json`);
    fs.writeFileSync(filePath, JSON.stringify(cached, null, 2), 'utf-8');
    
    console.log(`✅ Context cached: ${contextId}`);
  }

  /**
   * Get cached context
   */
  async get(contextId: string): Promise<CachedContext | null> {
    const filePath = path.join(CACHE_DIR, `${contextId}.json`);
    
    if (!fs.existsSync(filePath)) {
      return null;
    }

    try {
      const content = fs.readFileSync(filePath, 'utf-8');
      const cached: CachedContext = JSON.parse(content);
      
      // Check if expired
      const now = new Date().getTime();
      const cachedTime = new Date(cached.timestamp).getTime();
      
      if (now - cachedTime > cached.ttl) {
        console.log(`⚠️ Context expired: ${contextId}`);
        return null;
      }

      console.log(`✅ Context loaded: ${contextId}`);
      return cached;
    } catch (error) {
      console.error(`❌ Error loading context: ${error}`);
      return null;
    }
  }

  /**
   * List all cached contexts
   */
  async list(): Promise<string[]> {
    this.ensureCacheDir();
    
    const files = fs.readdirSync(CACHE_DIR).filter(f => f.endsWith('.json'));
    return files.map(f => f.replace('.json', ''));
  }

  /**
   * Invalidate (delete) a cached context
   */
  async invalidate(contextId: string): Promise<void> {
    const filePath = path.join(CACHE_DIR, `${contextId}.json`);
    
    if (fs.existsSync(filePath)) {
      fs.unlinkSync(filePath);
      console.log(`✅ Context invalidated: ${contextId}`);
    } else {
      console.log(`⚠️ Context not found: ${contextId}`);
    }
  }

  /**
   * Clean expired contexts
   */
  async cleanExpired(): Promise<void> {
    this.ensureCacheDir();
    
    const files = fs.readdirSync(CACHE_DIR).filter(f => f.endsWith('.json'));
    let cleaned = 0;

    for (const file of files) {
      const contextId = file.replace('.json', '');
      const cached = await this.get(contextId);
      
      if (!cached) {
        await this.invalidate(contextId);
        cleaned++;
      }
    }

    console.log(`✅ Cleaned ${cleaned} expired contexts`);
  }

  /**
   * Generate optimized summary (for token savings)
   */
  generateSummary(cached: CachedContext): string {
    const age = Math.floor((new Date().getTime() - new Date(cached.timestamp).getTime()) / (1000 * 60));
    
    return `
Context Summary (${cached.id}):
- Files: ${cached.analysis.files.length} relevant files
- Dependencies: ${cached.analysis.dependencies.internal.length + cached.analysis.dependencies.external.length} dependencies
- Layers: ${cached.analysis.architecture.layers.join(', ') || 'N/A'}
- Patterns: ${cached.analysis.architecture.patterns.join(', ') || 'N/A'}
- Validations: ${cached.analysis.validations.scripts.length} scripts, ${cached.analysis.validations.tests.length} tests
- Age: ${age} minutes
`;
  }

  /**
   * Get cache statistics
   */
  async stats(): Promise<{
    total: number;
    valid: number;
    expired: number;
    totalSize: number;
  }> {
    this.ensureCacheDir();
    
    const files = fs.readdirSync(CACHE_DIR).filter(f => f.endsWith('.json'));
    let valid = 0;
    let expired = 0;
    let totalSize = 0;

    for (const file of files) {
      const filePath = path.join(CACHE_DIR, file);
      const stats = fs.statSync(filePath);
      totalSize += stats.size;

      const contextId = file.replace('.json', '');
      const cached = await this.get(contextId);
      
      if (cached) {
        valid++;
      } else {
        expired++;
      }
    }

    return {
      total: files.length,
      valid,
      expired,
      totalSize
    };
  }
}

// Export singleton instance
export const contextCache = new ContextCache();

