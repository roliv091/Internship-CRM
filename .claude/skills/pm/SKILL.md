---
name: pm
description: Compare what is built against the requirements, find gaps, and propose new tickets that a read-only agent verifies before they are posted. Use at checkpoints, not after every ticket.
---

# Product check

## Steps

1. Read `Requirement`, `Assumptions` and `Demo path` from `docs/backlog.md`, then the ticket list with statuses.
2. Inspect what exists: the routes, components, migrations and tests. Read enough to know what works; do not review style.
3. Build a table of requirement versus reality: met, partly met, missing. Cite `path:line` for what is met.
4. Propose tickets for the gaps, in the same format as the backlog. Order by effect on the demo path. At most eight.
5. Send the proposed tickets, the requirement and the current backlog to the `verifier` agent in ticket review mode.
6. Apply its verdict: drop what it drops, fix what it flags. If it says changes needed, revise once and resubmit.
7. Show the user the gap table and the verified tickets. On approval, append them to `docs/backlog.md` and create issues with `gh issue create`. Skip issues if `gh` is not authenticated and say so.
8. Do not commit or push.

## Output

Start with one sentence on how close the build is to the demo path. Then the gap table, then the tickets. No praise, no filler.
