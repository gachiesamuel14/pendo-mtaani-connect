-- Enable PostGIS
create extension if not exists postgis with schema extensions;

-- Profiles table
create table if not exists public.profiles (
  id uuid references auth.users on delete cascade primary key,
  name text,
  age int,
  gender text,
  looking_for text,
  bio text,
  county text,
  tribe text,
  religion text,
  interests text[],
  mode text default 'casual', -- student, professional, church, casual
  avatar_url text,
  location extensions.geography(POINT, 4326),
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Likes
create table if not exists public.likes (
  id uuid primary key default gen_random_uuid(),
  from_user uuid references public.profiles(id) on delete cascade,
  to_user uuid references public.profiles(id) on delete cascade,
  created_at timestamptz default now(),
  unique(from_user, to_user)
);

-- Matches (mutual likes)
create table if not exists public.matches (
  id uuid primary key default gen_random_uuid(),
  user1 uuid references public.profiles(id) on delete cascade,
  user2 uuid references public.profiles(id) on delete cascade,
  created_at timestamptz default now(),
  unique(user1, user2)
);

-- Messages
create table if not exists public.messages (
  id uuid primary key default gen_random_uuid(),
  match_id uuid references public.matches(id) on delete cascade,
  sender uuid references public.profiles(id) on delete cascade,
  content text,
  created_at timestamptz default now()
);

-- Reports
create table if not exists public.reports (
  id uuid primary key default gen_random_uuid(),
  reporter uuid references public.profiles(id),
  reported uuid references public.profiles(id),
  reason text,
  created_at timestamptz default now()
);

-- Nearby profiles RPC
create or replace function public.nearby_profiles(
  lat float,
  lng float,
  radius_km float default 50
)
returns table (
  id uuid,
  name text,
  age int,
  bio text,
  county text,
  avatar_url text,
  distance_km float
)
language sql
stable
as $$
  select
    p.id,
    p.name,
    p.age,
    p.bio,
    p.county,
    p.avatar_url,
    extensions.st_distance(p.location, extensions.st_point(lng, lat)::extensions.geography) / 1000 as distance_km
  from public.profiles p
  where p.location is not null
    and extensions.st_dwithin(
      p.location,
      extensions.st_point(lng, lat)::extensions.geography,
      radius_km * 1000
    )
  order by distance_km;
$$;

-- Enable RLS
alter table public.profiles enable row level security;
alter table public.likes enable row level security;
alter table public.matches enable row level security;
alter table public.messages enable row level security;
alter table public.reports enable row level security;

-- Basic policies (expand as needed)
create policy "Public profiles are viewable by everyone" on public.profiles for select using (true);
create policy "Users can update own profile" on public.profiles for update using (auth.uid() = id);
create policy "Users can insert own profile" on public.profiles for insert with check (auth.uid() = id);

-- Index for location
create index if not exists profiles_location_idx on public.profiles using gist (location);
