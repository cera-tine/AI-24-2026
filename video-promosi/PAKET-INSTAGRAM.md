# Paket Instagram — @lomba.link & @kantinkilat

**Dibuat: 2 Des 2026** · Status: **akun sudah dibuat**, 0 post, 0 follower.
Tinggal isi profil + mulai posting.

| Akun | Username | Kondisi (2 Des, dicek ulang) |
|---|---|---|
| LombaLink | `@lomba.link` | ✅ Nama, bio, link UTM, foto profil terpasang · 0 post |
| KantinKilat | `@kantinkilat` | ✅ Nama, bio, link UTM, foto profil terpasang · 0 post |

Yang belum bisa dicek dari luar (login): status **Creator** dan **2FA**.
Cek sendiri di aplikasi.

---

## 0. Catatan penting: 2 akun, 1 nomor + 1 email

Dua akun memakai nomor/email yang sama. Ini **boleh**, tapi ada risikonya:

- Jangan login–logout bergantian terlalu sering dalam sehari.
- Jangan follow/follow-back massal di akun baru (memicu verifikasi).
- Aktifkan **2FA** di kedua akun (Pengaturan → Keamanan). Kalau bisa pakai
  aplikasi authenticator, bukan SMS.
- Simpan **kode cadangan** 2FA di tempat aman. Kehilangan akses ke satu akun
  bisa ikut menyulitkan akun satunya karena nomornya sama.

---

## 1. Yang harus diisi sekarang (5 menit per akun)

### @lomba.link

| Field | Isi |
|---|---|
| Nama tampilan | `LombaLink — Cari Tim Lomba` |
| Kategori | `Education` |
| Foto profil | `video-promosi/aset-ig/profil-lombalink.png` |
| Link bio | `https://lombalink-ten.vercel.app/?utm_source=instagram&utm_medium=social&utm_campaign=lombalink&utm_content=linkbio` |

Bio:
```
Info lomba + partner tim yang skill-nya nyambung. 🤝
Dari riset 350 mahasiswa FILKOM UB.
Daftar akses awal gratis 👇
```

### @kantinkilat

| Field | Isi |
|---|---|
| Nama tampilan | `KantinKilat — Pesan Tanpa Antri` |
| Kategori | `Food & Beverage` |
| Foto profil | `video-promosi/aset-ig/profil-kantinkilat.png` |
| Link bio | `https://kantinkilat.vercel.app/?utm_source=instagram&utm_medium=social&utm_campaign=kantinkilat&utm_content=linkbio` |

Bio:
```
Scan QR → pesan dari HP → ambil saat siap. ⚡
Istirahat 15 menit, antri 12 menit? Hilangkan antre-nya.
Daftar akses awal 👇
```

> **Wajib:** Pengaturan → Akun → **Beralih ke akun profesional → Creator**
> di kedua akun. Tanpa ini kamu tidak dapat Insight, dan laporan ke Rizki
> cuma bisa pakai angka dari GA4.

---

## 2. Foto profil — sudah jadi

1080 × 1080 px, monogram di tengah, aman saat dipotong bulat oleh IG.

| Akun | File |
|---|---|
| @lomba.link | `video-promosi/aset-ig/profil-lombalink.png` |
| @kantinkilat | `video-promosi/aset-ig/profil-kantinkilat.png` |

Sumber `.html` ada di folder yang sama kalau mau ganti teks/warna lalu render
ulang lewat Edge headless.

---

## 3. Pembagian konten

Karena akunnya terpisah, **jangan posting dua produk di satu akun**. Tiap akun
fokus ke produknya sendiri.

### @lomba.link

| # | Format | Aset | Caption |
|---|---|---|---|
| 1 | Feed | `lombalink-feed-80persen.png` | Versi A |
| 2 | Reels 28 dtk | video dari `naskah-lombalink.md` | Versi B |
| 3 | Carousel | screenshot web + "3 cara pakai" | tulis sendiri |

### @kantinkilat

| # | Format | Aset | Caption |
|---|---|---|---|
| 1 | Feed | `kantinkilat-feed-12menit.png` | Versi A |
| 2 | Reels 25 dtk | video dari `naskah-kantinkilat.md` | Versi B |
| 3 | Feed | foto kantin + "untuk pemilik kantin" | nada B2B |

Caption lengkap ada di `caption-ig.md`.

---

## 4. Kenapa link bio pakai UTM

Tanpa UTM, semua kunjungan dari IG terlihat sama di GA4 dan kamu tidak bisa
membuktikan produk mana yang dapat traffic. Dengan UTM:

- `utm_source=instagram` → sumber traffic
- `utm_campaign=lombalink` / `kantinkilat` → produk
- `utm_content=linkbio` → dari bio, bukan dari Story

Untuk Story, pakai URL yang sama tapi `utm_medium=story`, supaya feed dan story
bisa dibandingkan.

**Sudah dicek:** request GA4 membawa `dl` berisi URL lengkap dengan UTM-nya.
Atribusi kampanye dihitung saat **sesi baru**, jadi untuk tes pakai jendela
incognito — kalau kamu buka dari tab yang sudah pernah membuka web itu, UTM
tidak dihitung ulang.

`web-link/` (halaman pemilih dua produk) **tidak dipakai** untuk setup ini,
karena tiap akun sudah punya link sendiri. Simpan saja untuk nanti.

---

## 5. Urutan kerja

1. Kedua akun → ganti nama tampilan (sekarang kosong)
2. Upload foto profil
3. Tempel bio + link bio
4. Beralih ke akun profesional (Creator)
5. Aktifkan 2FA + simpan kode cadangan
6. Post #1 di masing-masing akun
7. Story dengan stiker tautan (`utm_medium=story`)
8. Cek GA4 Realtime di jendela incognito

---

## 6. Checklist

- [x] `@lomba.link` — nama, foto, bio, link
- [x] `@kantinkilat` — nama, foto, bio, link
- [ ] Creator mode aktif di dua akun (cek di aplikasi)
- [ ] 2FA aktif di dua akun + kode cadangan disimpan
- [ ] Post #1 terbit di dua akun
- [ ] Link bio diklik → web terbuka → `form_success` bisa terjadi
- [ ] GA4 Realtime menampilkan `utm_source=instagram`
- [ ] Catat tanggal mulai promosi untuk laporan ke Rizki

---

## 7. Yang sudah siap dipakai

| Kebutuhan | File |
|---|---|
| Caption + hashtag + UTM | `video-promosi/caption-ig.md` |
| Gambar feed & story 1080×1920 | `video-promosi/aset-ig/*.png` |
| Foto profil 1080×1080 | `video-promosi/aset-ig/profil-*.png` |
| Naskah video 28 & 25 detik | `naskah-lombalink.md`, `naskah-kantinkilat.md` |
| Format laporan ke Rizki | `caption-ig.md` bagian 4 |
