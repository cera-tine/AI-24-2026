# Video promosi — hasil render

Dua video MP4 vertikal **1080 × 1920 (9:16)**, siap upload ke Reels/Story.

| File | Durasi | Ukuran | Isi |
|---|---|---|---|
| `siap-post/lombalink-promo.mp4` | 28 detik | 1,85 MB | Hook tim lomba → 80% & 48% → LombaLink → skill-matching → CTA |
| `siap-post/kantinkilat-promo.mp4` | 25 detik | 1,71 MB | 15 menit vs 12 menit antri → KantinKilat → 3 langkah → CTA |

Angka yang dipakai sesuai riset (jangan diganti): **80%**, **350 mahasiswa
FILKOM UB**, **48%**, **12 menit**, **15 menit**.

---

## Cara render ulang

Butuh: Node.js, Microsoft Edge, dan ffmpeg (`winget install Gyan.FFmpeg`).

```powershell
cd video-promosi
npm install ws

# render penuh
node render-video.js video-lombalink.html siap-post/lombalink-promo.mp4 28 30
node render-video.js video-kantinkilat.html siap-post/kantinkilat-promo.mp4 25 30
```

Opsi tambahan (variabel lingkungan):

| Variabel | Default | Fungsi |
|---|---|---|
| `RENDER_WORKERS` | `2` | jumlah tab Edge paralel |
| `RENDER_RESUME` | – | `1` = lanjutkan dari frame terakhir kalau terputus |
| `RENDER_W` / `RENDER_H` | `720` / `1280` | resolusi render (MP4 tetap di-upscale ke 1080×1920) |
| `RENDER_KEEP` | – | `1` = simpan folder frame |

Render ±2,2 fps, jadi 28 detik ≈ 6 menit. Kalau terputus:

```powershell
$env:RENDER_RESUME="1"
node render-video.js video-lombalink.html siap-post/lombalink-promo.mp4 28 30
```

Cek hasil cepat (ambil 1 frame):

```powershell
ffmpeg -y -ss 18 -i siap-post\lombalink-promo.mp4 -frames:v 1 cek.png
```

`tes-frame.js` untuk ambil beberapa PNG saja tanpa ffmpeg:

```powershell
node tes-frame.js video-lombalink.html 1.5 6 18 22 26.5
```

---

## Cara edit isi video

Semua teks ada di HTML — tidak perlu aplikasi desain.

1. Buka `video-lombalink.html` / `video-kantinkilat.html` di editor.
2. Ubah teks di dalam `<div class="scene">`.
3. Kalau mengubah timing, sesuaikan juga array `SUB` dan `SCENES` di
   bagian `<script>` bawah.
4. Render ulang dengan perintah di atas.

Warna brand: LombaLink `#2563eb` → `#1e40af`, KantinKilat `#ea580c` → `#c2410c`.

---

## Catatan

- Video **belum ada musik**. Tambahkan di aplikasi edit (CapCut/IG) atau
  minta render ulang dengan trek audio.
- Subtitle sudah dibakar di video (muncul di bagian bawah).
- Sudah termasuk progress bar atas, transisi fade, dan fade penutup.
- Setelah upload, cek **GA4 Realtime** dan pastikan link di bio memakai UTM
  (`video-promosi/caption-ig.md`).
