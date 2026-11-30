# Cara Kerja Website & Cara Pemilik Mendapat Keuntungan

Dokumen ini merangkum LombaLink dan KantinKilat (Heka, Kelompok 2 AI 2026).
Angka yang boleh dipakai: **80%** dari **350 mahasiswa** FILKOM UB, **48%**
kesulitan cari magang relevan, **antri 12 menit**, istirahat **15 menit**.
Jangan mengarang angka pendaftar/pendapatan.

## 1. Cara kerja website

### LombaLink
- Masalah: mahasiswa kesulitan cari tim lomba; riset menunjukkan 80% dari 350 mahasiswa FILKOM UB pernah mengalami kendala.
- Solusi: landing page + form pendaftaran akses awal. Pengunjung isi nama, email, kampus/jurusan, peran, paket.
- Data masuk ke Formspree pemilik (`/f/myewvvlq`). GA4 property `G-SPZGCQJBNF` mencatat interaksi.

### KantinKilat
- Masalah: antre kantin memakan waktu; data yang dipakai: antri 12 menit, istirahat 15 menit.
- Solusi: landing page + form pendaftaran akses awal. Data masuk ke Formspree (`/f/mqpqjjwj`). GA4 property `G-CMEZGER79N`.

## 2. Alur teknis

1. Pengunjung buka web Vercel (`https://`).
2. GA4 memuat gtag dan mencatat page view/event.
3. Pengunjung klik CTA/form: event `nav_daftar`, `hero_*`, `cta_daftar`, `lihat_seksi`, `form_submit_attempt`.
4. Jika paket **gratis**: browser POST ke Formspree, lalu GA4 `form_success` dengan `paket=gratis`.
5. Jika paket **berbayar**: browser POST ke `/api/checkout` (Vercel serverless). Server meminta Snap token Midtrans dengan `MIDTRANS_SERVER_KEY`.
6. Midtrans Snap dibuka. Setelah pembayaran sukses: browser POST ke Formspree dengan `order_id`, `paket`, `status_pembayaran=berhasil`; GA4 catat `pembayaran_success` dan `form_success`.
7. Pemilik melihat pendaftar di Formspree Submissions dan perilaku di GA4.

## 3. Cara pemilik mendapat keuntungan

| Model | Cara kerja | Sumber data |
|---|---|---|
| Akses Prioritas / Langganan | Pengguna bayar paket berbayar via Midtrans | Formspree `paket`, `order_id`; GA4 `pembayaran_success` |
| Dukungan pengembangan | Donasi/sukarela via Midtrans | sama |
| Biaya aktivasi mitra (opsional) | Pemilik kantin/komunitas bayar aktivasi; dicatat manual/gateway | Formspree + rekonsiliasi Midtrans |
| Sponsor/iklan kampus (opsional) | Slot promosi di web; kontrak manual | kesepakatan terpisah |

**Penting:** uang masuk ke akun Midtrans milik pemilik. Repo ini tidak menyimpan uang, tidak menyimpan Server Key. Harga contoh di kode (Rp 10.000 / Rp 5.000) harus dikonfirmasi/diubah pemilik.

## 4. Yang harus disiapkan sebelum menerima uang

- Akun Midtrans terverifikasi.
- `MIDTRANS_SERVER_KEY` di Vercel Environment Variables.
- `MIDTRANS_CLIENT_KEY` di `window.HekaPay` HTML.
- `isProduction` konsisten (sandbox untuk tes, true untuk produksi).
- Harga sama di `window.HekaPay.harga` dan `api/checkout.js`.
- Tes sandbox: Snap muncul, sukses, Formspree menerima `order_id`, GA4 menerima event.

## 5. Format lapor ke Rizki

```
LombaLink — pendaftar: <jumlah form_success GA4 / Submissions Formspree>
KantinKilat — pendaftar: <jumlah form_success GA4 / Submissions Formspree>
Periode: <tanggal>
Sumber: GA4 Realtime/Events (form_success) + Formspree Submissions
Catatan: angka nyata, bukan contoh.
```