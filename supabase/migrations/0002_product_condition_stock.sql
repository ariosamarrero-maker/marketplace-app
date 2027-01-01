-- Marketplace: agrega condición y stock a productos
-- Aplicar con: supabase db push  (o pegar en SQL Editor del dashboard)

alter table public.products
  add column if not exists condition text not null default 'nuevo'
    check (condition in ('nuevo', 'usado'));

alter table public.products
  add column if not exists stock integer not null default 0;