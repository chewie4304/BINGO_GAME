-- ============================================================================
-- JESUS Christmas Bingo — Supabase Schema
-- Paste this entire script into the Supabase SQL Editor and click "Run".
-- ============================================================================

-- 1. Themes (allows adding new holiday or classroom themes later)
create table if not exists public.bingo_themes (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  name text not null,
  header_letters jsonb not null default '["J","E","S","U","S"]'::jsonb,
  created_at timestamptz not null default now()
);

-- 2. Tiles (50 tiles per theme: 10 per column)
create table if not exists public.bingo_tiles (
  id uuid primary key default gen_random_uuid(),
  theme_id uuid not null references public.bingo_themes(id) on delete cascade,
  tile_code text not null,         -- e.g. 'J_01'
  column_key text not null,        -- 'J', 'E', 'S1', 'U', 'S2'
  column_index int not null,       -- 0..4
  slot_index int not null,         -- 1..10
  name text not null,
  image_url text not null,
  unique(theme_id, tile_code)
);

-- 3. Fun Classroom Actions (paired randomly on each draw)
create table if not exists public.bingo_actions (
  id uuid primary key default gen_random_uuid(),
  text text not null,
  is_quiet_friendly boolean not null default false,
  created_at timestamptz not null default now()
);

-- 4. Active / Saved Games (tracks called tiles across devices)
create table if not exists public.bingo_games (
  id text primary key,             -- e.g. 'default-christmas-jesus'
  theme_slug text not null default 'christmas-jesus',
  called_tile_codes jsonb not null default '[]'::jsonb,
  quiet_mode boolean not null default false,
  updated_at timestamptz not null default now()
);

-- 5. Generated Student Cards (stores Card # layouts for instant winner checks)
create table if not exists public.bingo_cards (
  id uuid primary key default gen_random_uuid(),
  game_id text not null references public.bingo_games(id) on delete cascade,
  card_number int not null,
  grid jsonb not null,             -- 5x5 array of tile_code strings (center = 'FREE')
  created_at timestamptz not null default now(),
  unique(game_id, card_number)
);

-- ============================================================================
-- Row Level Security (Classroom-friendly public read/write for game state)
-- Note: Only use your public anon key in config.js (never service_role).
-- ============================================================================
alter table public.bingo_themes enable row level security;
alter table public.bingo_tiles enable row level security;
alter table public.bingo_actions enable row level security;
alter table public.bingo_games enable row level security;
alter table public.bingo_cards enable row level security;

create policy "Public read themes" on public.bingo_themes for select using (true);
create policy "Public read tiles" on public.bingo_tiles for select using (true);
create policy "Public read actions" on public.bingo_actions for select using (true);

create policy "Public read games" on public.bingo_games for select using (true);
create policy "Public insert games" on public.bingo_games for insert with check (true);
create policy "Public update games" on public.bingo_games for update using (true);

create policy "Public read cards" on public.bingo_cards for select using (true);
create policy "Public insert cards" on public.bingo_cards for insert with check (true);
create policy "Public delete cards" on public.bingo_cards for delete using (true);

-- ============================================================================
-- Seed Default Theme & Sample Classroom Actions
-- ============================================================================
insert into public.bingo_themes (slug, name, header_letters)
values ('christmas-jesus', 'Christmas JESUS Bingo', '["J","E","S","U","S"]')
on conflict (slug) do nothing;

insert into public.bingo_games (id, theme_slug, called_tile_codes, quiet_mode)
values ('default-christmas-jesus', 'christmas-jesus', '[]'::jsonb, false)
on conflict (id) do nothing;

insert into public.bingo_actions (text, is_quiet_friendly) values
  ('Clap, clap, tap your head!', false),
  ('Stand up, turn around, and sit down!', false),
  ('Tap the table twice and shout "WOO!"', false),
  ('Give your neighbor a festive high-five!', false),
  ('Strike your best superhero pose for 3 seconds!', false),
  ('Do 3 silent air-jumps with jazz hands!', false),
  ('Ring an imaginary jingle bell and say "Ho Ho Ho!"', false),
  ('Do a slow-motion celebratory wave!', true),
  ('Give a silent thumbs-up and big smile!', true),
  ('Pat your own shoulder and nod twice!', true),
  ('Touch your nose and wiggle your fingers!', true),
  ('Trace a star in the air with your finger!', true);
