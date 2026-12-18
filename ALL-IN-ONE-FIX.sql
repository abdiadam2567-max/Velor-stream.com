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


-- 5. Add Season and Episode numbers for Series uploads
alter table public.streams
  add column if not exists season_number integer,
  add column if not exists episode_number integer;

alter table public.streams
  drop constraint if exists streams_season_number_positive,
  drop constraint if exists streams_episode_number_positive;

alter table public.streams
  add constraint streams_season_number_positive
    check (season_number is null or season_number >= 1),
  add constraint streams_episode_number_positive
    check (episode_number is null or episode_number >= 1);
