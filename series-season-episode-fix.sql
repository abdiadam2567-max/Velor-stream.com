-- VELORA STREAM: add Season and Episode numbers for uploaded Series.
-- Run once in Supabase SQL Editor before uploading Series episodes.
ALTER TABLE public.streams
  ADD COLUMN IF NOT EXISTS season_number integer,
  ADD COLUMN IF NOT EXISTS episode_number integer;

ALTER TABLE public.streams
  DROP CONSTRAINT IF EXISTS streams_season_number_positive,
  DROP CONSTRAINT IF EXISTS streams_episode_number_positive;

ALTER TABLE public.streams
  ADD CONSTRAINT streams_season_number_positive
    CHECK (season_number IS NULL OR season_number >= 1),
  ADD CONSTRAINT streams_episode_number_positive
    CHECK (episode_number IS NULL OR episode_number >= 1);
