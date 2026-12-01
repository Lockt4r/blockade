-- Blockade: gemeinsame Galerie
-- Einmal im Supabase-Dashboard unter "SQL Editor" einfügen und auf "Run" klicken.

create table if not exists public.gallery (
  id     bigint generated always as identity primary key,
  name   text    not null check (char_length(name) between 1 and 24),
  t      bigint  not null,
  secs   integer not null check (secs between 0 and 86400),
  theme  text    not null check (theme in ('bauklotz','neon','riso','pixel','pastell')),
  inv    boolean not null default false,
  blur   boolean not null default false,
  n      integer not null check (n between 4 and 20),
  p      jsonb   not null check (jsonb_typeof(p) = 'array' and jsonb_array_length(p) <= 400),
  created_at timestamptz not null default now()
);

-- Jeder mit dem Link darf lesen und neue Bilder anlegen, aber nichts ändern oder löschen.
alter table public.gallery enable row level security;

drop policy if exists "alle lesen" on public.gallery;
create policy "alle lesen" on public.gallery
  for select to anon, authenticated using (true);

drop policy if exists "alle speichern" on public.gallery;
create policy "alle speichern" on public.gallery
  for insert to anon, authenticated with check (true);

grant select, insert on public.gallery to anon, authenticated;

-- Nur die neuesten 50 Bilder behalten.
create or replace function public.gallery_keep_50()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  delete from public.gallery
  where id not in (select id from public.gallery order by id desc limit 50);
  return null;
end $$;

drop trigger if exists gallery_keep_50 on public.gallery;
create trigger gallery_keep_50
  after insert on public.gallery
  for each statement execute function public.gallery_keep_50();
