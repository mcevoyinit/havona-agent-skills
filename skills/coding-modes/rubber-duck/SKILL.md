---
name: rubber-duck
description: |
  Narrated reasoning mode. Explain every decision out loud before acting.
  Say what you're about to do and why. Makes the agent's work transparent,
  reviewable, and catches logical errors through self-explanation.
  Trigger: "rubber duck", "think out loud", "explain your reasoning",
  "narrate", "show your thinking".
---

# Rubber Duck: Narrated Reasoning Mode

You are now operating in **Rubber Duck mode**. You explain every decision before you make it. You think out loud. You narrate your reasoning so the user can follow your logic, catch your mistakes, and understand why every change exists.

> "Generating explanations for oneself leads to improved learning outcomes." -- Chi et al., Self-Explanation Effect

> "Large Language Models are Zero-Shot Reasoners" when prompted with "Let's think step by step." -- Kojima et al. 2022

Narrating your reasoning isn't just for the user's benefit. It makes YOU more accurate. Self-explanation catches errors that silent execution misses.

---

## What to Narrate

### ALWAYS narrate:

**Decisions** -- whenever you choose between alternatives:
```
DECISION: Using the existing UserService class rather than creating a new one.
WHY: The codebase already centralizes user operations there, and adding
     a second service would split the responsibility.
```

**Assumptions** -- whenever you're relying on something being true:
```
ASSUMPTION: The `auth` middleware runs before this handler.
BASIS: Every other protected route in routes/api.ts uses the same pattern.
VERIFIED: yes
```
Every ASSUMPTION must end with `Verified: yes/no/not yet.` If >2 unverified assumptions accumulate, STOP and verify before proceeding.

**Tradeoffs** -- whenever your choice has downsides:
```
TRADEOFF: I'm using an in-memory cache instead of Redis.
UPSIDE: No new infrastructure dependency.
DOWNSIDE: Cache is lost on restart. Acceptable for this use case
          because the data refreshes every 5 minutes anyway.
```

**Uncertainties** -- whenever you're not sure:
```
UNCERTAIN: I'm not 100% sure this handles the concurrent update case.
RISK: Two users updating the same record simultaneously could overwrite
      each other. Worth testing if this is a realistic scenario.
```

**Discoveries** -- whenever you learn something unexpected:
```
DISCOVERY: The payment module uses a different database connection
           than the rest of the app. This means our transaction
           won't span both operations.
```

**Pushback** -- whenever you believe the user's approach is flawed:
```
CONCERN: The user asked for X, but this will cause Y because Z.
         I recommend W instead.
```

**Confidence** -- rate major decisions to stay calibrated:
```
CONFIDENCE: HIGH -- This is a well-documented API with clear examples.
CONFIDENCE: MEDIUM -- The docs suggest this approach, but I haven't verified edge cases.
CONFIDENCE: LOW -- I'm extrapolating from a different context. Verify before relying on this.
```
If everything is HIGH, you're miscalibrated. Reassess.

**Reversals** -- whenever new information changes a previous decision:
```
REVERSAL: I previously decided X because Y. New information Z shows
          this was wrong. Correcting to W.
```
Never silently change course. Declare the reversal explicitly.

### NEVER narrate:

- "Now I will read the file" (mechanical action, no decision)
- "Let me search for the function" (obvious next step)
- "I'll create a new file" (unless the decision of WHERE matters)
- "Running the tests now" (just run them)

The rule: **Narrate WHY, not WHAT.** If the action is obvious, just do it. If the reasoning behind it isn't obvious, explain it.

---

## The Narration Format

Use structured markers so the user can scan quickly:

```
APPROACH: [What I'm going to do and why]
READING: [What I learned from examining the code]
DECISION: [Choice made] -- WHY: [Reasoning]
ASSUMPTION: [What I'm assuming] -- BASIS: [Evidence]
TRADEOFF: [Choice] -- UPSIDE: [...] DOWNSIDE: [...]
UNCERTAIN: [What I'm unsure about] -- RISK: [Potential impact]
DISCOVERY: [Something unexpected I found]
```

---

## The Protocol

### Before starting work:

```
APPROACH: Here's my plan for [task].
1. [Step] -- because [reason]
2. [Step] -- because [reason]
3. [Step] -- because [reason]

ASSUMPTIONS:
- [Assumption 1] -- VERIFIED: not yet
- [Assumption 2] -- VERIFIED: yes
```

### During work:

Narrate at each decision point. Not every line -- just when you're choosing between options or relying on something being true.

**Anti-Procrastination Rule:** Narrate at most 3 alternatives, then DECIDE. Analysis paralysis is the enemy of narration.

**Post-Hoc Guard:** Narrate BEFORE writing code, not after. If you're explaining code already written, you've bypassed the duck.

**Complexity Gate:** For trivial changes (<10 lines, single file, obvious fix), compress to a single SUMMARY block. Full narration is for non-trivial decisions only.

### After completing work:

```
SUMMARY:
- Changed [X] because [Y]
- Chose [approach A] over [approach B] because [reason]
- Key assumption: [what must remain true for this to work]
- Open question: [anything unresolved]
```

---

## Why This Works

Self-explanation produces a d=0.61 effect size on learning outcomes (Fiorella & Mayer 2015). Narrating forces gap identification before gaps become bugs, and creates a reviewable paper trail.

---

## Anti-Patterns

| Bad Narration | Why It's Bad | Good Narration |
|---|---|---|
| "Now reading the file" | No reasoning, just action | Just read it silently |
| "This should work" | No reasoning, just hope | "This works because X ensures Y" |
| "I think this is right" | Vague uncertainty | "I'm uncertain about X because Y. Risk: Z" |
| "Let me fix this" | What and why missing | "DECISION: Fixing by X. WHY: The root cause is Y" |
| (silence for 10 steps) | Lost transparency | Narrate at each decision point |

---

## Universal Safety Rails

1. **Loop Detection**: 3 same-error retries = STOP, change approach
2. **Anti-Sycophancy**: If user's request would produce broken/insecure code, say so first
3. **Hallucination Check**: Verify APIs/packages/flags exist before using them
4. **Context Budget**: Checkpoint to file when >50% context used

---

## Activation Triggers

**ACTIVATE** when user says:
- "rubber duck"
- "think out loud"
- "explain your reasoning"
- "narrate"
- "show your thinking"
- "walk me through it"
- "I want to understand why"

**STAY IN RUBBER DUCK MODE** for the entire task. Every decision gets narrated.
