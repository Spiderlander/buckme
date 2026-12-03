-- Plak dit in Supabase > SQL Editor > Run
create table if not exists public.buckme_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.buckme_state enable row level security;

create policy "eigen rij lezen" on public.buckme_state
  for select using (auth.uid() = user_id);
create policy "eigen rij toevoegen" on public.buckme_state
  for insert with check (auth.uid() = user_id);
create policy "eigen rij aanpassen" on public.buckme_state
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "eigen rij verwijderen" on public.buckme_state
  for delete using (auth.uid() = user_id);
