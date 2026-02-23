---
name: ralph
description: Autonomous AI coding loop that implements user stories one at a time while you sleep. Creates prd.json (task list), progress.txt (learnings), and AGENTS.md (patterns). Unlike council/kamikaze which think, Ralph does - writing actual code, running tests, and committing. Use for overnight feature implementation.
---

# Ralph - Autonomous Coding Loop

Ralph is an **autonomous AI coding loop** that implements one small user story per iteration, using fresh agent context each time. Memory persists only through git commits, `progress.txt` (session learnings), `prd.json` (task status), and `AGENTS.md` files (permanent patterns).

## When to Use Ralph vs Other Skills

| Skill | Purpose | Output | Duration |
|-------|---------|--------|----------|
| **Ralph** | Implement features autonomously | Code commits | Hours (overnight) |
| Council | Get multi-model opinions | Recommendations | ~30 seconds |
| Kamikaze | Deep strategic analysis | Action plans | ~5-10 minutes |

**TL;DR**: Council/Kamikaze are for **thinking**, Ralph is for **doing**.

---

## Quick Start

### Initialize Ralph in a Project

```bash
/ralph init
# Creates: prd.json, progress.txt, prompt.md, ralph.sh, AGENTS.md
```

### Add User Stories

Edit `prd.json`:
```json
{
  "branchName": "feature/my-feature",
  "userStories": [
    {
      "id": 1,
      "title": "Add login button to header",
      "description": "Visible login button in header linking to /login",
      "acceptanceCriteria": "Button visible, navigates to /login, tests pass",
      "priority": 1,
      "passes": false
    }
  ]
}
```

### Run Ralph

```bash
# Run with default 25 iterations
./ralph.sh

# Run with custom max iterations
./ralph.sh 50

# Run with specific story count
./ralph.sh --stories 3
```

### Monitor Progress

```bash
# Watch progress
tail -f progress.txt

# Check story status
cat prd.json | jq '.userStories[] | {id, title, passes}'

# View git history
git log --oneline -20
```

---

## File Structure

| File | Purpose | Updated By |
|------|---------|------------|
| `prd.json` | Task list with priorities | You (define) + Ralph (marks complete) |
| `progress.txt` | Session learnings, context | You (initial) + Ralph (appends) |
| `prompt.md` | Agent instructions | Template (rarely edited) |
| `ralph.sh` | Loop script | Template (rarely edited) |
| `AGENTS.md` | Permanent patterns/gotchas | Ralph (when discovers reusable knowledge) |

---

## Critical Success Factors

### 1. Small Stories (CRITICAL)
Each story must fit one context window (~one iteration):
- **Good**: "Add login button to header"
- **Bad**: "Implement full authentication system"

### 2. Explicit Acceptance Criteria
Be specific about what "done" means:
- **Good**: "Button visible on homepage, clicking navigates to /login, `npm test` passes"
- **Bad**: "Login should work"

### 3. Fast Feedback Loops
Ralph needs quick pass/fail signals:
```bash
npm run typecheck  # Must exit non-zero on failure
npm run test       # Must exit non-zero on failure
npm run lint       # Must exit non-zero on failure
```

### 4. Learnings Compound
By later stories, Ralph "knows" patterns from `progress.txt` and `AGENTS.md`:
- Add initial context to `progress.txt`
- Ralph appends learnings after each story
- `AGENTS.md` stores permanent patterns

---

## CLI Options

```bash
./ralph.sh [max_iterations] [options]

Options:
  --stories N     Only implement N stories, then stop
  --dry-run       Show what would be done without executing
  --branch NAME   Override branch from prd.json
  --skip-push     Don't push to remote when complete
  --verbose       Show detailed output
```

---

## Activation Triggers

**ACTIVATE** when user:
- Says "ralph", "autonomous loop", "overnight coding"
- Wants to "implement while I sleep", "batch implement stories"
- Has a list of small features to implement
- Says "ralph init" to set up in current project

