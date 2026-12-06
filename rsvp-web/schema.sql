-- RSVP table for the wedding page.
create table if not exists public.rsvps (
  id          uuid primary key default gen_random_uuid(),
  full_name   text not null check (char_length(btrim(full_name)) between 1 and 120),
  email       text check (email is null or (char_length(email) <= 254 and email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$')),
  attending   boolean not null,
  note        text check (note is null or char_length(note) <= 2000),
  created_at  timestamptz not null default now()
);

alter table public.rsvps enable row level security;

-- Guests (anon key) may only submit; nobody can read RSVPs through the public API.
drop policy if exists "Anyone can submit an RSVP" on public.rsvps;
create policy "Anyone can submit an RSVP"
  on public.rsvps for insert
  to anon, authenticated
  with check (true);

grant insert on public.rsvps to anon, authenticated;
