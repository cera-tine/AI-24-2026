# AI-24 (2026) — Project Kelompok 2 (Heka)

Repo ini adalah **sumber resmi yang paling lengkap** untuk bagian Heka.
Kalau lanjut di laptop lain, cukup clone repo ini — tidak perlu akses repo Rizki.

```powershell
git clone https://github.com/cera-tine/AI-24-2026.git
cd AI-24-2026
```

Buka folder itu di OpenCode, lalu paste isi `PROMPT-LANJUTAN.md`.

---

## Status singkat (2 Des 2026)

| Hal | Status |
|---|---|
| Web LombaLink | ✅ Live — https://lombalink-ten.vercel.app |
| Web KantinKilat | ✅ Live — https://kantinkilat.vercel.app |
| GA4 (2 property terpisah) | ✅ `G-SPZGCQJBNF` / `G-CMEZGER79N` |
| Formspree (2 form terpisah) | ✅ `/f/myewvvlq` / `/f/mqpqjjwj` |
| Submit form live | ✅ HTTP 200 + pesan sukses + submission masuk |
| Monetisasi | ✅ Mode **daftar minat** (belum bayar) |
| Midtrans Snap + `/api/checkout` | ⏸️ **Ditunda** — mode "daftar minat", tanpa pembayaran |
| Deploy Vercel ulang | ✅ Sudah — GA4 & Formspree asli aktif di live |
| Event `form_success` terkirim | ✅ Terverifikasi di `dataLayer` + request GA4 (204) |
| GA4 Realtime dashboard | ⚠️ Belum dicek ulang di sesi ini — browser belum login Google |
| Email inbox Formspree | ⚠️ Belum dicek — Gmail belum login |
| Tes tampilan HP | ⚠️ Struktur responsif ada; tes fisik belum |
| Docx cara kerja & keuntungan | ✅ `CARA-KERJA-WEBSITE-DAN-KEUNTUNGAN.docx` |
| Naskah video promosi | ✅ 2 naskah (28 detik & 25 detik) |
| Aset visual IG | ✅ 4 PNG 1080×1920 |
| Caption IG + UTM | ✅ `video-promosi/caption-ig.md` |
| Chatbot + catatan AI-s | ✅ Disalin ke `AI-s/` dari repo `cera-tine/AI-s` |
| Render MP4 | ❌ Belum — generator AI error _missing API key_ |
| Lapor ke Rizki | ⚠️ Pendaftar nyata masih 0; data uji jangan dihitung |

Detail tes: `HASIL-TES-LIVE.md`. Detail GA4: `STATUS-GA4.md`.
Deploy: `PANDUAN-DEPLOY-ULANG.md`. Link live: `LINK-WEB.md`.

---

## Isi folder

```
AI-24-2026/
├── README.md                       ← kamu baca ini
├── MULAI-DI-LAPTOP-BARU.md         ← 3 langkah cepat
├── KONTEKS.md                      ← tugas, keputusan, konteks lengkap
├── PROMPT-LANJUTAN.md              ← prompt siap paste ke OpenCode
├── STATUS-GA4.md                   ← status GA4 + Formspree
├── HASIL-TES-LIVE.md               ← hasil tes form/GA4/HP 2 Des 2026
├── PANDUAN-DEPLOY-ULANG.md         ← deploy Vercel lewat Edge
├── PANDUAN-GA4-FORMSPREE-VERCEL.md ← panduan GA4/Formspree
├── PANDUAN-MIDTRANS.md             ← DITUNDA: panduan gateway untuk nanti
├── CARA-KERJA-WEBSITE-DAN-KEUNTUNGAN.docx ← docx untuk owner/dosen
├── CARA-KERJA-WEBSITE-DAN-KEUNTUNGAN.md   ← versi markdown
├── LANGKAH-BIKIN-GA4.md            ← cara bikin 2 property GA4
├── LINK-WEB.md                     ← URL live + cara update
├── web-lombalink/                  ← index.html + vercel.json + PANDUAN.md
├── web-kantinkilat/                ← index.html + vercel.json + PANDUAN.md
├── AI-s/                           ← chatbot + catatan riset pribadi (dari repo AI-s)
└── video-promosi/
    ├── naskah-lombalink.md
    ├── naskah-kantinkilat.md
    ├── caption-ig.md
    └── aset-ig/                    ← 4 PNG + source HTML
```

---

## 4 repository yang dipakai

| Repo | Pemilik | Dipakai untuk |
|---|---|---|
| [`cera-tine/AI-24-2026`](https://github.com/cera-tine/AI-24-2026) | Heka (owner) | **Repo utama Heka** — semua kode + dokumen + aset |
| [`cera-tine/AI-s`](https://github.com/cera-tine/AI-s) | Heka (owner) | Chatbot + catatan riset pribadi — **sudah disalin ke folder `AI-s/`** |
| [`cera-tine/Kelompok-2-AI`](https://github.com/cera-tine/Kelompok-2-AI) | Heka (fork) | Cadangan, branch `heka-fix-ga4-formspree` |
| [`RizkiBSD/Kelompok-2-AI`](https://github.com/RizkiBSD/Kelompok-2-AI) | Rizki | Repo utama kelompok (riset, TUGAS BERSAMA, `Heka/`) |

Catatan:
- Folder `Anshar/` sudah sengaja dihapus dari repo Rizki — **jangan dikembalikan**.
- Web HTML dan chatbot sudah tersedia lokal di repo ini, jadi tidak perlu clone
  repo Rizki atau `AI-s` hanya untuk lanjut di laptop lain.
- `https://lombalink.vercel.app` bukan web kita.

---

## Angka yang boleh dipakai

**80%** dari **350 mahasiswa** FILKOM UB, **48%** kesulitan cari magang relevan,
**antri 12 menit**, istirahat **15 menit**.

Jangan mengarang angka baru. Untuk sementara **Midtrans ditunda** — paket
berbayar tampil sebagai "daftar minat" dan form tetap mengirim data ke Formspree.
Saat gateway diaktifkan lagi: Server Key hanya di env Vercel, jangan di-commit.
Jangan pindah ke Next.js.

---

## Pertanyaan yang sering muncul

**Q: GA4-nya sudah jalan?**
A: Kodenya aktif di live dan event sudah masuk `dataLayer`. Yang belum:
verifikasi **Realtime** di dashboard (butuh login Google). Cek `STATUS-GA4.md`.

**Q: Formspree sudah tersambung?**
A: Sudah. Submit form dari web live diuji 2 Des 2026: HTTP 200, pesan sukses,
submission masuk. Yang belum: cek inbox email `altzefaka@gmail.com`.

**Q: Bisa deploy dari repo aku sendiri?**
A: Bisa, dan ini yang dipakai. `cera-tine/AI-24-2026`, branch `main`,
Root Directory `web-lombalink` / `web-kantinkilat`.

**Q: Web live masih placeholder?**
A: Tidak. Per 2 Des 2026 live sudah memakai GA4 + Formspree asli dan lolos
tes submit. Lihat `HASIL-TES-LIVE.md`.
