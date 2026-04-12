-- Run this entire script in Supabase → SQL Editor → New query

-- 1. Concerts table
create table if not exists concerts (
  id                  text primary key,
  created_at          timestamp with time zone default now(),
  code                text,
  artist              text not null,
  date                date not null,
  venue               text,
  price               numeric,
  url                 text,
  notes               text,
  attendees           text[]   default '{}',
  tickets_bought_for  jsonb    default '{}',
  comments            jsonb    default '[]',
  created_by          text
);

-- 2. Known users table (stores all nicknames that have ever signed in)
create table if not exists known_users (
  name text primary key
);

-- 3. Row level security — open access (no login required)
alter table concerts    enable row level security;
alter table known_users enable row level security;

create policy "Public read concerts"    on concerts    for select using (true);
create policy "Public insert concerts"  on concerts    for insert with check (true);
create policy "Public update concerts"  on concerts    for update using (true);
create policy "Public delete concerts"  on concerts    for delete using (true);

create policy "Public read users"   on known_users for select using (true);
create policy "Public insert users" on known_users for insert with check (true);

-- 4. Real-time (so all browsers update instantly)
alter publication supabase_realtime add table concerts;
