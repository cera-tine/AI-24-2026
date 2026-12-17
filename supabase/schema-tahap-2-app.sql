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
-- 4. DATA LOMBA NYATA (dicek 18 Desember 2026)
--    Deadline = batas pendaftaran / pengumpulan karya.
--    Link = kanal resmi / pendaftaran. Selalu cek ulang jadwal
--    di link resmi karena ketentuan panitia bisa berubah.
-- ------------------------------------------------------------

-- Hapus 8 data dummy dari versi SQL sebelumnya (kalau pernah dijalankan)
delete from public.lomba
where id in (
  'gemastik-2027',
  'inovasi-digital-2027',
  'business-plan-2027',
  'uiux-challenge-2027',
  'esai-energi-2027',
  'hackathon-smart-campus-2027',
  'olimpiade-sains-2027',
  'poster-2027'
);

insert into public.lomba (id, judul, penyelenggara, kategori, deadline, lokasi, deskripsi, link) values
  ('dioscorides-poster-2027', 'DIOSCORIDES Poster Competition 2027', 'HIMAFARMA Prodi Farmasi Klinis, Universitas Bali Internasional', 'Desain', '2026-12-22', 'Online (final di UNBI)',
   'Lomba poster infografik nasional untuk mahasiswa D3/S1 dengan subtema "Digital Health Innovation: Bridging Science and Technology for a Healthier Generation". Individu atau tim maks. 3 orang dari kampus yang sama; biaya gelombang 2 Rp100.000. Pendaftaran gelombang 2 sampai 22 Desember 2026; pengumpulan karya 16–19 Januari 2027; final di Universitas Bali Internasional.',
   'https://linktr.ee/dsc.himafarmaaaunbi'),
  ('opini-ukpm-wp-2026', 'Lomba Artikel Opini UKPM-WP 2026', 'UKPM Wawasan Proklamator, Universitas Bung Hatta', 'Esai', '2026-12-31', 'Online',
   'Lomba artikel opini untuk mahasiswa aktif dari perguruan tinggi mana pun, bertema "Indonesia Hari Ini: Antara Harapan dan Kenyataan" (subtopik hukum, pendidikan, politik, lingkungan). Individu; biaya Rp15.000; karya 800–1.200 kata. Pendaftaran dan pengiriman karya sampai 31 Desember 2026.',
   'https://bit.ly/LombaOpiniWP'),
  ('inpack-award-2027', 'INPACK AWARD 2026–2027 (Indonesia Packaging Award)', 'First Packaging Asia (FPA) & PPGI', 'Desain', '2027-01-01', 'Online',
   'Lomba desain kemasan untuk pelajar SMA/SMK sederajat dan mahasiswa D3/S1 semua jurusan dengan tema "Inovasi Kemasan Cerdas dan Berkelanjutan untuk Meningkatkan Daya Saing Produk Indonesia". Individu atau tim maks. 3 orang, gratis, total hadiah Rp32 juta. Pendaftaran dan pengumpulan karya sampai 1 Januari 2027; pengumuman pemenang Februari 2027.',
   'https://inpackaward.id/tentang-lomba'),
  ('tech-league-gdgoc-ipb-2027', 'Tech League 2026/27 — GDGoC IPB', 'GDGoC IPB University', 'Teknologi', '2027-01-04', 'Hybrid',
   'Kompetisi teknologi nasional dengan tiga kategori: Software Development, UI/UX Design, dan Business Plan. Terbuka untuk siswa aktif SMA/SMK sederajat dan mahasiswa aktif D3/D4/S1 dalam tim 2–4 orang. Biaya gelombang reguler Rp79.000/tim. Pendaftaran ditutup 4 Januari 2027; final daring 17 Januari dan awarding 30 Januari 2027.',
   'https://league.gdgocipb.com'),
  ('wise-competition-2027', 'WISE Competition 2027 — Lomba Esai Nasional', 'HMPE Universitas PGRI Wiranegara', 'Esai', '2027-01-16', 'Online',
   'Wiranegara National Essay on Economics Education untuk mahasiswa aktif, dikerjakan individu. Tema "Sinergi Inovasi Pendidikan Ekonomi dan Transformasi Ekonomi Inklusif Menuju Indonesia Emas" dengan empat pilihan subtema. Gelombang 3 (27 Desember 2026–16 Januari 2027, Rp35.000/karya) menjadi batas akhir pendaftaran dan pengumpulan esai; presentasi final 27 Januari 2027.',
   'https://linktr.ee/hmpeuniwara'),
  ('garudafood-ideaverse-2027', 'Garudafood IDEAVerse 2027', 'Garudafood Group & Universitas Logistik dan Bisnis Internasional (ULBI)', 'Bisnis', '2027-01-20', 'Hybrid (Bandung)',
   'Kompetisi inovasi logistik untuk mahasiswa aktif D3/D4/S1 bertema "A Universe of Ideas. Endless Possibilities." dengan tiga tantangan industri: Smart Truck Loading Optimization, Smart Packaging and Palletization, dan Smart Logistics Network Optimization. Tim 3 mahasiswa + 1 dosen pembimbing, total hadiah Rp29 juta. Pendaftaran sampai 20 Januari 2027; Grand Final 6 April 2027 di Auditorium ULBI Bandung.',
   'https://garudafoodideaverse-logisticcompetition.com'),
  ('infest-untan-2027', 'INFEST 2027 — HMSI Universitas Tanjungpura', 'HMSI FMIPA Universitas Tanjungpura', 'Bisnis', '2027-02-01', 'Online (final daring)',
   'INFEST Competition 2027 dari HMSI UNTAN membuka cabang Business Plan (INFEST in Pitch) untuk mahasiswa aktif D1–S1 dalam tim tepat 3 mahasiswa dari kampus yang sama. Pendaftaran & pengumpulan BMC gratis 10 Desember 2026–1 Februari 2027; 30 tim lolos ke seleksi proposal (daftar ulang Rp65.000/tim), pitching final daring 27 Februari 2027, pengumuman pemenang 1 Maret 2027.',
   'https://www.hmsiuntan.com/artikel/a36e7fab-ed5c-4989-93ef-64f5d4cec9f3'),
  ('proxo-coris-2027', 'PROXO CORIS 2027 — Kompetisi Internasional', 'Fakultas Ilmu Komputer, Universitas Klabat', 'Teknologi', '2027-02-10', 'Online (internasional)',
   'Kompetisi internasional bertema "Beyond Replacement: Empowering Humanity in the Age of AI" dengan enam kategori: Business Plan, Mobile App, Web Development, UI/UX Design, Short Movie, dan Essay. Pendaftaran tiga gelombang: 21–27 Januari, 28 Januari–3 Februari, dan 4–10 Februari 2027. Penyerahan proposal 14–17 Maret 2027; pengumuman pemenang 15 April 2027.',
   'https://proxocoris.com/id')
on conflict (id) do update set
  judul = excluded.judul,
  penyelenggara = excluded.penyelenggara,
  kategori = excluded.kategori,
  deadline = excluded.deadline,
  lokasi = excluded.lokasi,
  deskripsi = excluded.deskripsi,
  link = excluded.link;

-- ------------------------------------------------------------
-- 5. DATA CONTOH KANTINKILAT (menu masih dummy)
-- ------------------------------------------------------------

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
