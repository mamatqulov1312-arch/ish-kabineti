-- Run once in YOUR Supabase project's SQL Editor.
-- This script creates an isolated table and PRIVATE bucket for this app.
begin;
create table if not exists public.kabinet_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  kind text not null check (kind in ('document','task','template','law','event','note','link','folder')),
  title text not null check (length(title) between 1 and 500),
  body text not null default '',
  due date,
  folder uuid,
  done boolean not null default false,
  path text,
  filename text,
  size bigint,
  created_at timestamptz not null default now(),
  check (path is null or split_part(path,'/',1)=user_id::text)
);
create index if not exists kabinet_items_owner on public.kabinet_items(user_id,created_at desc);
alter table public.kabinet_items enable row level security;
revoke all on public.kabinet_items from anon;
grant select,insert,update,delete on public.kabinet_items to authenticated;
drop policy if exists "kabinet owner read" on public.kabinet_items;
create policy "kabinet owner read" on public.kabinet_items for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists "kabinet owner insert" on public.kabinet_items;
create policy "kabinet owner insert" on public.kabinet_items for insert to authenticated with check ((select auth.uid())=user_id);
drop policy if exists "kabinet owner update" on public.kabinet_items;
create policy "kabinet owner update" on public.kabinet_items for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
drop policy if exists "kabinet owner delete" on public.kabinet_items;
create policy "kabinet owner delete" on public.kabinet_items for delete to authenticated using ((select auth.uid())=user_id);
insert into storage.buckets (id,name,public,file_size_limit) values ('kabinet-files','kabinet-files',false,52428800) on conflict (id) do update set public=false,file_size_limit=52428800;
drop policy if exists "kabinet file read" on storage.objects;
create policy "kabinet file read" on storage.objects for select to authenticated using (bucket_id='kabinet-files' and (storage.foldername(name))[1]=(select auth.uid())::text);
drop policy if exists "kabinet file insert" on storage.objects;
create policy "kabinet file insert" on storage.objects for insert to authenticated with check (bucket_id='kabinet-files' and (storage.foldername(name))[1]=(select auth.uid())::text);
drop policy if exists "kabinet file delete" on storage.objects;
create policy "kabinet file delete" on storage.objects for delete to authenticated using (bucket_id='kabinet-files' and (storage.foldername(name))[1]=(select auth.uid())::text);
commit;
