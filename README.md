# VELORA STREAM — Updated Website Package

This package keeps the existing VELORA STREAM design and connects the website code to the Supabase database schema that has already been installed in your project.

## Files
- `index.html` — complete website, existing styling/layout/player retained, with Supabase catalogue loading, view tracking, ratings, and automatic ranking.
- `supabase-config.js` — existing Supabase project URL and public anon key.
- `index.html.json` — original project metadata.

## Important: SQL is already installed
Do **not** run the old SQL files from earlier ZIP versions. This updated website code uses the schema you already installed:
- `public.streams`
- `public.stream_views` with `stream_id`, `viewer_id`, `viewed_at`
- `public.stream_ratings` with `stream_id`, `user_id`, `rating`
- `public.stream_stats` with `views`, `average_rating`, and `total_ratings`

## Deploy
1. Extract this ZIP.
2. Upload `index.html`, `supabase-config.js`, and `index.html.json` to your hosting project (Netlify).
3. Keep the files together in the same published folder.
4. Publish/redeploy the site.

## How the features work
- Catalogue loads from Supabase `streams`.
- Movie/Series classification uses `is_series` and `type`.
- View count is recorded once per browser for each title using browser local storage; clearing browser data can allow another count.
- Ratings are 1–5 and require a signed-in Supabase account. Each signed-in user can update their rating for a title.
- Top 10 and Trending rows sort automatically using saved view counts; genre rows sort by the average rating.
- The existing visual design and player layout have not intentionally been redesigned.

## Security note
The browser uses only the Supabase public anon key. Never place a Supabase `service_role` key in website files.


## Storage bucket repair
The upload form stores poster files in `posters` and video files in `videos`.
If the site shows **Bucket not found**, open `storage-buckets-fix.sql` in
Supabase Dashboard > SQL Editor and run it once. Then retry the upload.
This script only creates/restores the two bucket records; it does not recreate
your database tables. Existing Storage upload policies are not changed.

## Series Season / Episode fields
The Upload form now reveals Season Number and Episode Number when SERIES or TV Show is selected.
Run `series-season-episode-fix.sql` once in Supabase SQL Editor before publishing the updated site.
Each uploaded video is saved as one episode with its season and episode numbers.
