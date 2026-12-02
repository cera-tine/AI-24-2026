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
4. Pengunjung pilih paket: **Gratis**, **Tertarik Akses Prioritas/Langganan**, atau **Dukung**.
5. Semua pilihan saat ini **belum memungut uang**. Browser POST ke Formspree dengan `paket` dan `status_pembayaran=belum_berlaku`.
6. GA4 mencatat `form_success` dengan `paket` dan `order_id=tidak_ada`.
7. Pemilik melihat pendaftar/minat di Formspree Submissions dan perilaku di GA4.

> **Midtrans ditunda 2 Des 2026.** Kode gateway disimpan untuk nanti, tetapi
> tidak dipanggil oleh HTML live. Jangan aktifkan sebelum akun/key siap dan
> sudah tes sandbox.

## 3. Cara pemilik mendapat keuntungan

| Model | Cara kerja | Sumber data |
|---|---|---|
| Akses Prioritas / Langganan | Daftar minat dulu; pembayaran dibuka nanti | Formspree `paket=minat_prioritas/minat_langganan` |
| Dukungan pengembangan | Daftar minat dukung; donasi menyusul | Formspree `paket=dukung` |
| Biaya aktivasi mitra (opsional) | Pemilik kantin/komunitas bayar aktivasi; kontrak manual | Formspree + catatan manual |
| Sponsor/iklan kampus (opsional) | Slot promosi di web; kontrak manual | kesepakatan terpisah |

**Penting:** saat ini belum ada uang yang masuk lewat web. Kalau Midtrans
diaktifkan nanti, uang masuk ke akun Midtrans pemilik; repo tidak menyimpan
uang/Server Key. Harga contoh (Rp 10.000 / Rp 5.000) belum final.

## 4. Yang harus disiapkan sebelum menerima uang (nanti)

- Akun Midtrans terverifikasi.
- `MIDTRANS_SERVER_KEY` di Vercel Environment Variables.
- `MIDTRANS_CLIENT_KEY` di `window.HekaPay` HTML (aktifkan lagi kode Midtrans).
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