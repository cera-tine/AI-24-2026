-- ============================================================
-- KantinKilat & LombaLink — Tahap 2
-- Tabel app view setelah login:
--   - lomba        : data lomba untuk LombaLink ("Siap cari lomba")
--   - menu_kantin  : data menu untuk KantinKilat ("Siap pesan")
--   - pesanan      : pesanan menu dari user yang sudah login
--
-- Jalankan di Supabase > SQL Editor > New query > Run
-- (cukup sekali; aman dijalankan ulang)
-- ============================================================

-- ------------------------------------------------------------
-- 1. LOMBA (LombaLink)
-- ------------------------------------------------------------
create table if not exists public.lomba (
  id            text primary key,
  judul         text not null,
  penyelenggara text not null default '',
  kategori      text not null default 'Umum',
  deadline      date,
  lokasi        text not null default 'Online',
  deskripsi     text not null default '',
  link          text not null default '',
  created_at    timestamptz not null default now()
);

alter table public.lomba enable row level security;

drop policy if exists "lomba_baca_publik" on public.lomba;
create policy "lomba_baca_publik"
  on public.lomba for select
  to anon, authenticated
  using (true);

grant select on public.lomba to anon, authenticated;

-- ------------------------------------------------------------
-- 2. MENU KANTIN (KantinKilat)
-- ------------------------------------------------------------
create table if not exists public.menu_kantin (
  id          text primary key,
  nama        text not null,
  kantin      text not null default '',
  kategori    text not null default 'Makanan',
  harga       integer not null default 0,
  deskripsi   text not null default '',
  tersedia    boolean not null default true,
  created_at  timestamptz not null default now()
);

alter table public.menu_kantin enable row level security;

drop policy if exists "menu_baca_publik" on public.menu_kantin;
create policy "menu_baca_publik"
  on public.menu_kantin for select
  to anon, authenticated
  using (true);

grant select on public.menu_kantin to anon, authenticated;

-- ------------------------------------------------------------
-- 3. PESANAN (KantinKilat)
-- ------------------------------------------------------------
create table if not exists public.pesanan (
  id          bigserial primary key,
  user_id     uuid not null references auth.users(id) on delete cascade,
  nama        text not null default '',
  email       text not null default '',
  items       jsonb not null default '[]'::jsonb,
  total       integer not null default 0,
  catatan     text not null default '',
  status      text not null default 'baru',
  created_at  timestamptz not null default now()
);

alter table public.pesanan enable row level security;

drop policy if exists "pesanan_insert_sendiri" on public.pesanan;
create policy "pesanan_insert_sendiri"
  on public.pesanan for insert
  to authenticated
  with check (user_id = auth.uid());

drop policy if exists "pesanan_select_sendiri" on public.pesanan;
create policy "pesanan_select_sendiri"
  on public.pesanan for select
  to authenticated
  using (user_id = auth.uid());

grant select, insert on public.pesanan to authenticated;
grant usage, select on sequence public.pesanan_id_seq to authenticated;

