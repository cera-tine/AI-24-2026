# Paket Instagram — 1 akun payung (LombaLink + KantinKilat)

**Dibuat: 2 Des 2026** · Keputusan: **1 nomor HP → 1 akun payung**

---

## Penting: akun harus kamu daftarkan sendiri

Aku tidak bisa membuat akun Instagram untukmu, karena pendaftaran IG wajib:

- **nomor HP** + kode OTP (milikmu),
- **email** yang bisa dibuka,
- **captcha** yang memang dirancang untuk dikerjakan manusia.

Membuat akun pakai nomor/identitas orang lain melanggar aturan Instagram dan
gampang kena banned. Jadi yang sudah aku siapkan: **semua isinya** — username,
nama tampilan, bio, link, foto profil, caption — tinggal kamu daftar ±10 menit.

---

## 1. Kenapa 1 akun payung

Dengan 1 nomor HP, satu-satunya cara aman adalah **1 akun** yang memayungi dua
produk. Konsekuensinya:

- Insight IG tercampur → **pengukuran tetap dipisah lewat UTM** di link.
- Audiens campur → dipisah lewat **penanda di caption** ("LombaLink" /
  "KantinKilat") dan warna konten (biru vs oranye).
- Kalau nanti dapat nomor kedua, akun ini bisa dipecah tanpa kehilangan histori.

---

## 2. Isi akun

| Field | Isi |
|---|---|
| Username pilihan | `heka.builds` · `heka.karya` · `proyek.heka` · `kelompok2.ai` |
| Nama tampilan (30 char) | `Heka — LombaLink & KantinKilat` |
| Kategori (akun profesional) | `Education` atau `Science & Tech` |
| Link bio | `https://heka-link.vercel.app` (halaman pemilih — lihat bagian 3) |

**Bio (maks 150 karakter):**

```
2 proyek mahasiswa FILKOM UB 🎓
LombaLink: cari tim lomba
KantinKilat: pesan kantin tanpa antri
Coba & daftar akses awal 👇
```

**Highlight:** `LombaLink` · `KantinKilat` · `Bukti riset`

> Username belum tentu tersedia. Cek di aplikasi IG (bukan web) sebelum daftar;
> kalau dipakai, coba varian berikutnya. Jangan tambah angka acak seperti
> `heka.builds123` — kelihatan spam.

---

## 3. Link di bio: halaman pemilih

Instagram cuma memberi **1 link**. Karena ada 2 produk, aku sudah buatkan
halaman pemilih kecil di:

```
web-link/index.html
```

Isinya 2 tombol: LombaLink (biru) dan KantinKilat (oranye). Semua tombol sudah
membawa UTM, jadi GA4 tetap bisa membedakan sumber **instagram** per produk.

### Cara deploy (Edge, ±2 menit)

1. Buka https://vercel.com → **Add New → Project**
2. Import `cera-tine/AI-24-2026`, branch `main`
3. **Root Directory**: `web-link`
4. **Project Name**: `heka-link`
5. Framework Preset **Other**, Build Command & Output Directory **kosong**
6. Deploy → dapat URL `https://heka-link.vercel.app`

### Kalau belum mau deploy halaman itu

Pakai salah satu, tapi pengukuran jadi kurang rapi:

- **Bio → LombaLink** (paket pertama dipromosikan), KantinKilat lewat
  **stiker tautan di Story** (Story tetap bisa diberi link langsung).
- Ganti link bio tiap minggu sesuai produk yang sedang diuji.

---

## 4. Foto profil — sudah jadi

Dua file **1080 × 1080 px**, teks di tengah supaya aman saat dipotong bulat:

| Akun | File | Warna |
|---|---|---|
| Payung (utama) | *(pakai salah satu, atau minta versi gabungan)* | — |
| LombaLink | `video-promosi/aset-ig/profil-lombalink.png` | biru `#2563eb` |
| KantinKilat | `video-promosi/aset-ig/profil-kantinkilat.png` | oranye `#ea580c` |

Karena akunnya **payung**, pilihan paling masuk akal:

