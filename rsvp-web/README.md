# Wedding RSVP page

Standalone static page (`index.html`) that saves RSVPs to a Supabase `rsvps` table.

## Setup
1. Run `schema.sql` in your Supabase project's SQL editor. Guests can insert only; nobody can read RSVPs through the public API.
2. In `index.html`, set `SUPABASE_URL` and `SUPABASE_ANON_KEY` (Project Settings → API; the anon/publishable key is safe in the browser).
3. Deploy the `rsvp-web` folder as a static site (e.g. Vercel with root directory `rsvp-web`).

View responses in the Supabase Table Editor (`rsvps`), or export them as CSV from there.
