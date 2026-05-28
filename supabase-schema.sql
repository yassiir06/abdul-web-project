create extension if not exists pgcrypto;

create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  lead_type text not null check (lead_type in ('booking', 'quote')),
  name text not null,
  phone text not null,
  plate text,
  service text not null,
  vehicle text,
  message text,
  reason text,
  appointment_date text,
  appointment_time text,
  page text,
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists leads_created_at_idx on public.leads (created_at desc);
create index if not exists leads_plate_idx on public.leads (plate);
create index if not exists leads_type_idx on public.leads (lead_type);

create table if not exists public.site_content (
  slug text primary key,
  data jsonb not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.vehicle_statuses (
  id uuid primary key default gen_random_uuid(),
  plate text not null,
  status text not null default 'En curso',
  progress integer not null default 0 check (progress >= 0 and progress <= 100),
  message text not null default '',
  steps jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists vehicle_statuses_plate_idx on public.vehicle_statuses (plate);
create index if not exists vehicle_statuses_updated_at_idx on public.vehicle_statuses (updated_at desc);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists site_content_set_updated_at on public.site_content;
create trigger site_content_set_updated_at
before update on public.site_content
for each row execute function public.set_updated_at();

drop trigger if exists vehicle_statuses_set_updated_at on public.vehicle_statuses;
create trigger vehicle_statuses_set_updated_at
before update on public.vehicle_statuses
for each row execute function public.set_updated_at();

alter table public.leads enable row level security;
alter table public.site_content enable row level security;
alter table public.vehicle_statuses enable row level security;

insert into public.vehicle_statuses (plate, status, progress, message, steps)
values (
  '1234 ABC',
  'En curso',
  62,
  'Diagnosis completada. Pendiente de confirmacion de presupuesto para piezas.',
  '["Recepcion", "Diagnosis", "Presupuesto", "Reparacion", "Entrega"]'::jsonb
)
on conflict do nothing;
