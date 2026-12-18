# VELORA STREAM — Complete repair package

## Included
- `index.html` — complete website, original visual design retained, improved upload error handling.
- `supabase-config.js` — connection settings for the Supabase project currently configured in your uploaded ZIP.
- `VELORA-COMPLETE-SETUP.sql` — one consolidated, rerunnable database + Storage setup.
- `index.html.json` — original project metadata.

## Setup (do these in order)
1. Open Supabase Dashboard for the project configured in `supabase-config.js`.
2. Open SQL Editor.
3. Paste all of `VELORA-COMPLETE-SETUP.sql` and click Run. Wait for Success.
4. Publish `index.html`, `supabase-config.js`, and `index.html.json` together in the same website folder (GitHub Pages/Netlify/Vercel).
5. Refresh the website and try a small test video first.

## Important
- The script preserves existing film records; it does not wipe the `streams` catalogue.
- The website still needs the Supabase project URL and public anon key in `supabase-config.js`. These are the existing project's public client settings, not a new Supabase project.
- If you want a genuinely new Supabase project, create it in Supabase first and replace both values in `supabase-config.js` with that project's URL and anon/publishable key.
- This setup permits public anonymous uploads because the current website has no secure admin sign-in gate. Anyone who discovers the upload page may be able to upload files. For a public production site, add authenticated admin-only uploads before opening it widely.
- Storage/project file-size limits still apply. If a video is too large, Supabase will reject it; reduce the video size or increase the project's allowed file size where your plan permits.
- Never put a Supabase `service_role` key in browser code.


SQL DEPENDENCY FIX:
The setup SQL now drops the obsolete public.stream_stats view with CASCADE
so legacy views that depend on it do not block setup. It then creates the
stream_stats table used by the current VELORA setup. Existing streams,
videos, and posters are not deleted by this change. Any legacy views removed
by CASCADE are database views (not the underlying stream records).


IDENTIFIER TYPE FIX:
Aligned streams.id, stream_views.stream_id, stream_ratings.stream_id,
stream_stats.id, and the stats refresh function argument to BIGINT.
This matches the existing database's public.streams.id type reported by
Supabase (UUID vs BIGINT mismatch). This script does not delete stream records.
The stream_stats table is retained if already created; if it was created
with an incompatible UUID key, remove/recreate only that derived stats table
after checking dependent legacy views.
