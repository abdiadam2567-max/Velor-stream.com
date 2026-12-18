-- VELORA STREAM: Complete Storage Buckets & Policies Fix
-- Run this once in Supabase Dashboard > SQL Editor.

-- 1. Create or ensure public buckets exist
insert into storage.buckets (id, name, public)
values
  ('posters', 'posters', true),
  ('videos', 'videos', true)
on conflict (id) do update
set public = true;

-- 2. Remove old conflicting policies if any
drop policy if exists "Public Access Posters" on storage.objects;
drop policy if exists "Public Upload Posters" on storage.objects;
drop policy if exists "Public Access Videos" on storage.objects;
drop policy if exists "Public Upload Videos" on storage.objects;

-- 3. Allow public read access (so visitors see posters & videos)
create policy "Public Access Posters"
on storage.objects for select
using ( bucket_id = 'posters' );

create policy "Public Access Videos"
on storage.objects for select
using ( bucket_id = 'videos' );

-- 4. Allow uploads to posters and videos buckets
create policy "Public Upload Posters"
on storage.objects for insert
with check ( bucket_id = 'posters' );

create policy "Public Upload Videos"
on storage.objects for insert
with check ( bucket_id = 'videos' );
