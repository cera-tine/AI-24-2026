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
- Midtrans **DITUNDA** (2 Des 2026). Paket berbayar sekarang mode "daftar
  minat" tanpa pembayaran; kode Snap sudah dilepas dari HTML. Jangan isi key
  atau aktifkan gateway kecuali aku minta lagi. Lihat `PANDUAN-MIDTRANS.md`.
- Docx cara kerja + cara owner dapat uang: `CARA-KERJA-WEBSITE-DAN-KEUNTUNGAN.docx`.
- Naskah video, caption IG + UTM, dan 4 PNG 1080x1920 juga sudah selesai.
- Chatbot + catatan riset pribadi dari repo `cera-tine/AI-s` sudah disalin
  ke folder `AI-s/` di repo ini. Tidak perlu clone repo `AI-s` lagi.
- Web live (lombalink-ten.vercel.app & kantinkilat.vercel.app) SUDAH versi
  terbaru: GA4 + Formspree asli aktif (deploy CLI 2 Des 2026).

Yang belum selesai, kerjakan sesuai urutan:
1. Tes form gratis: pesan hijau + email Formspree masuk. Pilih paket "tertarik"
   juga harus mengirim data tanpa halaman pembayaran.
2. Cek GA4 Realtime: `form_start`, `form_submit_attempt`, `form_success`.
3. Cek tampilan HP. Setelah lolos, share link ke teman/Rizki.
4. Render MP4 dari naskah di video-promosi/ (generator AI gagal - missing API key).
5. Lapor ke Rizki pakai angka `form_success` nyata. Format di
   `video-promosi/caption-ig.md`.

Aturan:
- Jawab Bahasa Indonesia, singkat, konkret.
- Kalau ada kode yang diganti, sebut path file + nomor barisnya.
- Jangan pasang ulang GA4/Formspree yang sudah benar.
- Payment gateway Midtrans **DITUNDA** — jangan aktifkan dulu. Jangan pindah
  ke Next.js, jangan mengembalikan file/folder yang sengaja dihapus
  (mis. folder Anshar).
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
