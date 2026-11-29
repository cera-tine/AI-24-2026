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
- Naskah video, caption IG + UTM, dan 4 PNG 1080x1920 juga sudah selesai.
- Chatbot + catatan riset pribadi dari repo `cera-tine/AI-s` sudah disalin
  ke folder `AI-s/` di repo ini. Tidak perlu clone repo `AI-s` lagi.
- Web live (lombalink-ten.vercel.app & kantinkilat.vercel.app) MASIH versi
  lama/placeholder karena deploy dulunya lewat CLI, bukan Git integration.

Yang belum selesai, kerjakan sesuai urutan:
1. Bantu aku deploy ulang dari browser Microsoft Edge (tanpa terminal).
   Import repo cera-tine/AI-24-2026, branch main, Root Directory
   web-lombalink lalu web-kantinkilat, Framework Preset Other, Build Command
   dan Output Directory kosong.
2. Cek Ctrl+U di web hasil deploy: harus ada G-SPZGCQJBNF + myewvvlq di
   LombaLink, dan G-CMEZGER79N + mqpqjjwj di KantinKilat.
3. Cek GA4 Realtime: harus muncul 1 user dan event klik. Matikan ad blocker
   kalau perlu.
4. Tes submit form di web live: pesan hijau harus muncul dan email masuk.
5. Cek tampilan HP. Setelah semua lolos, baru boleh share link ke IG/WA.
6. Bantu render MP4 dari naskah di video-promosi/ (generator AI gagal -
   missing API key). Kalau tidak bisa, siapkan langkah render manual.
7. Bantu aku lapor ke Rizki dengan angka pendaftar dari event form_success
   GA4 / Formspree Submissions. Format ada di video-promosi/caption-ig.md.

Aturan:
- Jawab Bahasa Indonesia, singkat, konkret.
- Kalau ada kode yang diganti, sebut path file + nomor barisnya.
- Jangan pasang ulang GA4/Formspree yang sudah benar.
- Jangan install payment gateway, jangan pindah ke Next.js, jangan
  mengembalikan file/folder yang sengaja dihapus (mis. folder Anshar).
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
edit kode. Jangan install payment gateway, jangan pindah ke Next.js, jangan
restore file yang kuhapus, jangan karang angka baru.
```
