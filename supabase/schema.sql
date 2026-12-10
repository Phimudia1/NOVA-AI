-- NOVA AI minimal Supabase schema.
-- Run in the Supabase SQL editor. Enable RLS and never expose a service-role key in the browser.
create table if not exists public.chats (
  owner uuid not null references auth.users(id) on delete cascade,
  id text not null,
  payload jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (owner, id)
);
create table if not exists public.library (
  owner uuid not null references auth.users(id) on delete cascade,
  id text not null,
  payload jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (owner, id)
);
alter table public.chats enable row level security;
alter table public.library enable row level security;
drop policy if exists "Users manage own chats" on public.chats;
create policy "Users manage own chats" on public.chats for all to authenticated using (auth.uid() = owner) with check (auth.uid() = owner);
drop policy if exists "Users manage own library" on public.library;
create policy "Users manage own library" on public.library for all to authenticated using (auth.uid() = owner) with check (auth.uid() = owner);
