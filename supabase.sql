create extension if not exists pgcrypto;
create table if not exists public.participants (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  alias text not null,
  created_at timestamptz not null default now()
);
alter table public.participants enable row level security;
-- El acceso a esta tabla se realiza desde las rutas del servidor con SERVICE_ROLE_KEY.
-- No crear políticas públicas para SELECT, UPDATE ni DELETE.
