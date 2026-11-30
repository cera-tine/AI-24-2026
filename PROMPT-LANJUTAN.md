# PROMPT LANJUTAN — copy semua isi ini ke chat OpenCode

Buka file ini, Ctrl+A, Ctrl+C, lalu paste ke chat OpenCode di folder project `AI-24-2026`.

---

```text
Halo. Aku Heka / GitHub cera-tine, anggota Kelompok 2 (AI angkatan 2026).
Repo ini punyaku sendiri. Baca dulu README.md, KONTEKS.md, STATUS-GA4.md,
dan PANDUAN-DEPLOY-ULANG.md sebelum menjawab. Jangan tanya ulang hal yang
sudah ada di sana.

Ringkasnya:
- Aku pegang 2 konsep: LombaLink (skor 4,30) dan KantinKilat (skor 3,75).
- Kedua web sudah jadi landing page 1 file HTML di folder web-lombalink/
  dan web-kantinkilat/ repo ini.
- GA4 SUDAH terpasang: LombaLink G-SPZGCQJBNF, KantinKilat G-CMEZGER79N
  (2 property terpisah di Account Bantu Gambar).
- Formspree SUDAH terpasang: /f/myewvvlq dan /f/mqpqjjwj. Endpoint sudah
  diuji HTTP 200 dan email notifikasi masuk.
- Midtrans Snap + `/api/checkout.js` sudah dipasang di kedua web (dosen
  mewajibkan gateway). Key belum diisi: isi `clientKey` di HTML dan
  `MIDTRANS_SERVER_KEY` di env Vercel. Lihat `PANDUAN-MIDTRANS.md`.
- Docx cara kerja + cara owner dapat uang: `CARA-KERJA-WEBSITE-DAN-KEUNTUNGAN.docx`.
- Naskah video, caption IG + UTM, dan 4 PNG 1080x1920 juga sudah selesai.
- Chatbot + catatan riset pribadi dari repo `cera-tine/AI-s` sudah disalin
  ke folder `AI-s/` di repo ini. Tidak perlu clone repo `AI-s` lagi.
- Web live (lombalink-ten.vercel.app & kantinkilat.vercel.app) MASIH versi
  lama/placeholder karena deploy dulunya lewat CLI, bukan Git integration.

Yang belum selesai, kerjakan sesuai urutan:
1. Isi Midtrans: `MIDTRANS_SERVER_KEY` di env Vercel kedua project; `clientKey`
   di `web-lombalink/index.html` baris 642 dan `web-kantinkilat/index.html`
   baris 662; samakan `isProduction` dan harga (lihat `PANDUAN-MIDTRANS.md`).
2. Deploy ulang dari browser Microsoft Edge (tanpa terminal). Import repo
   cera-tine/AI-24-2026, branch main, Root Directory web-lombalink lalu
   web-kantinkilat, Framework Preset Other, Build Command & Output kosong.
3. Cek Ctrl+U: harus ada G-SPZGCQJBNF+myewvvlq / G-CMEZGER79N+mqpqjjwj.
4. Tes form gratis: pesan hijau + email Formspree. Tes paket berbayar di
   sandbox Midtrans: Snap muncul, bayar sukses, `order_id` masuk ke Formspree,
   GA4 dapat `checkout_start`/`pembayaran_success`/`form_success`.
5. Cek tampilan HP. Setelah lolos, baru share link.
6. Render MP4 dari naskah di video-promosi/ (generator AI gagal - missing API key).
7. Lapor ke Rizki pakai angka `form_success` nyata. Format di
   `video-promosi/caption-ig.md`.

Aturan:
- Jawab Bahasa Indonesia, singkat, konkret.
- Kalau ada kode yang diganti, sebut path file + nomor barisnya.
- Jangan pasang ulang GA4/Formspree yang sudah benar.
- Payment gateway Midtrans **wajib** (aturan lama "jangan gateway" dicabut,
  dosen mewajibkan). Jangan pindah ke Next.js, jangan mengembalikan
  file/folder yang sengaja dihapus (mis. folder Anshar).
- Angka yang boleh dipakai: 80%, 350 mahasiswa, 48%, antri 12 menit,
  istirahat 15 menit. Jangan mengarang angka baru.
- Kalau butuh info tambahan, tanya satu per satu, jangan sekaligus.
```

---

## Versi singkat (kalau chat-nya terbatas)

```text
Baca README.md + KONTEKS.md + STATUS-GA4.md + PANDUAN-DEPLOY-ULANG.md dulu.
Aku = Heka, Kelompok 2 AI 2026. Repo ini punyaku. GA4 (G-SPZGCQJBNF /
G-CMEZGER79N) dan Formspree (/f/myewvvlq / /f/mqpqjjwj) SUDAH terpasang,
naskah + caption + 4 PNG juga selesai. Yang belum: deploy ulang Vercel
lewat Edge dari repo cera-tine/AI-24-2026 branch main, root web-lombalink
dan web-kantinkilat; tes Realtime; tes form; render MP4; lapor ke Rizki
pakai angka form_success. Jawab Bahasa Indonesia, sebut path + baris kalau
edit kode. Payment gateway Midtrans wajib (aturan lama dicabut), jangan pindah
ke Next.js, jangan restore file yang kuhapus, jangan karang angka baru.
```
