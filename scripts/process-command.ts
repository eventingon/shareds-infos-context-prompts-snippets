/**
 * Command Processor
 * 
 * Generates optimized prompts using cached context
 */

import { ContextCache } from '../src/context-cache';
import * as path from 'path';

interface CommandResult {
  prompt: string;
  contextUsed: boolean;
  tokensSaved: number;
}

class CommandProcessor {
  private cache: ContextCache;

  constructor() {
    this.cache = new ContextCache();
  }

  async processCommand(
    command: string,
    args: string[]
  ): Promise<CommandResult> {
    const [action, ...params] = args;

    switch (command) {
      case 'ready':
        return this.generateReadyPrompt(action, params);
      case 'implement':
        return this.generateImplementPrompt(action, params);
      case 'validate':
        return this.generateValidatePrompt(action, params);
      default:
        throw new Error(`Unknown command: ${command}`);
    }
  }

  private async generateReadyPrompt(
    feature: string,
    params: string[]
  ): Promise<CommandResult> {
    const contextId = `feature-${feature.toLowerCase().replace(/\s+/g, '-')}`;
    const cached = await this.cache.get(contextId);

    let prompt = `Act as specialist analyzing the implementation of: ${feature}\n\n`;

    if (cached) {
      // Use cached context (token savings)
      const summary = this.cache.generateSummary(cached);
      prompt += `Cached Context:\n${summary}\n\n`;
      prompt += `Use this context for analysis. Don't re-analyze already mapped files.\n\n`;

      return {
        prompt,
        contextUsed: true,
        tokensSaved: 600, // Estimate
      };
    } else {
      // Complete analysis (first time)
      prompt += `Context:\n`;
      prompt += `- Analyze relevant files\n`;
      prompt += `- Identify dependencies\n`;
      prompt += `- Map architecture\n\n`;
      prompt += `After analysis, save context to: ${contextId}\n`;

      return {
        prompt,
        contextUsed: false,
        tokensSaved: 0,
      };
    }
  }

  private async generateImplementPrompt(
    feature: string,
    params: string[]
  ): Promise<CommandResult> {
    const contextId = `feature-${feature.toLowerCase().replace(/\s+/g, '-')}`;
    const cached = await this.cache.get(contextId);

    if (!cached) {
      throw new Error(`Context not found: ${contextId}. Run 'ready' first.`);
    }

    const summary = this.cache.generateSummary(cached);
    const prompt =
      `Implement: ${feature}\n\n` +
      `Context:\n${summary}\n\n` +
      `Use cached context. Don't re-analyze already mapped files.\n`;

    return {
      prompt,
      contextUsed: true,
      tokensSaved: 600,
    };
  }

  private async generateValidatePrompt(
    feature: string,
    params: string[]
  ): Promise<CommandResult> {
    const contextId = `feature-${feature.toLowerCase().replace(/\s+/g, '-')}`;
    const cached = await this.cache.get(contextId);

    if (!cached) {
      throw new Error(`Context not found: ${contextId}. Run 'ready' first.`);
    }

    const summary = this.cache.generateSummary(cached);
    const prompt =
      `Validate the implementation of: ${feature}\n\n` +
      `Context:\n${summary}\n\n` +
      `Checklist:\n` +
      `- [ ] Unit tests passing\n` +
      `- [ ] Integration tests passing\n` +
      `- [ ] Documentation updated\n` +
      `- [ ] Linting without errors\n`;

    return {
      prompt,
      contextUsed: true,
      tokensSaved: 600,
    };
  }
}

// CLI
const processor = new CommandProcessor();
const [command, ...args] = process.argv.slice(2);

processor.processCommand(command, args).then((result) => {
  console.log('\n' + '='.repeat(50));
  console.log('GENERATED PROMPT:');
  console.log('='.repeat(50));
  console.log(result.prompt);
  console.log('='.repeat(50));
  console.log(`\nContext used: ${result.contextUsed ? '✅ Yes' : '❌ No'}`);
  console.log(`Tokens saved: ~${result.tokensSaved}`);
  console.log('\n💡 Copy the prompt above and paste it into the AI chat.\n');
}).catch((error) => {
  console.error('Error:', error.message);
  process.exit(1);
});

