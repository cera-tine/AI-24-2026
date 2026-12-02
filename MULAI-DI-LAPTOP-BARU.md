# Mulai di PC / laptop lain

**Status terakhir: 2 Des 2026** — Midtrans ditunda, kedua web live dengan
GA4 + Formspree asli dan mode **daftar minat** (tanpa pembayaran).

## 1. Kalau folder repo sudah ada di PC

```powershell
cd AI-24-2026
git pull origin main
```

Commit terbaru yang harus muncul: **`4429d05`** (cek dengan `git log --oneline -1`).

Kalau folder belum ada:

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
| `PANDUAN-MIDTRANS.md` | **Ditunda** — simpan untuk nanti |
| `CARA-KERJA-WEBSITE-DAN-KEUNTUNGAN.docx` | Docx cara kerja + cara owner dapat uang |
| `PANDUAN-DEPLOY-ULANG.md` | Deploy Vercel lewat Microsoft Edge |
| `LINK-WEB.md` | URL live + cara cek hasil deploy |
| `video-promosi/caption-ig.md` | Caption + UTM + format lapor ke Rizki |
| `AI-s/README.md` | Chatbot + catatan riset pribadi (salinan repo `cera-tine/AI-s`) |

---

## Link live (sudah versi terbaru)

- LombaLink: https://lombalink-ten.vercel.app
- KantinKilat: https://kantinkilat.vercel.app

---

## Repo yang sudah disinkronkan

| Repo | Commit terakhir | Isi |
|---|---|---|
| `cera-tine/AI-24-2026` | `4429d05` | Repo utama Heka |
| `RizkiBSD/Kelompok-2-AI` | `10f5c7c` | Folder `Heka/` sudah ikut diperbarui |

Di PC, kalau folder `Kelompok-2-AI` juga ada:

```powershell
cd Kelompok-2-AI
git pull origin main
```

---

## Yang belum selesai

1. Tes form di web live → pesan hijau + email Formspree masuk.
2. Cek GA4 Realtime: `form_start`, `form_submit_attempt`, `form_success`.
3. Cek tampilan HP.
4. Share link + caption IG dengan UTM.
5. Render MP4 dari naskah di `video-promosi/`.
6. Lapor jumlah pendaftar ke Rizki.

**Midtrans jangan diaktifkan dulu** kecuali diminta lagi. Paket berbayar
sekarang hanya "daftar minat".
