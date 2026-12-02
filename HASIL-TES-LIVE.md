# Hasil Tes Live — 2 Desember 2026

Web live:
- LombaLink: https://lombalink-ten.vercel.app
- KantinKilat: https://kantinkilat.vercel.app

Status: **live sudah memakai GA4 + Formspree + mode daftar minat**. Midtrans
tidak dipanggil (ditunda). Tidak ada placeholder `G-XXXXXXXXXX` atau
`GANTI-DENGAN-ENDPOINT` di atribut aktif.

---

## 1. Cek kode live

| Cek | LombaLink | KantinKilat |
|---|---|---|
| GA4 aktif | `G-SPZGCQJBNF` | `G-CMEZGER79N` |
| Formspree aktif | `/f/myewvvlq` | `/f/mqpqjjwj` |
| Field paket | `minat_prioritas` | `minat_langganan` |
| Midtrans/HekaPay | tidak ada | tidak ada |
| Form action live | `https://formspree.io/f/myewvvlq` | `https://formspree.io/f/mqpqjjwj` |

Posisi baris di repo (sudah disamakan dengan live):
- `web-lombalink/index.html`: action **572**, paket **600**, `form_success` **728**
- `web-kantinkilat/index.html`: action **598**, paket **624**, `form_success` **747**

---

## 2. Tes submit form (live)

Data uji yang dikirim:
- LombaLink: `Uji Coba LombaLink` / `heka.test.ll@example.com` / `FILKOM UB` / programmer / paket `gratis`
- KantinKilat: `Uji Coba KantinKilat` / `heka.test.kk@example.com` / `FILKOM UB` / mahasiswa / paket `gratis`

Hasil:
| Web | POST Formspree | Pesan sukses | Submission Formspree |
|---|---|---|---|
| LombaLink | **200** | ✅ "Berhasil! Data kamu sudah masuk..." | ✅ 2 Des 2026 13:23 |
| KantinKilat | **200** | ✅ "Berhasil! Data kamu sudah masuk..." | ✅ 2 Des 2026 13:23 |

Field `status_pembayaran` = `belum_berlaku`, `order_id` = `tidak_ada`
(karena mode daftar minat, bukan pembayaran).

### Hitungan submission (dicek langsung di Formspree, 2 Des 2026)
Masing-masing form punya **2 submission**, halaman 1 dari 1:

| Form | Submission 1 | Submission 2 |
|---|---|---|
| LombaLink `myewvvlq` | `Tes koneksi LombaLink` — 27 Nov 07:38 | `Uji Coba LombaLink` — 2 Des 13:23 |
| KantinKilat `mqpqjjwj` | `Tes koneksi KantinKilat` — 27 Nov 07:38 | `Uji Coba KantinKilat` — 2 Des 13:23 |

**Keduanya data uji. Pendaftar nyata saat ini = 0.** Jangan laporkan angka 2
sebagai pendaftar ke Rizki. Hapus/arsipkan data uji dulu kalau mau hitungan bersih.

---

## 3. Email Formspree

- Akun Formspree: **Zefanya Heka Herista**
- Email akun/notifikasi: **altzefaka@gmail.com**
- Submission sudah masuk ke Formspree (bukti di atas).
- **Inbox Gmail belum bisa dibuka dari browser ini** karena sesi Gmail belum login.
  Cek manual di `altzefaka@gmail.com` (termasuk folder Spam/Promotions).

---

## 4. GA4

Yang terverifikasi dari browser:
- `gtag('config', ...)` benar untuk kedua property
  (`G-SPZGCQJBNF` / `G-CMEZGER79N`).
- Event terkirim ke `gtag`/`dataLayer` (dibaca dari `window.dataLayer`,
  entry `['event', nama, params]`):

| Event | LombaLink | KantinKilat |
|---|---|---|
| `page_view` | ✅ | ✅ |
| `scroll` / `scroll_25..100` | ✅ | ✅ |
| `lihat_seksi` (section `daftar`) | ✅ | ✅ |
| `form_start` | ✅ | ✅ |
| `form_submit_attempt` (`paket=gratis`) | ✅ | ✅ |
| `form_success` | ✅ `paket=gratis`, `order_id=tidak_ada`, `peran=Programmer / Developer` | ✅ `paket=gratis`, `order_id=tidak_ada`, `peran=Mahasiswa (mau pesan)` |

- Request ke `google-analytics.com/g/collect` terkirim dan dijawab **HTTP 204**
  (diterima GA4): `page_view`, `scroll`, `form_start`, lalu satu request
  terakhir tepat setelah POST Formspree 200 (yaitu `form_success`).

Yang **belum** terverifikasi:
- Dashboard **GA4 Realtime** belum dibuka karena browser belum login ke
  Google Analytics (tab menampilkan halaman Sign in). Login dulu, lalu buka
  Realtime dan cek 1 user + event `form_success`.

Catatan: `file://` tidak mengirim GA4; tes harus lewat `https://`.

---

## 5. Tampilan HP

Yang dicek:
- `meta viewport` = `width=device-width, initial-scale=1.0`
- Media query ada di `820px`, `620px`/`900px`, `520px`
- Tidak ada overflow horizontal pada lebar browser 843px

Yang belum:
- Tes fisik di HP (layout, tombol, form keyboard). Buka link di HP dan cek
  section paket + form.

---

## 6. Kesimpulan

- Deploy live: ✅
- GA4: ✅ kode + event; ⚠️ Realtime dashboard belum dicek (butuh login)
- Formspree: ✅ submit 200 + submission masuk; ⚠️ inbox email belum dicek
- HP: ⚠️ struktur responsif ada; tes fisik belum
- Midtrans: ⏸ ditunda; tidak dipanggil live
- Pendaftar nyata: **0** (2 submission per form adalah data uji)
