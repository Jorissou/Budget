create table if not exists public.budget_docs (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  coll text not null,
  id text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  deleted boolean not null default false,
  primary key (user_id, coll, id)
);
alter table public.budget_docs enable row level security;
create policy "mes donnees: lecture" on public.budget_docs for select using (auth.uid() = user_id);
create policy "mes donnees: ajout" on public.budget_docs for insert with check (auth.uid() = user_id);
create policy "mes donnees: modification" on public.budget_docs for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "mes donnees: suppression" on public.budget_docs for delete using (auth.uid() = user_id);
grant select, insert, update, delete on public.budget_docs to authenticated;
