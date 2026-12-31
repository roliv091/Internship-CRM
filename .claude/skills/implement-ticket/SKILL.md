---
name: implement-ticket
description: Implement one backlog ticket through a developer subagent, optionally verify it with a read-only reviewer, then always run the test gate. Use with a ticket id such as T3.
---

# Implement a ticket

Input: a ticket id from `docs/backlog.md`. If none is given, take the first `todo` ticket whose dependencies are done.

## Steps

1. Read the ticket from `docs/backlog.md`. Confirm its dependencies are `done`; if not, say which and stop.
2. Set its status to `in progress`.
3. Hand it to the `developer` agent. Pass the ticket text only: title, criteria, risk. Do not paste the rest of the backlog.
4. Read the developer's report.
   - `blocked`: surface the reason and stop.
5. **Verify, only when needed.** Call the `verifier` agent when the ticket risk is not `none`, or the developer reported `uncertain`. Pass the ticket and the changed files. If it asks for changes, send them to the developer once.
6. **Gate, always.** Call the `test-gate` agent in ticket mode with the ticket id.
   - `approve`: continue.
   - `reject`: send its `FIX` line to the developer and run the gate again. After two rejections, stop and show the user the gate output.
7. Set the ticket to `done` and tick its criteria in `docs/backlog.md`. If it has an issue number, comment on the issue with the result in one line; do not close it.
8. Tell the user in three lines: what changed, what the gate said, the next ticket.

## Rules

- One ticket at a time unless the user asks for parallel work.
- Never commit or push. Leave the changes in the working tree.
- Do not open or read files outside the ticket's scope yourself; that is the developer's job.
