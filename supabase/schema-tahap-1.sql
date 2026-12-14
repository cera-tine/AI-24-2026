-- ============================================================
-- KantinKilat & LombaLink — Tahap 1
-- Tabel: pendaftar (waitlist) + profil (akun)
-- Jalankan di Supabase > SQL Editor > New query > Run
-- ============================================================

create extension if not exists "pgcrypto";

-- ------------------------------------------------------------
-- 1. PROFIL (dibuat otomatis saat user sign up)
-- ------------------------------------------------------------
create table if not exists public.profil (
  id          uuid primary key references auth.users(id) on delete cascade,
  nama        text not null default '',
  peran       text not null default 'mahasiswa',
  kampus      text default '',
  whatsapp    text default '',
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

alter table public.profil enable row level security;

-- user hanya bisa lihat & ubah profilnya sendiri
drop policy if exists "profil_select_sendiri" on public.profil;
create policy "profil_select_sendiri"
  on public.profil for select
  using (auth.uid() = id);

drop policy if exists "profil_update_sendiri" on public.profil;
create policy "profil_update_sendiri"
  on public.profil for update
  using (auth.uid() = id)
  with check (auth.uid() = id);

drop policy if exists "profil_insert_sendiri" on public.profil;
create policy "profil_insert_sendiri"
  on public.profil for insert
  with check (auth.uid() = id);

-- fungsi: buat profil otomatis setelah sign up
create or replace function public.buat_profil_baru()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profil (id, nama, peran, kampus, whatsapp)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'nama', ''),
    coalesce(new.raw_user_meta_data->>'peran', 'mahasiswa'),
    coalesce(new.raw_user_meta_data->>'kampus', ''),
    coalesce(new.raw_user_meta_data->>'whatsapp', '')
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists trg_buat_profil_baru on auth.users;
create trigger trg_buat_profil_baru
  after insert on auth.users
  for each row execute function public.buat_profil_baru();

-- ------------------------------------------------------------
-- 2. PENDAFTAR (waitlist / minat) — boleh diisi tanpa login
-- ------------------------------------------------------------
create table if not exists public.pendaftar (
  id            bigserial primary key,
  nama          text not null,
  email         text not null,
  kampus        text default '',
  peran         text default '',
  paket         text not null default 'gratis',
  sumber        text default '',
  catatan       text default '',
  status        text not null default 'baru',
  user_id       uuid references auth.users(id) on delete set null,
  created_at    timestamptz not null default now()
);

create index if not exists idx_pendaftar_email on public.pendaftar (lower(email));
create index if not exists idx_pendaftar_created on public.pendaftar (created_at desc);

alter table public.pendaftar enable row level security;

-- siapa pun (anon) boleh MENDaftar, tapi tidak boleh membaca
drop policy if exists "pendaftar_insert_publik" on public.pendaftar;
create policy "pendaftar_insert_publik"
  on public.pendaftar for insert
  to anon, authenticated
  with check (true);

-- user hanya bisa melihat pendaftarannya sendiri (berdasarkan email akunnya)
drop policy if exists "pendaftar_select_sendiri" on public.pendaftar;
create policy "pendaftar_select_sendiri"
  on public.pendaftar for select
  to authenticated
  using (
    user_id = auth.uid()
    or lower(email) = lower(coalesce(auth.jwt()->>'email', ''))
  );

-- tidak ada policy UPDATE/DELETE untuk publik.
-- Admin (service role / dashboard) tetap bisa mengelola semuanya.

-- ------------------------------------------------------------
-- 3. Cegah pendaftaran ganda (email sama, paket sama)
-- ------------------------------------------------------------
create unique index if not exists uq_pendaftar_email_paket
  on public.pendaftar (lower(email), paket);

-- ------------------------------------------------------------
-- 4. Statistik publik sederhana (untuk ditampilkan di web)
-- ------------------------------------------------------------
create or replace function public.statistik_pendaftar()
returns table (total bigint)
language sql
security definer
set search_path = public
as $$
  select count(*)::bigint from public.pendaftar;
$$;

grant execute on function public.statistik_pendaftar() to anon, authenticated;
