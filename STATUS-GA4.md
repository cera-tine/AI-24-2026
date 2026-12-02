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
- baris **600**: field `paket`; **728**: `form_success`. Midtrans sudah dilepas.

### `web-kantinkilat/index.html`
- baris **12**: loader `gtag/js?id=G-CMEZGER79N`
- baris **17**: `gtag('config', 'G-CMEZGER79N');`
- baris **598**: `action="https://formspree.io/f/mqpqjjwj"`
- baris **624**: field `paket`; **747**: `form_success`. Midtrans sudah dilepas.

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
| Email notifikasi Formspree masuk | ✅ | ✅ |
| Event `form_success` ada | ✅ | ✅ |

---

## Yang MASIH BELUM

- [x] **Deploy ulang Vercel** — live sudah versi terbaru
- [ ] Konfirmasi GA4 Realtime: 1 user + event klik (`hero_daftar`, `form_submit`, dll.)
- [ ] Submit form di web live → pesan hijau + email masuk
- [ ] Cek tampilan HP
- [ ] Render video MP4 dari naskah (generator AI gagal —_missing API key_)
- [ ] Lapor ke Rizki pakai angka `form_success` GA4 / Formspree submissions
- [ ] **Midtrans: DITUNDA** — jangan isi key dulu. Paket berbayar = daftar minat.

Panduan deploy: `PANDUAN-DEPLOY-ULANG.md`.
Panduan uang: `PANDUAN-MIDTRANS.md` + `CARA-KERJA-WEBSITE-DAN-KEUNTUNGAN.docx`.
Urutan lengkap: `PANDUAN-GA4-FORMSPREE-VERCEL.md`.
Cara lapor: `video-promosi/caption-ig.md`.

---

## Catatan pengukuran

- `file://` **tidak** mengirim data ke GA4 — harus lewat `https://`.
- Matikan ad blocker / pakai incognito saat tes Realtime.
- Formspree gratis hanya **50 submit/bulan** — pantau menu Submissions.
- Angka yang boleh dipakai: **80%**, **350 mahasiswa**, **48%**, **antri 12 menit**,
  **istirahat 15 menit**. Jangan mengarang angka baru.
