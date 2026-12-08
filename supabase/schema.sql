-- Creator Workspace: private per-user cloud storage
-- Run this in Supabase Dashboard > SQL Editor.
-- Never put a service_role key in the browser app.

create table if not exists public.creator_workspace_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{"projects":[],"invoices":[],"invoiceSettings":{}}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.creator_workspace_data enable row level security;

drop policy if exists "Users can read their own workspace" on public.creator_workspace_data;
create policy "Users can read their own workspace"
  on public.creator_workspace_data for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can create their own workspace" on public.creator_workspace_data;
create policy "Users can create their own workspace"
  on public.creator_workspace_data for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own workspace" on public.creator_workspace_data;
create policy "Users can update their own workspace"
  on public.creator_workspace_data for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own workspace" on public.creator_workspace_data;
create policy "Users can delete their own workspace"
  on public.creator_workspace_data for delete
  to authenticated
  using (auth.uid() = user_id);

grant select, insert, update, delete on public.creator_workspace_data to authenticated;
