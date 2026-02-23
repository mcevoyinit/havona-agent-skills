---
name: start-with-why
description: |
  Apply Simon Sinek's "Start with Why" framework to analyze and improve company/product positioning.
  Use when: (1) user asks to find or refine a company's "why" or purpose, (2) investor pitch docs
  lead with WHAT (product features) instead of WHY (belief/cause), (3) positioning feels "flat" or
  commodity-like, (4) need to draft purpose statements, (5) resolving tension between short-term
  exit strategy and long-term mission. Covers Golden Circle audit, limbic vs neocortex appeal,
  infinite mindset check, and purpose statement drafting.
author: Claude Code
version: 1.0.0
date: 2026-02-05
---

# Start with Why Framework

Apply Simon Sinek's framework to transform company positioning from feature-first to belief-first.

## Problem

Most startups lead with WHAT (their product) instead of WHY (their belief). This makes pitches
feel commoditized and fails to create emotional resonance with investors, customers, or partners.

## Context / Trigger Conditions

Use this skill when:
- Company pitch/docs lead with product features, not beliefs
- Positioning feels "me too" or commodity-like
- Need to draft a purpose statement ("To [X] so that [Y]")
- Tension exists between short-term goals (M&A exit) and long-term vision
- User asks about "why", "purpose", "mission", or "Sinek"

## Solution

### 1. Golden Circle Audit

Identify the three layers:

```
WHY:  The belief/cause that drives the company
      → "We believe that [BELIEF]"

HOW:  The values and actions that manifest the belief
      → Unique approach, principles, methodology

WHAT: The tangible products/services
      → Features, APIs, tools
```

**Red flags:**
- WHY is missing or fuzzy (most common problem)
- WHY is actually a WHAT disguised ("We exist to build great software")
- HOW is defensive ("We're not like competitor X")

### 2. Biological Connection Check

| Target | Appeal | Example |
|--------|--------|---------|
| **Neocortex** | Facts, figures, features | "97M downloads, $3T TAM, 5-25% commission" |
| **Limbic Brain** | Feelings, decisions, loyalty | "We believe machines deserve fair compensation" |

**Key insight:** People decide with limbic brain, justify with neocortex. Lead with WHY (limbic), support with WHAT (neocortex).

### 3. Infinite Mindset Check

Evaluate against Sinek's five pillars:

| Pillar | Question | Red Flag |
|--------|----------|----------|
| **Just Cause** | Is there a vision of a future that doesn't yet exist? | "We want to be #1 in market" (finite) |
| **Trusting Teams** | Does messaging foster psychological safety? | Fear-based competitive framing |
| **Worthy Rival** | Focus on self-improvement or beating competitors? | "We're better than X" language |
| **Existential Flexibility** | Open to radical pivots to serve the Cause? | Locked into specific product form |
| **Courage to Lead** | Playing the long game? | Short-term metrics obsession |

### 4. Purpose Statement Drafting

Use the format:

> **To [CONTRIBUTION] so that [IMPACT]**

**Examples:**
- "To make agentic work settleable so that autonomous systems can cooperate with trust"
- "To organize the world's information so that it's universally accessible"
- "To empower creative expression so that everyone can share their story"

**Quality criteria:**
- Contribution = action verb (not product name)
- Impact = benefit to others (not company success)
- Timeless = wouldn't change if product pivoted

### 5. Resolving Finite/Infinite Tension

When company has short-term exit goal (M&A) but wants infinite purpose:

**The Problem:** "Schizophrenic pitch" - investors detect mismatch between "10-year vision" and "12-month exit"

**The Resolution:** Frame exit as accelerating the mission, not ending it.

> "M&A is how the infinite purpose accelerates. [Company] inside [Acquirer] reaches billions. The mission embeds at global scale."

**Key reframe:** Exit is a distribution event for the standard, not abandonment of the cause.

## Output Format

```markdown
## [Company]: Start with Why Analysis

### The Belief
[One sentence belief statement]

### Golden Circle

**WHY:** [Belief/cause]
**HOW:** [Unique approach]
**WHAT:** [Products/services]

### Gap Analysis
[Where docs lead with WHAT instead of WHY]

### Purpose Statement Options
1. [Statement] - [Best for: audience type]
2. [Statement] - [Best for: audience type]
3. [Statement] - [Best for: audience type]

### Recommended Opening
**Before:** [Current product-first opening]
**After:** [Belief-first opening]

### Tension Resolution (if applicable)
[How to reconcile finite goals with infinite purpose]
```

## Verification

- Purpose statement passes "10-year test" (would still be true if product pivoted)
- Opening line triggers emotional response before rational analysis
- No "we're better than X" comparisons in core positioning
- WHY is specific enough to differentiate, broad enough to allow evolution

## Example

**Before (WHAT-first):**
> "We're building an affiliate routing API for MCP servers and AI agents."

**After (WHY-first):**
> "We believe that when machines start making decisions, the economics of attention must evolve into the economics of meaning. Our platform is the clearing layer where agent intents become verifiable, attributable value."

## Notes

- Pair with `/council` for multi-AI perspective on purpose statements
- Pair with `/kamikaze` for deep deliberation on positioning tensions
- The emotional hook should target fear/greed (action drivers), not fairness (passive)
- For investor docs, the WHY should map to TAM/category creation logic

## References

- Simon Sinek, *Start with Why* (2009)
- Simon Sinek, *The Infinite Game* (2019)
- Simon Sinek, *Leaders Eat Last* (2014)