1. **Pakai foto profil netral** (mis. huruf "H" hitam-putih) supaya tidak
   terlihat condong ke satu produk, **atau**
2. **Ganti foto profil tiap minggu** mengikuti produk yang dipromosikan
   (minggu 1 `profil-lombalink.png`, minggu 2 `profil-kantinkilat.png`).

Kalau mau, aku bisa buatkan satu versi gabungan (dua warna, monogram "H") —
bilang saja.

File `.html` sumbernya juga ada, jadi warna/teks bisa diedit lalu render ulang.

---

## 5. Rencana 6 post pertama

Selang-seling supaya dua produk dapat panggung, tapi tiap post jelas milik siapa.

| # | Produk | Format | Aset | Caption |
|---|---|---|---|---|
| 1 | LombaLink | Feed | `lombalink-feed-80persen.png` | Versi A (caption-ig.md) |
| 2 | KantinKilat | Feed | `kantinkilat-feed-12menit.png` | Versi A |
| 3 | LombaLink | Reels 28 dtk | video dari `naskah-lombalink.md` | Versi B |
| 4 | KantinKilat | Reels 25 dtk | video dari `naskah-kantinkilat.md` | Versi B |
| 5 | Campuran | Carousel | screenshot 2 web + teks "2 proyek, 1 akun" | tulis sendiri |
| 6 | KantinKilat | Feed | foto kantin + teks "untuk pemilik kantin" | nada B2B |

Aturan caption: **selalu sebut nama produk di 1 baris pertama**. Jangan
campur dua produk dalam satu caption — pembaca dan algoritma jadi bingung.

---

## 6. Langkah daftar (10 menit, di HP)

1. HP → aplikasi Instagram → **Buat akun baru**. Jangan lewat web (sering gagal).
2. Email: pakai alias khusus, mis. `altzefaka+ig@gmail.com`
   (masuk ke inbox yang sama, tapi bisa difilter).
3. Masukkan kode OTP dari SMS/email.
4. **Pengaturan → Akun → Beralih ke akun profesional → Creator.**
   Wajib, supaya dapat **Insight** (kunjungan + sumber traffic).
5. Upload foto profil, isi nama tampilan + bio + link.
6. Posting sesuai urutan di bagian 5, mulai dari yang paling kuat (LombaLink 80%).

---

## 7. Aturan supaya akun tidak dianggap spam

- Jangan follow/follow-back massal di hari pertama.
- Jangan komentar link di postingan orang lain.
- Maksimal 1 link di bio.
- 2–3 post per minggu, bukan 10 post sehari lalu mati.
- Jangan klaim angka di luar riset: **80%**, **350 mahasiswa**, **48%**,
  **antri 12 menit**, **istirahat 15 menit**.

---

## 8. Checklist setelah akun jadi

- [ ] Username & nama tampilan sesuai tabel
- [ ] Foto profil terpasang (dan dicatat tanggal gantinya, kalau ikut produk)
- [ ] Bio + link bio bisa diklik dan web terbuka
- [ ] Akun profesional aktif (menu Insight muncul)
- [ ] Halaman `heka-link` sudah live (kalau pakai)
- [ ] Post #1 terbit, caption + hashtag benar
- [ ] Story dengan stiker tautan ber-UTM
- [ ] Cek GA4 Realtime: muncul kunjungan `utm_source=instagram`
- [ ] Catat tanggal mulai promosi — ini yang dilaporkan ke Rizki

---

## 9. Yang sudah siap dipakai

| Kebutuhan | File |
|---|---|
| Caption + hashtag + UTM | `video-promosi/caption-ig.md` |
| Gambar feed & story 1080×1920 | `video-promosi/aset-ig/*.png` |
| Foto profil 1080×1080 | `video-promosi/aset-ig/profil-*.png` |
| Halaman link bio | `web-link/index.html` |
| Naskah video 28 & 25 detik | `naskah-lombalink.md`, `naskah-kantinkilat.md` |
| Format laporan ke Rizki | `caption-ig.md` bagian 4 |
