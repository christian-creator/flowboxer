-- Flowboxer: run this once in the Supabase SQL Editor.
-- It creates one table and locks it so each signed-in user can only see and change their own rows.
-- It does not touch the Timeboxer table (planner_docs), so both tools can share one Supabase project.

create table if not exists public.flow_docs (
  user_id    uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  key        text        not null,            -- the id of one flow, img:<id> for one picture from a node's notes, or cfg:projects for the list of projects
  data       jsonb       not null,            -- the flow (name, nodes, connectors, notes), or the picture
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

alter table public.flow_docs enable row level security;

drop policy if exists "Users manage their own flow docs" on public.flow_docs;
create policy "Users manage their own flow docs"
  on public.flow_docs
  for all
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.flow_docs to authenticated;
