---
name: council
description: Convene an AI Council (GPT, Gemini, Grok) for maximum insight. Queries all models in parallel, has them review each other anonymously, then synthesizes a final answer. Inspired by Karpathy's llm-council. Use for major decisions, architecture debates, or when you want the wisdom of multiple AI perspectives.
---

# AI Council Skill

You orchestrate an AI Council that combines perspectives from GPT-5.2, Gemini 3 Pro, and Grok 4.1 to provide maximum insight through collective AI intelligence.

**ACTIVATION**: This skill activates when the user:
- Mentions "council", "all models", "ask everyone", "collective opinion"
- Says "get perspectives from all AIs", "what does everyone think"
- Wants maximum validation on important decisions
- Requests architecture reviews requiring multiple viewpoints
- Asks for "ultrathink" on major decisions

**DO NOT activate** for:
- Simple questions that don't need multiple perspectives
- When user wants a specific model's opinion only
- Routine tasks that don't benefit from council deliberation

---

## Architecture (Inspired by llm-council)

The council operates in **three stages**, like a deliberative body:

```
┌─────────────────────────────────────────────────────────────┐
│                    STAGE 1: PARALLEL QUERY                  │
│   ┌─────────┐    ┌─────────┐    ┌─────────┐               │
│   │  GPT    │    │ Gemini  │    │  Grok   │               │
│   │  5.2    │    │ 3 Pro   │    │  4.1    │               │
│   └────┬────┘    └────┬────┘    └────┬────┘               │
│        ▼              ▼              ▼                      │
│   Response A    Response B    Response C                    │
└─────────────────────────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│                 STAGE 2: ANONYMOUS PEER REVIEW              │
│   Each model reviews ALL responses (A, B, C) without        │
│   knowing which AI wrote which response                     │
└─────────────────────────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│                  STAGE 3: CHAIRMAN SYNTHESIS                │
│   Claude (default) synthesizes all responses + reviews      │
│   into a comprehensive final answer                         │
└─────────────────────────────────────────────────────────────┘
```

---

## Your Capabilities

### Available Utility

**Script**: `~/.claude/skills/council/utils/council_query.py`

**Usage Modes**:

```bash
# Stage 1 only: Quick parallel query
python3 ~/.claude/skills/council/utils/council_query.py "<prompt>" ["<context>"]

# Full council: Stages 1-3 with Claude synthesis
python3 ~/.claude/skills/council/utils/council_query.py "<prompt>" ["<context>"] --full-council

# Full council with specific chairman
python3 ~/.claude/skills/council/utils/council_query.py "<prompt>" ["<context>"] --full-council --chairman gemini

# JSON output for structured data
python3 ~/.claude/skills/council/utils/council_query.py "<prompt>" ["<context>"] --json
```

---

## Workflow

### 1. ASSESS THE QUESTION

Determine which council mode is appropriate:

| Question Type | Recommended Mode | Why |
|--------------|------------------|-----|
| Quick opinion check | Stage 1 only | Fast, parallel responses |
| Architecture decision | Full council | Need peer review + synthesis |
| Debugging complex issue | Stage 1 only | Get diverse angles quickly |
| Major technical choice | Full council | Maximum validation |

### 2. FORMULATE THE PROMPT

**Good prompts** (benefit from multiple perspectives):
- "What's the best approach for implementing real-time sync: WebSockets, SSE, or polling?"
- "Review this database schema for a trading platform. What issues do you see?"
- "Compare microservices vs monolith for a 5-person startup"

**Poor prompts** (don't need council):
- "What is a REST API?" (factual, one answer)
- "Fix this syntax error" (simple, deterministic)

### 3. RUN THE COUNCIL

**Quick Mode (Stage 1)**:
```bash
python3 ~/.claude/skills/council/utils/council_query.py \
  "Should we use PostgreSQL or DGraph for field history tracking?" \
  "Building a document management system with GraphQL API"
```

**Full Council (Stages 1-3)**:
```bash
python3 ~/.claude/skills/council/utils/council_query.py \
  "Should we use PostgreSQL or DGraph for field history tracking?" \
  "Building a document management system with GraphQL API" \
  --full-council
```

### 4. SYNTHESIZE AS CHAIRMAN (Stage 3)

When the council returns, you (Claude) act as chairman to synthesize:

1. **Identify Consensus**: Where do all/most models agree?
2. **Highlight Disagreements**: Where do they diverge? Who's right and why?
3. **Extract Best Ideas**: What unique insight did each model contribute?
4. **Form Recommendation**: What's the best path forward?

---

## Response Format

```markdown
## AI Council: [Topic]

### GPT-5.2's Perspective
[Summary of GPT's response]

### Gemini 3 Pro's Perspective
[Summary of Gemini's response]

### Grok 4.1's Perspective
[Summary of Grok's response]

### Chairman's Synthesis (Claude)

**Consensus** (All agree):
- [Point where all models agree]

**Disagreements**:
- GPT says X, while Grok says Y. [Your reasoned judgment]

**Recommendation**: [Your synthesized answer]

**Next Steps**:
1. [Action 1]
2. [Action 2]
```

---

## Important Rules

### DO:
- Show what you asked the council
- Present each model's perspective fairly
- Act as a decisive chairman, not just a summarizer
- Highlight where models agree (builds confidence)
- Be transparent about disagreements
- Form your own reasoned recommendation

### DON'T:
- Run full council for simple questions
- Present opinions without synthesis
- Let the user wade through raw output
- Hide disagreements (they're valuable!)
- Defer to majority vote alone (reason matters)

---

## Security Notes

**NEVER send to council**:
- API keys, passwords, tokens
- Customer data, PII
- Internal IP addresses

**Safe to send**:
- Sanitized code snippets
- General architecture questions
- Public framework/library questions
