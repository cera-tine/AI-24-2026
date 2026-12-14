# Tahap 1 — Akun & Database (Supabase)

Panduan ini mengubah web dari "landing page + form ke Formspree" menjadi
"landing page + database + akun pengguna".

**Yang berubah:**

| Sebelum | Sesudah |
|---|---|
| Data form hanya masuk email Formspree | Data tersimpan di tabel `pendaftar` (bisa diunduh CSV) |
| Tidak ada akun | Pengguna bisa buat akun & masuk |
| Tidak ada profil | Tabel `profil` (nama, peran, kampus, WA) |

Formspree **tetap menyala** sebagai cadangan. Selama kredensial Supabase
belum diisi, web berjalan persis seperti sekarang.

---

## Langkah 1 — Buat project Supabase (gratis, ±2 menit)

1. Buka https://supabase.com → **Start your project** → masuk dengan GitHub.
2. **New project**
   - Name: `kelompok-2-ai`
   - Database Password: buat yang kuat, **simpan**
   - Region: **Southeast Asia (Singapore)**
   - Plan: **Free**
3. Tunggu ±1 menit sampai project siap.

## Langkah 2 — Jalankan skema

1. Di dashboard project → menu **SQL Editor** → **New query**.
2. Buka file `supabase/schema-tahap-1.sql` dari repo ini, **salin seluruh isinya**.
3. Tempel ke SQL Editor → **Run** (atau Ctrl+Enter).
4. Harus muncul `Success. No rows returned`.

Skema ini membuat:
- `public.profil` — profil user (dibuat otomatis saat sign up)
- `public.pendaftar` — semua isian form, dengan RLS
- `statistik_pendaftar()` — hitung total pendaftar

## Langkah 3 — Ambil kredensial

Di dashboard project → **Project Settings** (ikon gerigi) → **API**:

| Yang dicari | Dipakai untuk |
|---|---|
| **Project URL** (`https://xxxx.supabase.co`) | `SUPABASE_URL` |
| **anon / public** key | `SUPABASE_ANON_KEY` |

> ⚠️ **Jangan pernah** menyalin `service_role` key ke file web. Key itu
> melewati RLS dan bisa membocorkan seluruh database. Anon key aman
> dipublikasikan karena dilindungi Row Level Security.

## Langkah 4 — Isi ke kedua web

Di **`web-kantinkilat/index.html`** dan **`web-lombalink/index.html`**,
cari bagian paling bawah:

```html
<script>
window.SUPABASE_URL = '';        // contoh: https://abcdefgh.supabase.co
window.SUPABASE_ANON_KEY = '';   // contoh: eyJhbGciOi... (anon public)
```

Isi keduanya:

```html
<script>
window.SUPABASE_URL = 'https://abcdefgh.supabase.co';
window.SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9....';
```

Simpan, lalu deploy ulang:

```powershell
cd web-kantinkilat
npx vercel deploy --prod --yes

cd ..\web-lombalink
npx vercel deploy --prod --yes
```

## Langkah 5 — Atur konfirmasi email (penting)

Secara bawaan Supabase meminta konfirmasi email sebelum akun aktif.
Untuk demo tugas biasanya lebih enak dimatikan:

**Authentication → Providers → Email** → matikan **Confirm email** → Save.

Kalau dibiarkan nyala, pengguna harus klik link di email dulu sebelum bisa
masuk. Kode di web sudah menangani kedua kondisi (menampilkan pesan
"Cek email kamu untuk konfirmasi").

## Langkah 6 — Uji

1. Buka web → scroll ke **Daftar** → isi form → kirim.
2. Di Supabase → **Table Editor** → `pendaftar` → baris baru harus muncul.
3. Buka seksi **Akun** → **Buat akun** → isi → submit.
4. Kalau konfirmasi email mati, langsung masuk dan muncul panel akun
   dengan status pendaftaran.
5. Di **Table Editor** → `profil` → baris profil baru harus ada.
6. Klik **Keluar** → kembali ke form masuk.

## Melihat data pendaftar

- **Table Editor** → `pendaftar`, atau
- **SQL Editor**:

```sql
select created_at, nama, email, kampus, peran, paket, status
from public.pendaftar
order by created_at desc;
```

Ekspor CSV: Table Editor → ikon **⋮** kanan atas → **Export as CSV**.

## Batas paket gratis Supabase

| Item | Batas Free |
|---|---|
| Database | 500 MB |
| Pengguna aktif bulanan | 50.000 |
| Project tidak dipakai | dijeda setelah 7 hari idle (data aman, tinggal restore) |

Untuk tugas kelompok, ini jauh lebih dari cukup.

## Kalau ada masalah

| Gejala | Penyebab & solusi |
|---|---|
| Form tetap "Gagal mengirim" | Kredensial belum diisi / salah → cek `SUPABASE_URL` tanpa garis miring di akhir |
| Seksi Akun bilang "Akun belum dibuka" | `SUPABASE_URL`/`ANON_KEY` masih kosong → isi & deploy ulang |
| `new row violates row-level security` | Skema belum dijalankan → ulangi Langkah 2 |
| Email sudah terdaftar | Unique index `email + paket` → pilih paket lain atau email lain |
| Akun dibuat tapi tidak bisa masuk | **Confirm email** masih nyala → Langkah 5 |

## Yang BELUM ada (Tahap 2)

- Fitur pencocokan partner (LombaLink)
- Menu, keranjang, dan pesanan (KantinKilat)
- Dashboard admin untuk mengubah status pendaftar
- Kirim email otomatis ke pendaftar

Label "daftar tunggu / akses awal" di web **sengaja belum dihapus** karena
produknya belum bisa dipakai. Hapus label itu setelah Tahap 2 selesai.
