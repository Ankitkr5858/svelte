# Task Manager (Svelte + Supabase)

## Overview
Task Manager is a minimal, responsive task app built with Svelte, TypeScript, Tailwind CSS, and Supabase. It lets you add tasks, toggle completion, and delete tasks, persisting data in a Postgres database managed by Supabase. The app demonstrates a clean component structure and typed database interactions.

## Features
- Add new tasks
- Toggle task completion
- Delete tasks
- Live updates via Supabase realtime channel
- Responsive UI with Tailwind CSS

## Tech Stack
- Svelte 4 + TypeScript + Vite (SvelteKit tooling)
- Tailwind CSS
- Supabase JS v2 (typed client)
- Postgres schema and RLS policies under `supabase/migrations`

## Project Structure
```
src/
  main.ts                # App bootstrap
  App.svelte             # Vite/Svelte starter (not used by the page route)
  app.html               # App HTML template
  app.css                # Tailwind base styles
  routes/
    +page.svelte         # Main page: fetches and renders tasks
  lib/
    components/
      AddTask.svelte     # Input and submit for new tasks
      TaskList.svelte    # Renders list, counters, delegates actions
      TaskItem.svelte    # Checkbox toggle, delete, created_at
      Header.svelte      # Page header
    supabase/
      client.ts          # Typed Supabase client
      types.ts           # Database types (tasks table)
supabase/
  migrations/
    20251021061028_create_tasks_table.sql  # Schema + open RLS policies (demo)
```

## Data Model
Table: `public.tasks`
- `id` uuid primary key
- `title` text not null
- `completed` boolean default false
- `created_at` timestamptz default now()

RLS: Enabled. Demo policies allow anon + authenticated to SELECT/INSERT/UPDATE/DELETE. For production, restrict by user.

## How It Works
- Add task: `AddTask` emits `onAdd(title)` → insert into Supabase → reload list.
- Toggle: `TaskItem` emits `onToggle(id, completed)` → update in Supabase → update local state.
- Delete: `TaskItem` emits `onDelete(id)` → delete in Supabase → filter from local state.
- Realtime: `+page.svelte` subscribes to `postgres_changes` for `tasks` and refreshes on any change.

## Getting Started
### Prerequisites
- Node 18+
- Supabase project (URL + anon key)

### Environment
Create `.env` (or `.env.local`) with:

```
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

### Install and Run
```
npm install
npm run dev
```

### Database Migration
Use Supabase SQL Editor or CLI to apply `supabase/migrations/20251021061028_create_tasks_table.sql` to your project.

## Build and Preview
```
npm run build
npm run preview
```

## Production Notes
- Replace open RLS with user‑scoped policies (e.g., add `user_id` and tie to `auth.uid()`).
- Store secrets securely; rotate keys.
- Add error handling UI (toasts) and empty states as needed.

## License
MIT


