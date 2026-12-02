# Mulai di PC / laptop lain

**Status terakhir: 2 Des 2026** — Midtrans ditunda, kedua web live dengan
GA4 + Formspree asli dan mode **daftar minat** (tanpa pembayaran).

## 1. Kalau folder repo sudah ada di PC

```powershell
cd AI-24-2026
git pull origin main
```

Commit terbaru saat dokumen ini ditulis: **`6d3653b`** (kalau ada yang lebih
baru, pakai yang terbaru — cek dengan `git log --oneline -1`).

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
| `HASIL-TES-LIVE.md` | Hasil tes form/GA4/HP 2 Des 2026 |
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
| `cera-tine/AI-24-2026` | `6d3653b` (atau lebih baru) | Repo utama Heka |
| `RizkiBSD/Kelompok-2-AI` | `10f5c7c` | Folder `Heka/` sudah ikut diperbarui |

Di PC, kalau folder `Kelompok-2-AI` juga ada:

```powershell
cd Kelompok-2-AI
git pull origin main
```

---

## Yang belum selesai

1. Cek GA4 Realtime (login Google) — pastikan 1 user + `form_success`
2. Cek inbox `altzefaka@gmail.com` untuk email Formspree
3. Tes tampilan di HP
4. Hapus/arsipkan data uji Formspree (pendaftar nyata = 0)
5. Posting #1 di dua akun IG (bahan + caption sudah siap, lihat di bawah)
6. Creator mode + 2FA di dua akun IG (cek di aplikasi HP)
7. Render MP4 dari naskah di `video-promosi/`
8. Lapor jumlah pendaftar nyata ke Rizki

---

## Akun Instagram (sudah dibuat 2 Des 2026)

| Akun | Isi yang sudah terpasang |
|---|---|
| `@lomba.link` | Nama, bio, foto profil, link bio ber-UTM — **0 post** |
| `@kantinkilat` | Nama, bio, foto profil, link bio ber-UTM — **0 post** |

Belum bisa dicek dari luar: status Creator & 2FA. Cek di aplikasi HP.

**Bahan post siap upload:** `video-promosi/siap-post/`

| File | Isi |
|---|---|
| `caption-lombalink.txt` | Caption + hashtag post #1 LombaLink |
| `caption-kantinkilat.txt` | Caption + hashtag post #1 KantinKilat |
| `BACA-DULU.txt` | Urutan upload + aturan |

Gambarnya tidak diduplikasi (biar repo ringan) — ambil dari
`video-promosi/aset-ig/`:

| Post | Gambar |
|---|---|
| #1 @lomba.link | `lombalink-feed-80persen.png` |
| #1 @kantinkilat | `kantinkilat-feed-12menit.png` |
| Story LombaLink | `lombalink-story.png` |
| Story KantinKilat | `kantinkilat-story.png` |

Panduan lengkap: `video-promosi/PAKET-INSTAGRAM.md`

Catatan: tes submit form live **sudah lolos 2 Des 2026** (`HASIL-TES-LIVE.md`).

**Midtrans jangan diaktifkan dulu** kecuali diminta lagi. Paket berbayar
sekarang hanya "daftar minat".
