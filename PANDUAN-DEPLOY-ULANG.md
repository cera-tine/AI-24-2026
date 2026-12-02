# Deploy ulang lewat Microsoft Edge (tanpa terminal)

## Kenapa?

Dua URL yang sudah live:
- https://lombalink-ten.vercel.app
- https://kantinkilat.vercel.app

Per 2 Des 2026 keduanya **sudah memakai kode terbaru** (GA4 asli + Formspree
asli + mode daftar minat), sudah diuji submit form dan lolos. Panduan ini
disimpan untuk kalau nanti perlu deploy ulang setelah ada perubahan.

**Link sudah siap dibagikan.**

---

## Pakai repo milik sendiri (direkomendasikan)

Repo: **`cera-tine/AI-24-2026`** → branch **`main`**

| Field | LombaLink | KantinKilat |
|---|---|---|
| Project Name | `lombalink` | `kantinkilat` |
| Production Branch | `main` | `main` |
| Root Directory | `web-lombalink` | `web-kantinkilat` |
| Framework Preset | Other | Other |
| Build Command | *(kosong)* | *(kosong)* |
| Output Directory | *(kosong)* | *(kosong)* |

Kenapa repo ini: kamu **owner**-nya, jadi Vercel GitHub App dijamin bisa
melihat dan meng-import. Tidak perlu izin dari Rizki.

---

## Langkah 1 — Login

1. Buka Microsoft Edge → https://vercel.com
2. **Log In** → **Continue with GitHub**
3. Pastikan akun GitHub yang login adalah **`cera-tine`**
4. Kalau diminta izin, klik **Authorize**

## Langkah 2 — LombaLink

1. Dashboard → **Add New...** → **Project**
2. Import **`cera-tine/AI-24-2026`**
3. Isi sesuai tabel di atas (kolom LombaLink)
4. **Deploy**

## Langkah 3 — KantinKilat

Ulangi, beda cuma Project Name `kantinkilat` dan
Root Directory `web-kantinkilat`.

---

## Alternatif: pakai fork Kelompok-2-AI

Fork kamu `cera-tine/Kelompok-2-AI` sudah berisi branch perbaikan:

| Field | Isi |
|---|---|
| Production Branch | **`heka-fix-ga4-formspree`** ⚠️ |
| Root Directory | `Heka/web-lombalink` / `Heka/web-kantinkilat` |

Branch `main` di fork masih placeholder — jangan dipakai. Repo kanonik tetap
`cera-tine/AI-24-2026` branch `main`.

Repo asli `RizkiBSD/Kelompok-2-AI` belum bisa di-import kalau Vercel GitHub App
belum diberi izin oleh Rizki. Untuk deploy, fork cukup.

---

## Kalau repo tidak muncul di daftar import

1. Vercel → foto profil kanan atas → cek akun GitHub-nya harus `cera-tine`
2. **Settings → Git → Adjust GitHub App Permissions**
3. Centang repo yang mau dipakai → **Save**
4. Kembali ke **Add New → Project**

---

## Tes wajib setelah deploy

### 1. Cek kode sudah tayang
Buka web → **Ctrl+U** → **Ctrl+F**:
- LombaLink: `G-SPZGCQJBNF` dan `myewvvlq`
- KantinKilat: `G-CMEZGER79N` dan `mqpqjjwj`

Kalau masih `G-XXXXXXXXXX` → Root Directory / branch salah.

### 2. Cek GA4 Realtime
1. Buka web
2. GA4 → property **LombaLink** → **Reports** → **Realtime**
3. Harus muncul **1 user** dalam ~10 detik
4. Klik tombol "Daftar" → event muncul
5. Ulangi dengan property **KantinKilat**

Matikan ad blocker / pakai incognito kalau tidak muncul.

### 3. Cek form
1. Isi form → klik **Daftar Sekarang**
2. Pesan hijau "Berhasil!..." harus muncul
3. Cek email → notifikasi Formspree masuk

### 4. Cek HP
Buka di HP, pastikan tombol "Daftar" di navbar mobile dan form tidak terpotong.

---

## Auto-deploy

Setelah tersambung ke GitHub, setiap push ke branch yang dipilih web otomatis
update — tidak perlu deploy manual lagi.

---

## Ringkasan angka

| Web | GA4 | Formspree |
|---|---|---|
| LombaLink | `G-SPZGCQJBNF` | `/f/myewvvlq` |
| KantinKilat | `G-CMEZGER79N` | `/f/mqpqjjwj` |

Survei: **80%** dari **350 mahasiswa**, **48%** kesulitan cari magang.
KantinKilat: **antri 12 menit**, istirahat **15 menit**.
