# Architecture

## Overview

```mermaid
flowchart TD
  D[Desktop window] --> W[Web app on Vercel]
  P[Phone PWA] --> W
  W --> S[(Supabase: Auth + Postgres + RLS)]
  I[Import tools - phase 2] -.-> W
  M[MCP server - phase 3] -.-> S
```

## Multi-user model

- Each user has their own login and a private tracker.
- Every table carries a `user_id` defaulting to `auth.uid()`.
- Row Level Security policies restrict every read and write to the owner's rows, so isolation holds even if the app code has a bug.
- Public signups are disabled; users are invited by email.

## Data model

```mermaid
erDiagram
  COMPANIES ||--o{ APPLICATIONS : has
  COMPANIES ||--o{ CONTACTS : has
  APPLICATIONS ||--o{ EVENTS : logs
  APPLICATIONS ||--o{ REMINDERS : has
```

Tables: `profiles`, `companies`, `applications`, `contacts`, `events`, `reminders`. See `supabase/schema.sql`.

## MCP server (phase 3)

A remote MCP server on the same Supabase backend. Each user signs in with their own account, so Row Level Security still applies. Planned tools: `list_applications`, `add_application`, `update_status`, `log_event`, `due_soon`.
