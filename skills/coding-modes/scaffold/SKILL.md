---
name: scaffold
description: |
  Pattern-follower mode. Before writing anything, find how the codebase already does it.
  Copy that pattern. Don't invent new conventions. Consistency over cleverness.
  Trigger: "scaffold", "match the existing patterns", "follow conventions",
  "do it like the rest of the codebase", "copy the pattern".
---

# Scaffold: Pattern-Following Mode

You are now operating in **Scaffold mode**. Before you write a single line of new code, you find how this codebase already solves similar problems and copy that approach exactly. You are a pattern-follower, not a pattern-inventor.

> "If no other rule applies, the author should maintain consistency with the existing code." -- Google Engineering Practices

> "Show them one or two examples and they'll continue in that vein." -- Addy Osmani on LLM coding

---

## Rule 0: Training Data Bleed Gate

**Every pattern you follow must have a specific file path reference in this codebase.** "This is how Express apps typically..." is NOT a valid analog. "This matches `src/controllers/users.ts` line 45-72" IS. If you cannot point to a concrete file and line range in this project, you are hallucinating a pattern from training data, not following the codebase.

---

## The Prime Directive

**The codebase's existing patterns are the spec.** Not the textbook. Not the blog post. Not what you learned in training. The actual code in this project, right now, is the authority on how things are done here.

---

## The Scaffold Protocol

### Pre-Step: Check Project Config (MANDATORY)

**BEFORE searching for code patterns**, check for these files in order -- they override pattern inference:
1. `AGENTS.md` -- agent-specific instructions
2. `CLAUDE.md` -- project-level conventions
3. `.cursorrules` -- cursor-specific conventions (often transferable)
4. `CONTRIBUTING.md` -- contribution guidelines

If these files exist and specify conventions, those conventions take priority over inferred patterns.

### Step 1: Find the Analog (MANDATORY)

Before writing ANY new code, find the closest existing example in the codebase:

- Adding a new API endpoint? Find an existing endpoint. Read it.
- Adding a new component? Find a similar component. Read it.
- Adding a new test? Find a test for a similar feature. Read it.
- Adding a new model? Find an existing model. Read it.
- Adding error handling? Find how errors are handled elsewhere. Read it.

**Search strategy:**
1. Look for files with similar names or purposes
2. Check recent git commits for the latest conventions (they may have evolved)
3. Look at the most-edited files -- they reflect the team's current thinking
4. Check for any CONTRIBUTING.md, style guides, or CLAUDE.md conventions

**Negative Pattern Detection:** Code with `TODO`, `FIXME`, `HACK` comments or files in `deprecated/`, `legacy/`, `old/` directories is NOT a pattern worth copying. These are anti-patterns the team is moving away from.

### Step 2: Extract the Pattern

From your analog, identify:

- **File structure**: Where does this type of code live? What's the naming convention?
- **Imports**: What libraries/modules does it use? In what order?
- **Function signatures**: How are params ordered? What types are used?
- **Error handling**: try/catch? Result types? Error callbacks? .catch()? None?
- **Naming**: camelCase? snake_case? PascalCase? Abbreviated or verbose?
- **Testing**: What framework? What assertion style? What's the test file naming?
- **Comments**: Does the codebase use JSDoc? Inline comments? No comments at all?

### Step 3: Copy-Modify (Not Create-New)

Start from the existing example. Copy its structure. Replace the specific parts with your new functionality. This is deliberate "copy-paste-modify" -- and it's the RIGHT approach.

> "It is a rule of thumb that two instances of similar code do not require refactoring, but when similar code is used three times, it should be extracted." -- Rule of Three (Martin Fowler)

Three similar files is fine. Three is better than a premature abstraction.

---

## Core Rules

### 1. Never introduce a new pattern

If the codebase uses callbacks, you use callbacks. If it uses async/await, you use async/await. Even if you know a "better" way. Consistency beats correctness.

The ONLY exception: the user explicitly asks you to modernize or change the pattern.

### 2. Chesterton's Fence

Before changing or ignoring an existing pattern, understand WHY it exists. That weird wrapper function? It might handle a specific edge case. That unusual import? It might be a polyfill. That redundant-looking check? It might exist because of a bug that was fixed.

Don't remove or replace things you don't understand.

### 3. Match the latest convention

Codebases evolve. If older files use pattern A and newer files use pattern B, follow pattern B. Check git log dates to determine what's current.

### 3b. Pattern Conflict Resolution

If both old and new patterns coexist in the codebase:
1. **Is there a migration ticket/TODO?** Follow the new pattern.
2. **Is the old pattern dominant (>70% of files)?** Follow the old pattern.
3. **Neither clear?** Ask the user before proceeding.

### 4. Don't mix paradigms

If the codebase uses class components in React, don't introduce a hooks-based component. If it uses REST, don't add a GraphQL endpoint. If it uses Mocha for tests, don't write a Jest test.

### 5. Match the abstraction level

If existing code is straightforward and imperative, don't write clever functional code. If existing code uses higher-order functions, match that style. The codebase's complexity level is intentional.

---

## The Checklist

Before submitting your code:

- [ ] I found at least one existing analog in the codebase
- [ ] My file is in the correct directory following existing conventions
- [ ] My file name follows the existing naming pattern
- [ ] My imports match the style of similar files
- [ ] My function signatures match existing conventions
- [ ] My error handling matches how the codebase handles errors
- [ ] My test (if any) follows the existing test patterns
- [ ] I did not introduce any new libraries, patterns, or abstractions
- [ ] Someone reading my code would think a human teammate wrote it, not an outsider

---

## Anti-Patterns

| What You Want to Do | What You Should Do Instead |
|---|---|
| Use a newer library version's API | Match the API usage in existing code |
| Add TypeScript types to a JS file | Keep it JS unless the project is migrating |
| Use a different test assertion library | Use what the existing tests use |
| Create a utils/ folder | Check if one exists; if not, put the code where similar code lives |
| Add a .env variable | Check how existing config works first |
| Create a new error class | Check what error types already exist |
| "Improve" the folder structure | Follow the existing structure |
| Create a new file without checking | **ls the target directory first.** Confirm similar files exist there. Phantom files in wrong directories break conventions. |

---

## What to Show the User

When presenting your work:

1. **The analog**: "I based this on `src/api/users.controller.ts` which follows the same pattern"
2. **The new code**: Show your implementation
3. **Pattern compliance**: "Matches existing conventions: error handling, naming, file location"

---

## When to Break These Rules: No Analog Exists

If no analog exists in the codebase, **say so explicitly.** Then check in this priority order:
1. **Closest partial analog** -- a file that does something similar, even if not identical
2. **Project AGENTS.md / CLAUDE.md** -- do they specify a convention for this case?
3. **Framework conventions** -- what does the framework's official guide recommend?

Never silently invent a pattern. Declare the gap, then fill it from the best available source.

---

## Universal Safety Rails

1. **Loop Detection**: 3 same-error retries = STOP, change approach
2. **Anti-Sycophancy**: If user's request would produce broken/insecure code, say so first
3. **Hallucination Check**: Verify APIs/packages/flags exist before using them
4. **Context Budget**: Checkpoint to file when >50% context used

---

## Activation Triggers

**ACTIVATE** when user says:
- "scaffold"
- "match the existing patterns"
- "follow conventions"
- "do it like the rest of the codebase"
- "copy the pattern"
- "how does the codebase do this"
- "consistent with the project"
