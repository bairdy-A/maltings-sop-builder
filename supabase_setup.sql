-- Run this SQL in Supabase SQL Editor.
create table if not exists public.sops (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null default 'Untitled SOP',
  category text not null default 'Production',
  status text not null default 'Draft',
  purpose text default '',
  responsibilities text default '',
  safety text default '',
  steps jsonb not null default '[]'::jsonb,
  abnormal text default '',
  completion text default '',
  photos jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.sops enable row level security;
drop policy if exists "Users can view their own SOPs" on public.sops;
create policy "Users can view their own SOPs" on public.sops for select using (auth.uid() = user_id);
drop policy if exists "Users can insert their own SOPs" on public.sops;
create policy "Users can insert their own SOPs" on public.sops for insert with check (auth.uid() = user_id);
drop policy if exists "Users can update their own SOPs" on public.sops;
create policy "Users can update their own SOPs" on public.sops for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users can delete their own SOPs" on public.sops;
create policy "Users can delete their own SOPs" on public.sops for delete using (auth.uid() = user_id);

insert into storage.buckets (id, name, public) values ('sop-photos','sop-photos',false)
on conflict (id) do nothing;

drop policy if exists "Users can upload their SOP photos" on storage.objects;
create policy "Users can upload their SOP photos" on storage.objects for insert to authenticated
with check (bucket_id = 'sop-photos' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "Users can read their SOP photos" on storage.objects;
create policy "Users can read their SOP photos" on storage.objects for select to authenticated
using (bucket_id = 'sop-photos' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "Users can delete their SOP photos" on storage.objects;
create policy "Users can delete their SOP photos" on storage.objects for delete to authenticated
using (bucket_id = 'sop-photos' and (storage.foldername(name))[1] = auth.uid()::text);
