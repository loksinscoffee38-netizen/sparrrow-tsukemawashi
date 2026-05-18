-- Supabase SQL Editorでそのまま実行

create table if not exists public.app_state (
  store_id text primary key,
  state jsonb not null default '{}'::jsonb,
  updated_by text,
  version bigint default 0,
  updated_at timestamptz default now()
);

alter table public.app_state enable row level security;

drop policy if exists "public read app_state" on public.app_state;
drop policy if exists "public insert app_state" on public.app_state;
drop policy if exists "public update app_state" on public.app_state;

create policy "public read app_state"
on public.app_state for select
using (true);

create policy "public insert app_state"
on public.app_state for insert
with check (true);

create policy "public update app_state"
on public.app_state for update
using (true)
with check (true);

alter table public.app_state replica identity full;

-- Realtimeを有効化
-- SQLで失敗する場合は Supabase管理画面 Database > Replication から app_state を有効化
do $$
begin
  alter publication supabase_realtime add table public.app_state;
exception when duplicate_object then
  null;
end $$;
