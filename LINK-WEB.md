# Link website

| Web | URL live | Status |
|---|---|---|
| **LombaLink** | https://lombalink-ten.vercel.app | ✅ Live — GA4 + Formspree asli |
| **KantinKilat** | https://kantinkilat.vercel.app | ✅ Live — GA4 + Formspree asli |

Mode monetisasi sekarang: **daftar minat** (paket berbayar "segera hadir",
tanpa pembayaran). Midtrans ditunda sampai diminta lagi.

Tidak ada lagi placeholder `G-XXXXXXXXXX` / `GANTI-DENGAN-ENDPOINT` di
atribut aktif. Tes submit form live 2 Des 2026 berhasil (HTTP 200 + pesan
sukses + submission Formspree masuk). Detail: `HASIL-TES-LIVE.md`.

**Link siap dibagikan.** Sebelum hitung pendaftar, hapus/arsipkan 2 data uji
per form di Formspree. GA4 Realtime tinggal dicek (butuh login Google).

---

## Deploy ulang dari repo ini (cara paling mudah)

Repo milik sendiri: **`cera-tine/AI-24-2026`**, branch **`main`**

| Project Vercel | Root Directory |
|---|---|
| LombaLink | `web-lombalink` |
| KantinKilat | `web-kantinkilat` |

- Framework Preset: **Other**
- Build Command: *(kosong)*
- Output Directory: *(kosong)*

Langkah lengkap ada di `PANDUAN-DEPLOY-ULANG.md`.

Alternatif: fork `cera-tine/Kelompok-2-AI`, branch `heka-fix-ga4-formspree`,
Root Directory `Heka/web-lombalink` dan `Heka/web-kantinkilat`.

---

## Setelah deploy / tes berkala

1. Buka web → **Ctrl+U** → **Ctrl+F**, cari:
   - LombaLink: `G-SPZGCQJBNF` dan `myewvvlq`
   - KantinKilat: `G-CMEZGER79N` dan `mqpqjjwj`
2. GA4 → Realtime → cek **1 user** + event `form_success`
3. Isi form → pesan hijau + cek inbox `altzefaka@gmail.com`
4. Tes tampilan di HP
5. Update tabel URL di atas kalau alamatnya berubah
6. Baru posting caption IG dengan UTM (lihat `video-promosi/caption-ig.md`)

---

## Catatan domain

- `https://lombalink.vercel.app` **bukan** web kita — domain itu dipakai
  project React/Vite lain yang tidak ada di akun `cera-tine`.
- Kalau project lama itu dihapus pemiliknya, domain bisa di-alias ke deployment kita.
- Detail GA4 & Formspree: `STATUS-GA4.md`.
