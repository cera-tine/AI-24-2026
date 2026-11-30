# Mulai dari laptop lain (3 langkah)

## 1. Clone repo milik sendiri

```powershell
git clone https://github.com/cera-tine/AI-24-2026.git
cd AI-24-2026
```

## 2. Buka di OpenCode

Buka folder `AI-24-2026` sebagai project, lalu paste isi
`PROMPT-LANJUTAN.md` ke chat.

## 3. Baca berurutan kalau perlu konteks

| File | Isi |
|---|---|
| `README.md` | Status terkini + daftar isi |
| `STATUS-GA4.md` | GA4 & Formspree sudah terpasang, posisi baris |
| `PANDUAN-MIDTRANS.md` | Isi key Midtrans & tes pembayaran |
| `CARA-KERJA-WEBSITE-DAN-KEUNTUNGAN.docx` | Docx cara kerja + cara owner dapat uang |
| `PANDUAN-DEPLOY-ULANG.md` | Deploy Vercel lewat Microsoft Edge |
| `LINK-WEB.md` | URL live + cara cek hasil deploy |
| `video-promosi/caption-ig.md` | Caption + UTM + format lapor ke Rizki |
| `AI-s/README.md` | Chatbot + catatan riset pribadi (salinan repo `cera-tine/AI-s`) |

---

## Kalau cuma mau deploy

Buka Microsoft Edge → https://vercel.com → **Add New → Project** →
import `cera-tine/AI-24-2026`, branch `main`:

| Project | Root Directory |
|---|---|
| LombaLink | `web-lombalink` |
| KantinKilat | `web-kantinkilat` |

Framework Preset **Other**, Build Command & Output Directory **kosong**.

---

## Yang belum selesai

1. Isi Midtrans key (Client Key di HTML, Server Key di env Vercel)
2. Deploy ulang (web live masih placeholder)
3. Tes GA4 Realtime + submit form + tes pembayaran sandbox
4. Render MP4 dari naskah
5. Lapor jumlah pendaftar ke Rizki

---

Tidak perlu clone / login ke repo Rizki untuk melanjutkan pekerjaan Heka.
Semua yang dibutuhkan ada di repo ini.
