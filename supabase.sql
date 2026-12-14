-- SadLink Supabase schema - run in Supabase SQL Editor
create table if not exists profiles (id uuid primary key default gen_random_uuid(), username text unique not null, display_name text, bio text, avatar_url text, created_at timestamptz default now());
create table if not exists links (id uuid primary key default gen_random_uuid(), profile_id uuid references profiles(id) on delete cascade, title text not null, url text not null, category text check (category in ('Support','Community','Gaming','Store','Social')), position int default 0, is_on boolean default true, created_at timestamptz default now());
create table if not exists stars (id uuid primary key default gen_random_uuid(), name text not null, category text, country text, platform text, followers bigint default 0, is_arab boolean default false, is_live boolean default false);
alter table profiles enable row level security;
alter table links enable row level security;
alter table stars enable row level security;
create policy "public read profiles" on profiles for select using (true);
create policy "public read links" on links for select using (true);
create policy "public read stars" on stars for select using (true);
insert into profiles (username, display_name, bio) values ('sa3doontv','SA3DOON','Gaming Content Creator') on conflict (username) do nothing;
