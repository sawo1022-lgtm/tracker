-- Paste this whole file into Supabase > SQL Editor > New query > Run
create table if not exists public.docs (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.docs enable row level security;
create policy "own select" on public.docs for select using (auth.uid() = user_id);
create policy "own insert" on public.docs for insert with check (auth.uid() = user_id);
create policy "own update" on public.docs for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own delete" on public.docs for delete using (auth.uid() = user_id);
