# Panduan Midtrans — LombaLink & KantinKilat

> **STATUS: DITUNDA (2 Des 2026).** Kedua web sekarang memakai mode
> **"daftar minat"**: paket berbayar ditandai *segera hadir*, form tetap
> mengirim data ke Formspree, dan **tidak ada pembayaran** yang diproses.
> Kode Snap sudah dilepas dari HTML. Panduan di bawah disimpan untuk saat
> gateway diaktifkan lagi.

Aturan lama "tanpa payment gateway" **dicabut 30 Nov 2026** karena dosen
mewajibkan gateway. Implementasi (nanti): **Midtrans Snap** + Vercel serverless
function `api/checkout.js` di tiap folder web. Tetap HTML satu file, **bukan Next.js**.

## 1) Yang harus diisi pemilik

| Item | Dimana | Catatan |
|---|---|---|
| `MIDTRANS_SERVER_KEY` | Vercel > Project > Settings > Environment Variables | **Rahasia**. Jangan taruh di HTML/repo. |
| `MIDTRANS_IS_PRODUCTION` | Vercel env (opsional) | `true` untuk uang asli, kosong/`false` untuk sandbox. |
| `clientKey` | `web-lombalink/index.html` baris **642**; `web-kantinkilat/index.html` baris **662** | Publik, boleh di HTML. |
| `isProduction` | baris **643** / **664** | Harus sama dengan mode server key. |
| `harga` | `window.HekaPay.harga` baris **644** / **665** **dan** `api/checkout.js` baris **22–24** | Harus sama. Contoh sekarang Rp 10.000 / Rp 5.000. |

## 2) Cara dapat key Midtrans (belum punya akun)

1. Daftar di https://dashboard.midtrans.com/register
2. Lengkapi data bisnis/sandbox sesuai kebutuhan.
3. Masuk Dashboard > **Settings > Access Keys**.
4. Ambil **Client Key** (publik) dan **Server Key** (rahasia).
5. Untuk tes, pakai mode **Sandbox** dulu. Jangan pakai key produksi saat tes.

## 3) Setting Vercel

Untuk **masing-masing** project Vercel (`web-lombalink` dan `web-kantinkilat`):

1. Settings > Environment Variables.
2. Tambah `MIDTRANS_SERVER_KEY` = Server Key Midtrans.
3. Tambah `MIDTRANS_IS_PRODUCTION` = `false` (sandbox) atau `true` (produksi).
4. Redeploy project agar env terbaca.

## 4) Alur pembayaran

1. Pengunjung isi form dan pilih paket berbayar.
2. Browser kirim POST ke `/api/checkout` (serverless, bukan browser langsung ke Midtrans dengan server key).
3. `api/checkout.js` minta Snap token ke Midtrans pakai `MIDTRANS_SERVER_KEY`.
4. Browser membuka Snap popup.
5. Jika sukses, web kirim data pendaftaran ke Formspree dengan `order_id`, `paket`, `status_pembayaran=berhasil`.
6. GA4 mencatat `checkout_start`, `pembayaran_success`, `form_success`.

Paket gratis: langsung kirim ke Formspree, `status_pembayaran=tidak_berlaku`, tanpa Snap.

## 5) Cara owner dapat uang

- Uang masuk ke akun Midtrans merchant milik owner (bukan ke repo/GitHub).
- Owner tarik dana dari dashboard Midtrans ke rekening bank yang didaftarkan.
- Harga/langganan diubah oleh owner di `window.HekaPay.harga` + `api/checkout.js`, lalu redeploy.
- Untuk pembagian fee antar pihak, lakukan kesepakatan manual/rekonsiliasi; jangan dikarang di kode.

## 6) Tes sebelum share

1. Pastikan env Vercel terisi dan sudah redeploy.
2. Buka web live, pilih paket berbayar, pakai metode pembayaran sandbox Midtrans.
3. Cek: popup Snap muncul, pembayaran sukses, pesan sukses muncul.
4. Cek Formspree: submission masuk dengan `order_id` dan `paket`.
5. Cek GA4 Realtime: `checkout_start`, `pembayaran_success`, `form_success`.
6. Cek HP.

## 7) Keamanan

- Jangan commit Server Key.
- Jangan taruh Server Key di `index.html`.
- `clientKey` boleh publik; `MIDTRANS_SERVER_KEY` tidak boleh.
- Jika key bocor, rotate di dashboard Midtrans dan update env Vercel.