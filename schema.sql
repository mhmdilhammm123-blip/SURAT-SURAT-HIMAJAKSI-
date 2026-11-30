-- Tempel semua ini di Supabase > SQL Editor > Run
create table public.surat (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  jenis text not null check (jenis in ('pengurus','panitia')),
  panitia text not null default '',
  arah text not null check (arah in ('masuk','keluar')),
  no int not null,
  tgl date, perihal text, pihak text, ket text,
  files jsonb not null default '[]',
  created bigint
);
create table public.panitia (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  primary key (user_id, name)
);
alter table public.surat enable row level security;
alter table public.panitia enable row level security;
create policy "surat milik sendiri" on public.surat for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "panitia milik sendiri" on public.panitia for all using (user_id = auth.uid()) with check (user_id = auth.uid());

insert into storage.buckets (id, name, public) values ('surat','surat', false) on conflict (id) do nothing;
create policy "file milik sendiri" on storage.objects for all to authenticated
  using (bucket_id = 'surat' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'surat' and (storage.foldername(name))[1] = auth.uid()::text);
