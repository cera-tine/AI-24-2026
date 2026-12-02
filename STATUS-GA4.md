# Status GA4 + Formspree — SUDAH TERPASANG

**Update terakhir: 2 Des 2026** — Midtrans ditunda, mode "daftar minat".

| Web | GA4 Measurement ID | Formspree | Property GA4 |
|---|---|---|---|
| LombaLink | `G-SPZGCQJBNF` | `https://formspree.io/f/myewvvlq` | "LombaLink" |
| KantinKilat | `G-CMEZGER79N` | `https://formspree.io/f/mqpqjjwj` | "KantinKilat" |

Keduanya di Account **Bantu Gambar (41708633)**. Property lama **"Jasa Gam..."**
tidak disentuh dan tetap terpisah.

---

## Posisi kode sekarang

### `web-lombalink/index.html`
- baris **12**: loader `gtag/js?id=G-SPZGCQJBNF`
- baris **17**: `gtag('config', 'G-SPZGCQJBNF');`
- baris **572**: `action="https://formspree.io/f/myewvvlq"`
- baris **600**: field `paket` (mode daftar minat); **728**: `form_success`.
  Midtrans sudah dilepas; `web-lombalink/api/checkout.js` disimpan untuk nanti.

### `web-kantinkilat/index.html`
- baris **12**: loader `gtag/js?id=G-CMEZGER79N`
- baris **17**: `gtag('config', 'G-CMEZGER79N');`
- baris **598**: `action="https://formspree.io/f/mqpqjjwj"`
- baris **624**: field `paket` (mode daftar minat); **747**: `form_success`.
  Midtrans sudah dilepas; `web-kantinkilat/api/checkout.js` disimpan untuk nanti.

> Info lama "baris 13 & 18" dan "Formspree masih placeholder" **sudah tidak
> berlaku**. String `GANTI-DENGAN-ENDPOINT` sengaja dipertahankan di komentar
> dan safety-check agar pengecekan tetap ada — bukan placeholder aktif.

---

## Hasil validasi

| Cek | LombaLink | KantinKilat |
|---|---|---|
| Loader `gtag.js` benar | ✅ | ✅ |
| `gtag('config', ...)` benar | ✅ | ✅ |
| ID tidak tertukar antar-web | ✅ | ✅ |
| `G-XXXXXXXXXX` di kode aktif | 0 | 0 |
| Endpoint Formspree aktif | `/f/myewvvlq` | `/f/mqpqjjwj` |
| Endpoint diuji HTTP 200 `{"next":"/thanks","ok":true}` | ✅ | ✅ |
| Submit form live HTTP 200 + pesan sukses | ✅ 2 Des | ✅ 2 Des |
| Submission masuk Formspree | ✅ 2 Des | ✅ 2 Des |
| Event `form_success` masuk `dataLayer` | ✅ | ✅ |
| GA4 Realtime dashboard | ⚠️ butuh login | ⚠️ butuh login |
| Inbox email `altzefaka@gmail.com` | ⚠️ butuh login | ⚠️ butuh login |

---

## Yang MASIH BELUM

- [x] **Deploy ulang Vercel** — live sudah versi terbaru (2 Des 2026)
- [x] **Submit form di web live** — HTTP 200 + pesan hijau + submission masuk
- [ ] Konfirmasi GA4 Realtime: login Google, cek 1 user + `form_success`
  (event sudah terkirim ke `gtag` + collect 204)
- [ ] Inbox `altzefaka@gmail.com`: cek email notifikasi Formspree
- [ ] Tes fisik di HP (layout, tombol, keyboard form)
- [ ] Hapus/arsipkan 2 submission uji per form sebelum hitung pendaftar nyata
- [ ] Render video MP4 dari naskah (generator AI gagal —_missing API key_)
- [ ] Lapor ke Rizki pakai angka `form_success` GA4 / Formspree submissions
- [ ] **Midtrans: DITUNDA** — jangan isi key dulu. Paket berbayar = daftar minat.

Panduan deploy: `PANDUAN-DEPLOY-ULANG.md`.
Hasil tes: `HASIL-TES-LIVE.md`.
Urutan lengkap: `PANDUAN-GA4-FORMSPREE-VERCEL.md`.
Cara lapor: `video-promosi/caption-ig.md`.

---

## Catatan pengukuran

- `file://` **tidak** mengirim data ke GA4 — harus lewat `https://`.
- Matikan ad blocker / pakai incognito saat tes Realtime.
- Formspree gratis hanya **50 submit/bulan** — pantau menu Submissions.
- Angka yang boleh dipakai: **80%**, **350 mahasiswa**, **48%**, **antri 12 menit**,
  **istirahat 15 menit**. Jangan mengarang angka baru.
