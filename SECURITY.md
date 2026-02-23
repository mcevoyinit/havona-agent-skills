# Security Policy

## API Keys

**API keys are NEVER committed to this repository.**

Several skills (council, kamikaze, gemini, grok, openai) require API keys to function. These are loaded from environment variables at runtime, never stored in source files.

### Setup

Create `~/.claude/api-keys.env` with your keys:

```bash
GEMINI_API_KEY=your-gemini-key
GROK_API_KEY=your-grok-key
OPENAI_API_KEY=your-openai-key
```

The utility scripts load keys in this priority order:
1. `~/.claude/api-keys.env`
2. `.env.local` in the current directory
3. Environment variables

### What to Do If You Find a Leaked Key

If you discover any API keys, passwords, or credentials in this repository:

1. **Do not use the key**
2. Open an issue immediately
3. The key will be rotated and the commit scrubbed

## Reporting Vulnerabilities

Report security issues via GitHub Issues or email.
