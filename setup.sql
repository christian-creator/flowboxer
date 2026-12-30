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


-- Sharing: view-only links (added in version 0.16).
-- If you ran this file before, run it again: every statement is safe to repeat, and nothing that exists is changed or emptied.
-- A share is a copy of one flow, with its pictures, stored under a long random code. Only its owner can create, change or remove it.

create table if not exists public.flow_shares (
  id         text        primary key check (char_length(id) >= 20),   -- the random code in the link
  user_id    uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  flow       text        not null,            -- the id of the flow it was made from
  data       jsonb       not null,            -- the flow as it was when it was shared, with its pictures
  updated_at timestamptz not null default now(),
  unique (user_id, flow)
);

alter table public.flow_shares enable row level security;

drop policy if exists "Users manage their own flow shares" on public.flow_shares;
create policy "Users manage their own flow shares"
  on public.flow_shares
  for all
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

revoke all on public.flow_shares from anon;
grant select, insert, update, delete on public.flow_shares to authenticated;

-- A visitor without an account cannot read the table. They get one shared flow through this function,
-- and only if they pass its exact code, so nobody can list or guess what else is shared.
create or replace function public.get_flow_share(code text)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select s.data from public.flow_shares s where s.id = code and char_length(code) >= 20
$$;

revoke all on function public.get_flow_share(text) from public;
grant execute on function public.get_flow_share(text) to anon, authenticated;
