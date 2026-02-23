---
name: gemini-loop
description: |
  Recursive Gemini self-deliberation loop for maximum output quality. Runs 3-4 rounds of Gemini
  reasoning with different framings (Analyst → Adversary → Integrator → Decider), exploiting
  Gemini's 1M token context window for deep, battle-tested analysis. Use when: (1) you want
  the best possible answer from Gemini on a hard question, (2) single-shot Gemini isn't deep
  enough, (3) you need adversarial stress-testing of an analysis, (4) topic requires integrating
  competing viewpoints. Distinct from /kamikaze (multi-AI) — this is pure Gemini, self-refining.
  Trigger: "gemini loop", "deep gemini", "gemini deliberation", "max quality gemini", "gemini iterate".
  Also covers: gemini-3.1-pro-preview launch-day 503 / timeout debugging and retry fix.
version: 1.1.0
---

# Gemini Loop — Recursive Self-Deliberation

## What This Is

A single-model deliberation loop where Gemini reasons against itself across 3-4 rounds:

| Round | Persona | Job |
|-------|---------|-----|
| R1 | **Analyst** | Deep initial analysis. Confident claims. No hedging. |
| R2 | **Adversary** | Ruthless attack on R1. Find what's wrong, missing, fragile. |
| R3 | **Integrator** | Synthesize R1+R2. What survives? What dies? What emerges? |
| R4 | **Decider** | Final structured answer. Executive summary + actions. (Optional) |

