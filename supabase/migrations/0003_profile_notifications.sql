-- Marketplace: agrega preferencia de notificaciones al perfil
-- Aplicar con: supabase db push  (o pegar en SQL Editor del dashboard)

alter table public.profiles
  add column if not exists notifications_enabled boolean not null default true;
