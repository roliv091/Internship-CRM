---
name: plan-slice
description: Turn a challenge prompt or feature request into a thin vertical slice, write docs/backlog.md, and open one GitHub issue per ticket once the user approves. Use at the start of a project or a new feature.
---

# Plan a slice

Input: the challenge prompt, from the arguments or the conversation. If it is missing, ask for it once.

## Steps

1. **Restate.** Write the requirement in five lines or fewer. List anything ambiguous as questions; ask only the ones that change the plan, and assume the rest in writing.
2. **Find the demo path.** The shortest sequence of user actions that shows the idea working, as numbered steps.
3. **Cut the slice.** Choose the thinnest path that crosses every layer once: interface, logic, data. Anything not on the demo path is deferred.
4. **Write tickets.** Sixteen to twenty-four, mostly size S, ordered so the demo path works as early as possible. Each ticket:
   - `T<n>` and a title in the imperative
   - size: S (under an hour) or M (a few hours); split anything larger than a couple of hours
   - 2 to 4 acceptance criteria, each testable as written
   - `depends:` ticket ids, if any
   - `risk:` none, auth, data or security
5. **Write `docs/backlog.md`** in the format below.
6. **Stop and show the plan.** Present the demo path and the ticket titles. Wait for approval or edits. Do nothing else until then.
7. **After approval:**
   - Record the baseline: `scripts/checks.sh fast --baseline`.
   - Create one GitHub issue per ticket with `gh issue create`. Title is the ticket title; body is the criteria. Record each issue number beside its ticket. If `gh` is not authenticated, say so and continue with the backlog alone.
8. Do not commit or push.

## Backlog format

```markdown
# Backlog

## Requirement
<five lines>

## Assumptions
- ...

## Demo path
1. ...

## Tickets

### T1 Title
- size: S
- risk: none
- depends: none
- status: todo
- issue: none
- [ ] Criterion one
- [ ] Criterion two
```

Keep issue bodies free of tool or author attribution.
