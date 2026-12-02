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
- Kedua web sudah live:
  https://lombalink-ten.vercel.app
  https://kantinkilat.vercel.app
- GA4 SUDAH terpasang: LombaLink G-SPZGCQJBNF, KantinKilat G-CMEZGER79N
  (2 property terpisah di Account Bantu Gambar).
- Formspree SUDAH terpasang: /f/myewvvlq dan /f/mqpqjjwj. Submit form live
  sudah diuji 2 Des 2026: HTTP 200 + pesan sukses + submission masuk.
- Midtrans **DITUNDA** (2 Des 2026). Paket berbayar sekarang mode "daftar
  minat" tanpa pembayaran; kode Snap sudah dilepas dari HTML. Jangan isi key
  atau aktifkan gateway kecuali aku minta lagi. Lihat `PANDUAN-MIDTRANS.md`.
- Docx cara kerja + cara owner dapat uang: `CARA-KERJA-WEBSITE-DAN-KEUNTUNGAN.docx`.
- Naskah video, caption IG + UTM, dan 4 PNG 1080x1920 juga sudah selesai.
- Akun Instagram SUDAH dibuat: `@lomba.link` dan `@kantinkilat`. Nama, bio,
  foto profil, dan link bio ber-UTM sudah terpasang; **0 post**. Bahan post #1
  ada di `video-promosi/siap-post/` (caption .txt), gambarnya di
  `video-promosi/aset-ig/`. Status Creator & 2FA belum dicek (butuh login).
  Panduan: `video-promosi/PAKET-INSTAGRAM.md`.
- Chatbot + catatan riset pribadi dari repo `cera-tine/AI-s` sudah disalin
  ke folder `AI-s/` di repo ini. Tidak perlu clone repo `AI-s` lagi.
- Hasil tes lengkap: `HASIL-TES-LIVE.md`.

Yang belum selesai, kerjakan sesuai urutan:
1. Login Google Analytics di browser, buka Realtime, cek 1 user +
   event `form_success` untuk kedua property.
2. Login Gmail `altzefaka@gmail.com`, cek email notifikasi Formspree
   (termasuk Spam/Promotions).
3. Tes tampilan di HP: section paket, form, tombol, keyboard.
4. Hapus/arsipkan 2 submission uji per form di Formspree supaya hitungan
   pendaftar bersih. Pendaftar nyata saat ini 0.
5. Posting #1 di `@lomba.link` dan `@kantinkilat` (caption di
   `video-promosi/siap-post/`), lalu Story dengan stiker tautan ber-UTM.
6. Render MP4 dari naskah di video-promosi/ (generator AI gagal - missing API key).
7. Lapor ke Rizki pakai angka `form_success` nyata. Format di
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
Baca README.md + HASIL-TES-LIVE.md + STATUS-GA4.md dulu.
Aku = Heka, Kelompok 2 AI 2026. Repo ini punyaku. Web live:
lombalink-ten.vercel.app & kantinkilat.vercel.app. GA4 + Formspree sudah
terpasang; submit form live sudah lolos. Monetisasi mode daftar minat,
Midtrans ditunda. Yang belum: cek GA4 Realtime (butuh login), cek inbox
altzefaka@gmail.com, tes HP, bersihkan data uji Formspree, render MP4,
lapor ke Rizki pakai angka form_success nyata. Jawab Bahasa Indonesia,
sebut path + baris kalau edit kode. Jangan aktifkan Midtrans, jangan pindah
ke Next.js, jangan restore file yang kuhapus, jangan karang angka.
```