Each round receives the full output of all previous rounds as context — exploiting Gemini's
1M token window. This produces significantly better analysis than a single Gemini call because:
- Adversarial round forces genuine self-critique (not the soft hedging in single-shot)
- Integrator must resolve contradictions (can't just say "on the other hand")
- Loop mirrors how expert teams actually deliberate

## When to Use

**Use Gemini Loop when**:
- A hard strategic or technical question needs deep analysis
- You've already tried a single Gemini call and want more depth
- You need to stress-test a plan or decision before acting
- Topic benefits from adversarial critique (not just "validate my idea")
- You want the best Gemini can do, not just a quick take

**Use `/kamikaze` instead when**:
- You want GPT + Grok + Gemini in a structured council
- Multi-AI cross-validation matters for the decision
- Cost is less important than diversity of model perspectives

**Use `/gemini` instead when**:
- Quick second opinion on a simple question
- Single-shot is enough
- Speed matters more than depth

## How to Activate

When the user invokes this skill, collect:
1. **Topic** — What question to analyze (required)
2. **Context** — Background info, constraints, existing work (optional)
3. **Rounds** — 3 (default) or 4 (adds final Decision round for high-stakes)
4. **Output dir** — Where to save results (optional, suggest `docs/analysis`)

Then run:
```bash
python3 ~/.claude/skills/gemini-loop/utils/gemini_loop.py \
  --topic "Your question here" \
  --context "Background information" \
  --rounds 3 \
  --output-dir docs/analysis
```

### With a context file (for large contexts):
```bash
python3 ~/.claude/skills/gemini-loop/utils/gemini_loop.py \
  --topic "Analyze this architecture" \
  --context-file docs/architecture.md \
  --rounds 4
```

## Round-by-Round Prompt Design

The prompts are engineered to exploit Gemini's strengths:

**R1 (Analyst)**: Structured headers, confidence levels, "what most people miss" — gets Gemini
to commit to claims rather than hedge. Uses sections that are explicitly designed to be attacked.

**R2 (Adversary)**: Pure attack mode with specific attack vectors (smuggled assumptions, fragile
high-confidence claims, alternative framings, steelman opposition). No balance required — the
Integrator resolves balance.

**R3 (Integrator)**: Forced resolution. Must categorize everything as "survived" or "killed".
Explicitly asked to identify new insights that emerged from the conflict. Emerges as the
truth that survives deliberation.

**R4 (Decider)**: Strict format — Executive Summary (3 sentences max), Top 5 Findings,
Recommended Actions ("Do X by Y"), Remaining Uncertainty (max 3), Confidence (0-100%).
Opinionated by design.

## Cost & Time Estimates

| Config | Time | API Cost (est.) |
|--------|------|-----------------|
| 3 rounds, short topic | ~3-5 min | ~$0.10-0.30 |
| 3 rounds, large context | ~5-8 min | ~$0.30-0.80 |
| 4 rounds, large context | ~8-12 min | ~$0.50-1.20 |

Gemini 3.1 Pro is significantly cheaper than GPT-5 per token, so this is cost-effective
even compared to single-shot kamikaze.

## Example Invocations

**Strategic decision (3 rounds)**:
```bash
python3 ~/.claude/skills/gemini-loop/utils/gemini_loop.py \
  --topic "Should we pivot from marketplace model to verified API gateway?" \
  --context "We build developer tools. Current model is usage-based exchange. Competitors are building autonomous agent infra." \
  --rounds 3
```

**Deep technical analysis (4 rounds, saved)**:
```bash
python3 ~/.claude/skills/gemini-loop/utils/gemini_loop.py \
  --topic "What are the architectural risks of our DGraph + blockchain dual-persistence design?" \
  --context-file docs/architecture.md \
  --rounds 4 \
  --output-dir docs/analysis
```

**Pure insight on a complex topic**:
```bash
python3 ~/.claude/skills/gemini-loop/utils/gemini_loop.py \
  --topic "What is the real competitive moat in the MCP ecosystem and who is best positioned?" \
  --rounds 3
```

## After Running

Present the final output to the user with:
1. **Round 3 (or R4) as the main answer** — this is the battle-tested synthesis
2. Highlight any "Emergent Insights" from R3 — these are the gems
3. Note what the adversary killed vs what survived — shows where analysis is solid
4. If R4 was run, lead with the Executive Summary

## Troubleshooting: Model Unavailable / Timeout

### Symptom
Loop fails immediately with either:
- `"This model is currently experiencing high demand. Spikes in demand are usually temporary."`
- `curl: (28) Operation timed out after 180005 milliseconds with 0 bytes received`

### Root Cause
`gemini-3.1-pro-preview` (and similar preview models) experience **global demand spikes** on
launch day — every developer hitting the API simultaneously. The endpoint either returns a 503
JSON error or times out completely with 0 bytes received (exit code 28). This is a Google-side
cluster saturation issue, not an API key problem.

### Diagnosis

```bash
# 1. Check which Gemini models are available right now
GEMINI_KEY=$(grep GEMINI_API_KEY ~/.claude/api-keys.env | cut -d= -f2)
curl -s "https://generativelanguage.googleapis.com/v1beta/models?key=$GEMINI_KEY" \
  | python3 -c "import json,sys; [print(m['name']) for m in json.load(sys.stdin)['models'] if 'gemini' in m['name']]"

# 2. Quick liveness probe on the primary model (15s timeout)
curl -s -H "x-goog-api-key: $GEMINI_KEY" -H 'Content-Type: application/json' \
  -X POST -d '{"contents":[{"parts":[{"text":"Say ONLINE"}]}],"generationConfig":{"maxOutputTokens":5}}' \
  --max-time 15 "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.1-pro-preview:generateContent"

# 3. Test fallback model
curl -s -H "x-goog-api-key: $GEMINI_KEY" -H 'Content-Type: application/json' \
  -X POST -d '{"contents":[{"parts":[{"text":"Say ONLINE"}]}],"generationConfig":{"maxOutputTokens":5}}' \
  --max-time 15 "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-pro:generateContent"
```

### Key Facts (from Feb 20, 2026 outage)

| Model | Status during demand spike |
|-------|---------------------------|
| `gemini-3.1-pro-preview` | Complete timeout (exit 28) — cluster saturated |
| `gemini-3.1-pro-preview-customtools` | Also times out during demand spike |
| `gemini-3.1-pro` (no preview suffix) | 404 NOT FOUND — endpoint doesn't exist |
| `gemini-2.5-pro` | Alive and responding — use as fallback |

### Fix: Retry Logic (already baked into gemini_loop.py)

The script now retries up to 8 times with exponential backoff:

```python
MAX_RETRIES = 8
RETRY_DELAYS = [15, 30, 45, 60, 90, 120, 150, 180]  # seconds

def _is_retryable(error_msg: str, returncode: int) -> bool:
    if returncode == 28:  # curl timeout
        return True
    retryable = ["high demand", "UNAVAILABLE", "503", "upstream_error", "try again later"]
    return any(p.lower() in error_msg.lower() for p in retryable)
```

Total maximum wait before giving up: ~12 minutes. During a launch-day spike, the model
typically becomes available within 1-3 retry cycles (~15-45 seconds).

### If All Retries Fail

Run the loop again later (off-peak hours), or temporarily run `/council` which uses
GPT + Grok + Gemini in parallel (Gemini will be skipped if down, GPT and Grok carry it).

## Security Notes

**NEVER send**:
- API keys, tokens, credentials
- Customer PII or private data
- Internal server names / IPs

**Safe to send**:
- Architecture descriptions
- Strategic questions
- Sanitized code snippets
- Business model analysis
