# Havona Agent Skills

A curated collection of 30 Claude Code skills for software engineering, multi-AI deliberation, architecture mapping, and strategic analysis.

Built from real-world usage across production systems.

## Quick Install

```bash
# Clone the repo
git clone https://github.com/mcevoyinit/havona-agent-skills.git

# Symlink individual skills into your Claude Code skills directory
ln -s $(pwd)/havona-agent-skills/skills/coding-modes/forensic ~/.claude/skills/forensic
ln -s $(pwd)/havona-agent-skills/skills/multi-ai/council ~/.claude/skills/council

# Or symlink an entire category
for skill in havona-agent-skills/skills/coding-modes/*/; do
  ln -s "$(pwd)/$skill" ~/.claude/skills/$(basename "$skill")
done
```

## Categories

| Category | Skills | Description |
|----------|--------|-------------|
| [Coding Modes](#coding-modes) | 11 | Behavioral modes that change how the agent approaches code |
| [Multi-AI](#multi-ai) | 7 | Multi-model deliberation and cross-AI analysis |
| [Architecture](#architecture) | 3 | System design, architecture mapping, UI surface analysis |
| [Strategic](#strategic) | 3 | Competitive analysis, positioning, wealth frameworks |
| [Productivity](#productivity) | 4 | Autonomous coding, batch processing, writing tools |
| [Frontend](#frontend) | 2 | CSS animations, SVG diagram patterns |

## Skills

### Coding Modes

| Skill | Trigger | Description |
|-------|---------|-------------|
| **forensic** | `/forensic` | Scientific debugging — reproduce first, hypothesize, instrument, then fix. Never guess at bug causes. |
| **surgeon** | `/surgeon` | Minimal-change coding — the smallest diff that solves the problem. In and out. |
| **paranoid** | `/paranoid` | Security-first coding — assume hostile input, check every boundary. Addresses the 40%+ of AI code with security flaws. |
| **reviewer** | `/reviewer` | Code review that catches real bugs, not noise. Max 5 comments, each with concrete evidence. |
| **ironclad** | `/ironclad` | Verification-driven — no claiming "it works" without running it. End-to-end proof of correctness. |
| **profiler** | `/profiler` | Data-driven performance optimization — refuse to optimize without profiling data. Measure first. |
| **triage** | `/triage` | Incident response mode — time-critical, containment-first. Stop the bleeding NOW. |
| **archaeologist** | `/archaeologist` | Legacy code safety — understand before touching. Characterization tests first. Never delete "dead" code without confirmation. |
| **scaffold** | `/scaffold` | Pattern-follower — find how the codebase already does it, copy that pattern. Consistency over cleverness. |
| **speedrun** | `/speedrun` | Ship the MVP in minutes — working > pretty, hardcoded > configurable, one file > a framework. |
| **rubber-duck** | `/rubber-duck` | Narrated reasoning — explain every decision out loud before acting. Catches logical errors through self-explanation. |

### Multi-AI

| Skill | Trigger | Description |
|-------|---------|-------------|
| **council** | `/council` | Multi-AI council (GPT + Gemini + Grok) with anonymous peer review and chairman synthesis. |
| **kamikaze** | `/kamikaze` | Recursive multi-AI strategic deliberation with 2-6 rounds, thermodynamic architecture, and adversarial analysis. |
| **gemini** | `/gemini` | Second opinions from Gemini 3.1 Pro. |
| **grok** | `/grok` | Second opinions from Grok 4.1 — direct, unconventional insights. |
| **openai** | `/openai` | Second opinions from GPT-5.2. |
| **gemini-loop** | `/gemini-loop` | Recursive Gemini self-deliberation (Analyst > Adversary > Integrator > Decider) exploiting 1M token context. |
| **gemini-code-auditor** | `/gemini-code-auditor` | Structural security and correctness audit using Gemini as adversarial reviewer. |

### Architecture

| Skill | Trigger | Description |
|-------|---------|-------------|
| **cartographer** | `/cartographer` | Architecture and system design mode — map before you build. Dependency diagrams, boundary analysis. |
| **software-estate** | `/software-estate` | Document the complete software architecture of any company, protocol, or project from public sources. |
| **software-ui-estate** | `/software-ui-estate` | Map every screen, modal, tab, and flow of a product's UI using ASCII wireframes. |

### Strategic

| Skill | Trigger | Description |
|-------|---------|-------------|
| **competitive-analysis** | `/competitive-analysis` | Deep competitor analysis combining AI council + kamikaze deliberation + fundraising integration. |
| **start-with-why** | `/start-with-why` | Apply Simon Sinek's framework to analyze and improve company/product positioning. |
| **naval** | `/naval` | Naval Ravikant's wealth creation and clear thinking OS — specific knowledge, leverage, judgment, accountability. |

### Productivity

| Skill | Trigger | Description |
|-------|---------|-------------|
| **humanizer** | `/humanizer` | Remove signs of AI-generated writing. Based on Wikipedia's comprehensive "Signs of AI writing" guide. |
| **ralph** | `/ralph` | Autonomous coding loop — implements user stories one at a time while you sleep. |
| **claude-batch-ai** | `/claude-batch-ai` | Fast batch AI processing using `claude -p` CLI with OAuth credentials. |
| **academic-format** | `/academic-format` | LaTeX-inspired academic document formatting with structure validation, citations, and PDF export. |

### Frontend

| Skill | Trigger | Description |
|-------|---------|-------------|
| **css-border-beam-animated** | `/css-border-beam-animated` | Animated border beam / spotlight effects — two techniques with browser support specs. |
| **svg-topology-framer-motion** | `/svg-topology-framer-motion` | Animated SVG network/topology diagrams using framer-motion for sequential path drawing. |

## Multi-AI Setup

The council, kamikaze, gemini, grok, and openai skills require API keys. Create `~/.claude/api-keys.env`:

```bash
GEMINI_API_KEY=your-gemini-api-key
GROK_API_KEY=your-grok-api-key
OPENAI_API_KEY=your-openai-api-key
```

Keys are loaded from environment variables at runtime. **Never commit API keys.** See [SECURITY.md](SECURITY.md).

## Skill Anatomy

Each skill is a directory containing:

```
skill-name/
├── SKILL.md          # Skill definition (required)
├── utils/            # Utility scripts (optional)
│   └── script.py
├── references/       # Reference docs (optional)
└── templates/        # Output templates (optional)
```

The `SKILL.md` frontmatter defines the skill:

```yaml
---
name: skill-name
description: One-line description shown in skill list
---
```

## Contributing

1. Fork the repo
2. Create a skill directory under the appropriate category
3. Write a `SKILL.md` with frontmatter, activation triggers, workflow, and rules
4. Test it locally by symlinking into `~/.claude/skills/`
5. Submit a PR

## License

MIT
