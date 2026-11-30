# Arsip Surat — Panduan Pasang (Supabase, gratis tanpa kartu)

## A. Siapkan Supabase (sekali saja)
1. Daftar di supabase.com → New project (pilih region terdekat, catat password database).
2. Menu SQL Editor → New query → tempel seluruh isi `schema.sql` → Run.
3. Authentication → Sign In / Providers → Email. Untuk mudahnya matikan "Confirm email" (kalau dibiarkan aktif, pendaftar harus klik tautan di email dulu).
4. Project Settings → API → salin Project URL dan anon/publishable key → tempel ke `supabase-config.js`.

## B. Taruh di internet (gratis)
- Netlify Drop: app.netlify.com/drop → seret seluruh isi folder.
- Atau GitHub Pages: unggah semua file → Settings → Pages.

## C. Setelah punya link
Authentication → URL Configuration → isi Site URL dengan link aplikasimu (agar tautan reset kata sandi benar).

## D. Pasang di perangkat
- Android (Chrome): menu ⋮ → Instal aplikasi.
- iPhone (Safari): Bagikan → Tambah ke Layar Utama.
- Laptop: ikon instal di kolom alamat.
Masuk dengan email yang sama di semua perangkat.

## Batas paket gratis (cek halaman harga Supabase untuk angka terbaru)
- Penyimpanan file sekitar 1 GB dan ukuran per file terbatas (sekitar 50 MB).
- Proyek gratis bisa otomatis dijeda kalau lama tidak dipakai (sekitar seminggu). Data tidak hilang; tinggal tekan Restore di dashboard.
- Rutin unduh cadangan dari dashboard bila datanya penting.
