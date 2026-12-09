-- HBingo: esquema opcional para persistencia futura.
-- La versión inicial incluida usa Supabase Realtime Broadcast + Presence y no requiere estas tablas.
-- Ejecuta este SQL solo si deseas guardar salas, jugadores y eventos en la base de datos.

create table if not exists public.hb_rooms (
  id uuid primary key default gen_random_uuid(),
  room_code text not null unique check (char_length(room_code) = 6),
  host_user_id uuid,
  status text not null default 'waiting' check (status in ('waiting','playing','finished')),
  created_at timestamptz not null default now()
);

create table if not exists public.hb_players (
  id uuid primary key default gen_random_uuid(),
  room_id uuid not null references public.hb_rooms(id) on delete cascade,
  display_name text not null check (char_length(display_name) between 1 and 24),
  joined_at timestamptz not null default now(),
  score integer not null default 0
);

create table if not exists public.hb_answers (
  id uuid primary key default gen_random_uuid(),
  room_id uuid not null references public.hb_rooms(id) on delete cascade,
  player_id uuid not null references public.hb_players(id) on delete cascade,
  category text not null check (category in ('song','decade','exact','artist','range')),
  answer text not null,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  created_at timestamptz not null default now()
);

alter table public.hb_rooms enable row level security;
alter table public.hb_players enable row level security;
alter table public.hb_answers enable row level security;

-- No se crean políticas permisivas aquí deliberadamente.
-- Para producción, diseña políticas RLS que validen pertenencia a la sala y permisos del Host.
