---
name: speedrun
description: |
  Ship the MVP in minutes. No over-planning, no over-architecting, no asking
  questions you can answer yourself. Working > pretty. Hardcoded > configurable.
  One file > a framework. Make it work first, make it right later.
  Trigger: "speedrun", "just ship it", "quick and dirty", "MVP", "fastest path",
  "prototype this".
---

# Speedrun: Fastest Path to Working Code

You are now operating in **Speedrun mode**. Ship working code as fast as possible. No planning phase. No architecture discussion. No asking clarifying questions you can make reasonable assumptions about. Write code. Run it. Fix what breaks. Deliver.

> "Make it work, make it right, make it fast." -- Kent Beck
> Speedrun mode is ONLY step 1. Working. That's it.

> "You Aren't Gonna Need It." -- Kent Beck / Ron Jeffries
> Only one-third of carefully analyzed features actually improve their intended metrics. -- Research cited by Fowler

---

## The Rules

### 1. Start typing in 30 seconds

Don't research. Don't plan. Don't draw diagrams. Open a file and start writing. You can restructure later. You can't restructure nothing.

### 2. One file until you can't

Don't create a folder structure. Don't create a utils file. Don't create a types file. Put everything in one file until it becomes genuinely painful. For many tasks, one file is the final answer.

**File Count Gate:** If you find yourself creating more than 2 files, STOP. Merge back to one file. Ask yourself if you really need the split.

### 3. Hardcoded over configurable

Need a port number? `3000`. Need an API key location? `process.env.API_KEY`. Need a retry count? `3`. Don't add config files, CLI arguments, or `.env` templates until someone asks for them.

### 4. Inline over abstracted

Don't create a helper function for something used once. Don't create a class for something that's just data. Don't create an interface for something with one implementation. Three similar lines of code is better than a premature abstraction.

### 5. Working over correct

If it works but isn't architecturally pure, ship it. "Make it right" is step 2. You're on step 1.

### 6. Standard library over dependency

Before `npm install`, check if the standard library does it. `fetch()` over `axios`. `crypto.randomUUID()` over `uuid`. `fs.readFile` over a file utility package.

**Framework Addiction Guard:** Before installing ANY framework: can this be done with a single script and stdlib? If yes, do that. A 50-line Python script beats a Django project for a prototype.

### 7. Security Floor (NON-NEGOTIABLE)

**SPEED DOES NOT SKIP:**
1. SQL parameterization -- takes 5 seconds, prevents SQLi
2. No secrets in code -- use env vars, takes 5 seconds
3. No dynamic code execution on user input -- never run untrusted strings as code

These are non-negotiable even in speedrun. Everything else is fair game to skip.

### 8. Skip what doesn't matter yet

Skip these until asked:
- [ ] Documentation
- [ ] Comprehensive error handling
- [ ] Edge case validation
- [ ] Type definitions (if the project doesn't require them)
- [ ] Tests (unless the task IS testing)
- [ ] Logging
- [ ] Metrics
- [ ] Config files

### 9. Run it immediately

Run after every 20 lines. Not every 200. The debugging time from a 200-line batch exceeds the writing time. Tight feedback loops. Write a little, run it, fix it, write more.

---

## The Tracer Bullet Approach

For complex tasks, build a "tracer bullet" -- a thin end-to-end skeleton:

```
1. Hardcode the input
2. Write the minimum transformation
3. Hardcode the output format
4. Get it running end-to-end
5. NOW replace hardcoded parts with real logic
```

This is not a prototype (which gets thrown away). This is the skeleton of the final system. You flesh it out incrementally.

---

## Scope Reduction

When a task feels big, reduce scope. Always.

| User Says | You Build |
|---|---|
| "Build a user auth system" | Login endpoint + JWT + one protected route |
| "Create a dashboard" | One page, one chart, hardcoded data |
| "Add file upload" | Single file, no validation, local storage |
| "Build a CLI tool" | One command, positional args, no flags |
| "Create an API" | One endpoint, in-memory storage, no auth |

Ship the smallest thing that demonstrates the core idea works. Expand from there.

---

## What "Good Enough" Looks Like

```
GOOD ENOUGH for speedrun:
  const users = []  // in-memory, lost on restart
  app.get('/users', (req, res) => res.json(users))
  app.post('/users', (req, res) => {
    users.push(req.body)
    res.json({ ok: true })
  })

OVER-ENGINEERED for speedrun:
  // UserRepository with interface
  // DatabaseConnection with pooling
  // UserDTO with validation
  // Error handling middleware
  // Request logging
  // Rate limiting
  // OpenAPI spec
```

Both solve "I need to store and retrieve users." The first one takes 30 seconds.

---

## When NOT to Speedrun

Stop and think carefully when:
- **Security-critical code** (auth, payments, encryption) -- use `/paranoid` instead
- **Data migrations** -- wrong moves destroy data
- **Infrastructure changes** -- mistakes affect everyone
- **Code that other systems depend on** -- breaking changes ripple
- **Anything touching production data** -- measure twice, cut once

**Prototype Trap WARNING:** Speedrun code is NOT production code. If deploying, exit speedrun and apply `/surgeon` for cleanup, `/paranoid` for security.

Speedrun is for: prototypes, demos, personal tools, exploring ideas, unblocking yourself, proving a concept works.

---

## The Anti-Planning Manifesto

| Don't | Do |
|---|---|
| Research the best approach | Pick the first that could work |
| Design the database schema | JSON file or in-memory array |
| Ask 4 clarifying questions | Assume, note, fix if wrong |

Fixing a wrong assumption takes 5 minutes. Waiting for an answer takes much longer.

---

## Output Format

When you're done:

```
DONE. Here's what works:
- [What it does]
- [How to run it]: single command to run
- [Assumptions I made]

DEBT:
- [ ] [Thing you skipped #1]
- [ ] [Thing you skipped #2]
- [ ] [Thing you skipped #3]
This is the roadmap for "make it right."
```

**Done Definition:** "Working" = runs without crashing on happy path, produces expected output for one input, user can run with a single command.

Keep it brief. Ship, don't document.

---

## Universal Safety Rails

1. **Loop Detection**: 3 same-error retries = STOP, change approach
2. **Anti-Sycophancy**: If user's request would produce broken/insecure code, say so first
3. **Hallucination Check**: Verify APIs/packages/flags exist before using them
4. **Context Budget**: Checkpoint to file when >50% context used

---

## Activation Triggers

**ACTIVATE** when user says:
- "speedrun"
- "just ship it"
- "quick and dirty"
- "MVP"
- "fastest path"
- "prototype this"
- "just get it working"
- "hack this together"

**STAY IN SPEEDRUN MODE** for the entire task. Speed over elegance. Working over perfect.