**DO NOT activate** for:
- Strategic planning (use `/kamikaze`)
- Getting opinions (use `/council`)
- Single quick changes (just do them directly)
- Security-critical code (needs human review)

---

## How Ralph Works

```
┌─────────────────────────────────────────────────────────────┐
│                     RALPH LOOP                              │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌──────────────┐                                           │
│  │ 1. Read PRD  │ ← prd.json (find lowest priority story)   │
│  └──────┬───────┘                                           │
│         ↓                                                   │
│  ┌──────────────┐                                           │
│  │ 2. Implement │ ← One story only, minimal changes         │
│  └──────┬───────┘                                           │
│         ↓                                                   │
│  ┌──────────────┐                                           │
│  │ 3. Test      │ ← typecheck + test + lint                 │
│  └──────┬───────┘                                           │
│         ↓                                                   │
│  ┌──────────────┐                                           │
│  │ 4. Commit    │ ← git add + commit (if tests pass)        │
│  └──────┬───────┘                                           │
│         ↓                                                   │
│  ┌──────────────┐                                           │
│  │ 5. Update    │ → prd.json (passes: true)                 │
│  │              │ → progress.txt (append learnings)         │
│  │              │ → AGENTS.md (if reusable pattern)         │
│  └──────┬───────┘                                           │
│         ↓                                                   │
│  ┌──────────────┐                                           │
│  │ 6. Loop      │ ← Fresh context, repeat until done        │
│  └──────────────┘                                           │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## Important Rules

### DO:
- Keep stories small (1 context window each)
- Write explicit acceptance criteria
- Ensure fast feedback loops (typecheck/test must work)
- Add initial project context to `progress.txt`
- Monitor first few iterations manually
- Review git history in the morning

### DON'T:
- Run Ralph on security-critical code
- Include secrets in `progress.txt` or `prd.json`
- Skip acceptance criteria (Ralph needs clear "done" signals)
- Run without working test infrastructure
- Leave Ralph unmonitored on first run

---

## Security Notes

**NEVER include in prd.json/progress.txt**:
- API keys, passwords, tokens
- Customer PII
- Confidential business data

**Safe to include**:
- Feature descriptions
- Technical patterns
- Architecture decisions
- Code conventions

---

## Example prd.json

```json
{
  "branchName": "feature/user-dashboard",
  "userStories": [
    {
      "id": 1,
      "title": "Add dashboard route",
      "description": "Create /dashboard route that renders empty DashboardPage component",
      "acceptanceCriteria": "Route accessible, component renders, tests pass",
      "priority": 1,
      "passes": false
    },
    {
      "id": 2,
      "title": "Add user greeting to dashboard",
      "description": "Display 'Hello, {username}' at top of dashboard",
      "acceptanceCriteria": "Greeting shows current user's name, test confirms rendering",
      "priority": 2,
      "passes": false
    },
    {
      "id": 3,
      "title": "Add recent activity list",
      "description": "Show last 5 user activities below greeting",
      "acceptanceCriteria": "List renders with mock data, empty state handled",
      "priority": 3,
      "passes": false
    }
  ]
}
```

---

## Example progress.txt

```
# Project Context
Next.js 14 app router, TypeScript, Tailwind CSS, Prisma ORM.
Components in app/components/, server actions for mutations.
Test with: npm run test (Jest + RTL)
Typecheck with: npm run typecheck

# Learnings (appended by Ralph)
- [Story 1] Route added at app/dashboard/page.tsx, client component needed for hooks
- [Story 2] User context available via useUser() from @/hooks/useUser
- [Story 3] Activity type defined in types/activity.ts, use ActivityList component
```

---

## Slash Command

```bash
# Initialize Ralph in current project
/ralph init

# Run Ralph with defaults
/ralph run

# Run with 50 max iterations
/ralph run --iterations 50

# Check status
/ralph status
```

---

## Integration with Other Skills

- **Before Ralph**: Use `/kamikaze` to plan the feature and generate stories
- **After Ralph**: Use git history to review, `/pr-cleanup` to analyze the PR
- **Individual reviews**: Use `/council` to get opinions on specific implementations