-- ------------------------------------------------------------
-- 4. DATA CONTOH (ganti / tambah lewat Supabase Table Editor)
-- ------------------------------------------------------------
insert into public.lomba (id, judul, penyelenggara, kategori, deadline, lokasi, deskripsi, link) values
  ('gemastik-2027', 'Gemastik XVII 2027', 'Kemendikbudristek', 'Teknologi', '2027-06-30', 'Online',
   'Kompetisi mahasiswa bidang TIK: pengembangan aplikasi, keamanan siber, data mining, dan desain antarmuka.',
   'https://example.com/lomba/gemastik-2027'),
  ('inovasi-digital-2027', 'Lomba Inovasi Digital Mahasiswa 2027', 'Kementerian Pendidikan', 'Teknologi', '2027-03-15', 'Online',
   'Ajukan ide dan prototipe solusi digital untuk masalah kampus atau masyarakat sekitar.',
   'https://example.com/lomba/inovasi-digital-2027'),
  ('business-plan-2027', 'National Business Plan Competition 2027', 'BEM Fakultas Ekonomi', 'Bisnis', '2027-02-28', 'Hybrid',
   'Susun rencana bisnis yang realistis dan presentasikan di hadapan juri industri.',
   'https://example.com/lomba/business-plan-2027'),
  ('uiux-challenge-2027', 'UI/UX Design Challenge 2027', 'Komunitas Desain Kampus', 'Desain', '2027-04-10', 'Online',
   'Rancang solusi antarmuka yang ramah pengguna untuk aplikasi layanan mahasiswa.',
   'https://example.com/lomba/uiux-challenge-2027'),
  ('esai-energi-2027', 'Esai Nasional "Energi Terbarukan" 2027', 'Himpunan Mahasiswa Teknik', 'Esai', '2027-01-31', 'Online',
   'Tulis gagasan kritis tentang transisi energi dan peran mahasiswa di dalamnya.',
   'https://example.com/lomba/esai-energi-2027'),
  ('hackathon-smart-campus-2027', 'Hackathon Smart Campus 2027', 'Komunitas Developer Kampus', 'Teknologi', '2027-05-20', 'Offline — Malang',
   'Hackathon 24 jam untuk membangun solusi cerdas bagi kehidupan kampus.',
   'https://example.com/lomba/hackathon-smart-campus-2027'),
  ('olimpiade-sains-2027', 'Olimpiade Sains Mahasiswa 2027', 'Himpunan Mahasiswa Sains', 'Sains', '2027-07-12', 'Online',
   'Uji pemahaman sains dan kemampuan memecahkan soal tingkat nasional.',
   'https://example.com/lomba/olimpiade-sains-2027'),
  ('poster-2027', 'Photography & Poster Contest 2027', 'BEM Kampus', 'Desain', '2027-02-14', 'Online',
   'Kirim karya visual bertema kehidupan kampus dan kolaborasi mahasiswa.',
   'https://example.com/lomba/poster-2027')
on conflict (id) do nothing;

insert into public.menu_kantin (id, nama, kantin, kategori, harga, deskripsi, tersedia) values
  ('nasi-goreng-teknik', 'Nasi Goreng Spesial', 'Kantin Teknik', 'Makanan', 12000,
   'Nasi goreng dengan telur, sayur, dan kerupuk.', true),
  ('ayam-geprek-teknik', 'Ayam Geprek Sambal Matah', 'Kantin Teknik', 'Makanan', 15000,
   'Ayam crispy dengan sambal matah segar dan nasi hangat.', true),
  ('mie-ayam-pusat', 'Mie Ayam Bakso', 'Kantin Pusat', 'Makanan', 13000,
   'Mie ayam buatan sendiri dengan bakso sapi dan pangsit.', true),
  ('nasi-pecel-pusat', 'Nasi Pecel Komplit', 'Kantin Pusat', 'Makanan', 11000,
   'Nasi, sayur rebus, sambal kacang, dan lauk pilihan.', true),
  ('es-teh-pusat', 'Es Teh Manis', 'Kantin Pusat', 'Minuman', 4000,
   'Teh manis dingin, segar untuk makan siang.', true),
  ('kopi-susu-pusat', 'Kopi Susu Gula Aren', 'Kantin Pusat', 'Minuman', 10000,
   'Espresso, susu segar, dan gula aren.', true),
  ('roti-bakar-teknik', 'Roti Bakar Cokelat', 'Kantin Teknik', 'Snack', 8000,
   'Roti bakar tebal dengan cokelat lumer.', true),
  ('pisang-goreng-pusat', 'Pisang Goreng Keju', 'Kantin Pusat', 'Snack', 9000,
   'Pisang goreng renyah dengan topping keju dan susu.', true)
on conflict (id) do nothing;
