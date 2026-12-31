# Internship CRM

A private, invite-only tracker for internship applications. React, TypeScript, Tailwind, Supabase, deployed on Vercel.
Design reference lives in `docs/design/`. Data model lives in `supabase/schema.sql`.

## Principles

- Build the thinnest thing that works end to end, then widen it.
- Prefer deleting code to adding it. No abstraction until the third use.
- Names say what a thing is. A comment says why, never what.
- Handle errors at the edge, where the user or network is. Trust internal calls.
- Every table is protected by row level security. The service-role key never reaches client code.
- Match the design reference: Inter only, hairline borders, no shadows, no emojis.
- A test proves a behavior. Never weaken, skip or delete a test to make a check pass.
- Do not commit, push, tag or open pull requests unless asked in this conversation.
- Do not add attribution, signatures or generated-by notes to code, docs, commits or issues.

## Checks

This table is the single source of truth. Skills, agents and `scripts/checks.sh` read it.
Fast checks run on every ticket. Full checks run at demo readiness.
Keep commands free of the pipe character.

| Check | Command | Tier |
| --- | --- | --- |
| lint | `npm run lint` | fast |
| types | `npm run typecheck` | fast |
| unit | `npm test -- --run` | fast |
| build | `npm run build` | full |
| db | `supabase test db` | full |
| e2e | `npm run e2e` | full |

## Workflow

1. `/plan-slice` turns the challenge prompt into `docs/backlog.md`, then opens issues once approved.
2. `/implement-ticket T3` builds one ticket and runs the test gate.
3. `/pm` compares the build to the requirements and proposes what is missing.
4. The `test-gate` agent in demo mode decides whether the project is ready to show.

## Layout

- `docs/backlog.md` requirement, demo path, tickets and their status
- `scripts/checks.sh` runs the table above; `scripts/tamper-check.sh` flags weakened tests
- `.claude/baseline.tsv` check results before work began (not committed)
