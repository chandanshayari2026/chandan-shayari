-- CHANDAN SHAYARI database schema
-- Run this only in the dedicated Chandan Shayari Supabase project.
create table if not exists public.shayari (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 100),
  content text not null check (char_length(content) between 1 and 3000),
  category text not null default 'Other' check (category in ('Love','Sad','Life','Friendship','Motivation','Other')),
  status text not null default 'draft' check (status in ('draft','published')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.shayari enable row level security;
drop policy if exists "Public can read published shayari" on public.shayari;
create policy "Public can read published shayari" on public.shayari
for select to anon, authenticated using (status = 'published');
drop policy if exists "Admins can read all shayari" on public.shayari;
create policy "Admins can read all shayari" on public.shayari
for select to authenticated using ((auth.jwt()->'app_metadata'->>'role') = 'admin');
drop policy if exists "Admins can add shayari" on public.shayari;
create policy "Admins can add shayari" on public.shayari
for insert to authenticated with check ((auth.jwt()->'app_metadata'->>'role') = 'admin');
drop policy if exists "Admins can update shayari" on public.shayari;
create policy "Admins can update shayari" on public.shayari
for update to authenticated
using ((auth.jwt()->'app_metadata'->>'role') = 'admin')
with check ((auth.jwt()->'app_metadata'->>'role') = 'admin');
drop policy if exists "Admins can delete shayari" on public.shayari;
create policy "Admins can delete shayari" on public.shayari
for delete to authenticated using ((auth.jwt()->'app_metadata'->>'role') = 'admin');
grant select on public.shayari to anon, authenticated;
grant insert, update, delete on public.shayari to authenticated;
