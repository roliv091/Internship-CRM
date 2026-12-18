# Internship CRM

A small, invite-only internship application tracker. One web app that installs as a desktop window (Windows/Mac) and as a phone PWA, with a Supabase backend so everything syncs. Built for roughly a dozen users, each with a private tracker.

## Stack

- React (Vite or Next.js) with Tailwind
- Supabase: Auth, Postgres, Row Level Security
- Vercel for hosting
- Phase 2: MCP server so Claude can read and update your tracker

## Features

MVP
- Invite-only login
- Add, edit, delete applications
- Kanban board and sortable table
- Filters, search, deadlines list
- Phone-friendly layout, installable PWA

Phase 2
- Follow-up reminders for stale applications
- Stats dashboard (applied, interviews, offers, response rate)
- Contacts linked to companies
- Notion import

Phase 3
- MCP server (list, add, update status, log event, due soon)
- Gmail auto-logging
- Opt-in shared company notes and referrals

## Statuses

Saved, Applied, OA, Interview, Offer, Rejected, Withdrawn

## Setup

1. Create a Supabase project.
2. Run `supabase/schema.sql` in the SQL editor.
3. In Auth settings, turn off public signups and invite users by email.
4. Copy `.env.example` to `.env.local` and fill in your project URL and anon key.
5. Install dependencies and run the app (app scaffold coming next).

## Docs

- [Architecture and data model](docs/architecture.md)

## Design reference

Reference screens for the UI live in `docs/design/`. Single typeface (Inter), neutral palette, blue for active stages and links only.

| Screen | Image |
| --- | --- |
| Sign in | [01-sign-in.png](docs/design/01-sign-in.png) |
| Board | [02-board.png](docs/design/02-board.png) |
| Table | [03-table.png](docs/design/03-table.png) |
| Application detail | [04-application-detail.png](docs/design/04-application-detail.png) |
| Add application | [05-add-application.png](docs/design/05-add-application.png) |
| Stats | [06-stats.png](docs/design/06-stats.png) |
| Contacts | [07-contacts.png](docs/design/07-contacts.png) |
| Mobile list | [08-mobile-list.png](docs/design/08-mobile-list.png) |
| Mobile detail | [09-mobile-detail.png](docs/design/09-mobile-detail.png) |

Company names and numbers in the screens are placeholders.
