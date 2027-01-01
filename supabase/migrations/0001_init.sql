-- Marketplace: esquema inicial de base de datos
-- Aplicar con: supabase db push  (o pegar en SQL Editor del dashboard)

-- ============================================================
-- Perfiles de usuario (se crea automáticamente al registrarse)
-- ============================================================
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  phone text,
  role text not null default 'client' check (role in ('client', 'owner')),
  created_at timestamptz not null default now()
);

-- Trigger para crear el perfil al registrarse
create function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id, full_name)
  values (new.id, new.raw_user_meta_data->>'full_name');
  return new;
end;
$$;

create trigger on_auth_user_created
after insert on auth.users
for each row execute function public.handle_new_user();

-- ============================================================
-- Categorías
-- ============================================================
create table public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  slug text not null unique,
  created_at timestamptz not null default now()
);

-- ============================================================
-- Negocios (perfil del dueño)
-- ============================================================
create table public.businesses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references public.profiles(id) on delete cascade,
  name text not null,
  description text,
  logo_url text,
  address text,
  phone text,
  created_at timestamptz not null default now()
);

-- ============================================================
-- Productos
-- ============================================================
create table public.products (
  id uuid primary key default gen_random_uuid(),
  business_id uuid references public.businesses(id) on delete cascade,
  owner_id uuid not null references public.profiles(id) on delete cascade,
  title text not null,
  description text,
  price numeric(12,2) not null default 0,
  category_id uuid references public.categories(id) on delete set null,
  image_url text,
  status text not null default 'available'
    check (status in ('available', 'sold', 'draft')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index products_status_idx on public.products (status);
create index products_category_idx on public.products (category_id);
create index products_owner_idx on public.products (owner_id);

-- ============================================================
-- Favoritos del cliente
-- ============================================================
create table public.favorites (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  product_id uuid not null references public.products(id) on delete cascade,
  created_at timestamptz not null default now(),
  unique (user_id, product_id)
);

-- ============================================================
-- Alertas de producto (por palabra clave o categoría)
-- ============================================================
create table public.alerts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  keyword text,
  category_id uuid references public.categories(id) on delete set null,
  max_price numeric(12,2),
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create index alerts_user_idx on public.alerts (user_id);

-- ============================================================
-- Conversaciones de chat
-- ============================================================
create table public.conversations (
  id uuid primary key default gen_random_uuid(),
  buyer_id uuid not null references public.profiles(id) on delete cascade,
  seller_id uuid not null references public.profiles(id) on delete cascade,
  product_id uuid references public.products(id) on delete set null,
  created_at timestamptz not null default now(),
  unique (buyer_id, seller_id, product_id)
);

-- ============================================================
-- Mensajes de chat
-- ============================================================
create table public.messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references public.conversations(id) on delete cascade,
  sender_id uuid not null references public.profiles(id) on delete cascade,
  content text not null,
  created_at timestamptz not null default now()
);

create index messages_conversation_idx on public.messages (conversation_id, created_at);

-- ============================================================
-- RLS: cada usuario solo ve/edita lo suyo
-- ============================================================
alter table public.profiles enable row level security;
alter table public.categories enable row level security;
alter table public.businesses enable row level security;
alter table public.products enable row level security;
alter table public.favorites enable row level security;
alter table public.alerts enable row level security;
alter table public.conversations enable row level security;
alter table public.messages enable row level security;

-- profiles: el usuario lee y edita su propio perfil
create policy "profiles_select_own" on public.profiles
  for select using (auth.uid() = id);
create policy "profiles_update_own" on public.profiles
  for update using (auth.uid() = id);

-- categories: cualquiera autenticado puede leer
create policy "categories_select_all" on public.categories
  for select using (auth.role() = 'authenticated');

-- businesses: el dueño gestiona el suyo; los demás leen
create policy "businesses_select_all" on public.businesses
  for select using (auth.role() = 'authenticated');
create policy "businesses_insert_own" on public.businesses
  for insert with check (owner_id = auth.uid());
create policy "businesses_update_own" on public.businesses
  for update using (owner_id = auth.uid());

-- products: cualquiera autenticado lee los disponibles; el dueño gestiona los suyos
create policy "products_select_all" on public.products
  for select using (auth.role() = 'authenticated');
create policy "products_insert_own" on public.products
  for insert with check (owner_id = auth.uid());
create policy "products_update_own" on public.products
  for update using (owner_id = auth.uid());
create policy "products_delete_own" on public.products
  for delete using (owner_id = auth.uid());

-- favorites: el usuario gestiona los suyos
create policy "favorites_select_own" on public.favorites
  for select using (user_id = auth.uid());
create policy "favorites_insert_own" on public.favorites
  for insert with check (user_id = auth.uid());
create policy "favorites_delete_own" on public.favorites
  for delete using (user_id = auth.uid());

-- alerts: el usuario gestiona las suyas
create policy "alerts_select_own" on public.alerts
  for select using (user_id = auth.uid());
create policy "alerts_insert_own" on public.alerts
  for insert with check (user_id = auth.uid());
create policy "alerts_update_own" on public.alerts
  for update using (user_id = auth.uid());
create policy "alerts_delete_own" on public.alerts
  for delete using (user_id = auth.uid());

-- conversations: solo los participantes
create policy "conversations_select_participant" on public.conversations
  for select using (auth.uid() in (buyer_id, seller_id));
create policy "conversations_insert_participant" on public.conversations
  for insert with check (auth.uid() in (buyer_id, seller_id));

-- messages: solo los participantes de la conversación
create policy "messages_select_participant" on public.messages
  for select using (
    exists (
      select 1 from public.conversations c
      where c.id = messages.conversation_id
        and auth.uid() in (c.buyer_id, c.seller_id)
    )
  );
create policy "messages_insert_participant" on public.messages
  for insert with check (
    sender_id = auth.uid()
    and exists (
      select 1 from public.conversations c
      where c.id = messages.conversation_id
        and auth.uid() in (c.buyer_id, c.seller_id)
    )
  );

-- ============================================================
-- Storage: bucket para fotos de productos
-- ============================================================
insert into storage.buckets (id, name, public)
values ('product-images', 'product-images', true)
on conflict (id) do nothing;

create policy "product_images_read" on storage.objects
  for select using (bucket_id = 'product-images');
create policy "product_images_insert_own" on storage.objects
  for insert with check (
    bucket_id = 'product-images'
    and auth.uid()::text = (storage.foldername(name))[1]
  );
create policy "product_images_update_own" on storage.objects
  for update using (
    bucket_id = 'product-images'
    and auth.uid()::text = (storage.foldername(name))[1]
  );
create policy "product_images_delete_own" on storage.objects
  for delete using (
    bucket_id = 'product-images'
    and auth.uid()::text = (storage.foldername(name))[1]
  );
