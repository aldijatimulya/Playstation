# PLAYFIN - PS Rental Financial Management

Isi folder: `index.html` (aplikasi), `schema.sql` (database lengkap), `update_v2.sql` (tambahan untuk database versi lama), `README.md`.

## 1. Siapkan Supabase
1. Buat project di supabase.com.
2. SQL Editor > New query > tempel isi `schema.sql` > Run. (Jika Anda sudah pernah menjalankan schema versi lama, jalankan `update_v2.sql` saja.)
3. Project Settings > API: salin **Project URL** dan **anon public key**.
4. Buka `index.html`, ganti `SUPABASE_URL` dan `SUPABASE_ANON_KEY` (di bagian atas script).

Anon key memang aman dipublikasikan karena data dilindungi Row Level Security. **Jangan pernah** memakai `service_role` key di file ini.

## 2. Push ke GitHub Pages
1. Buat repository baru, upload `index.html`, `schema.sql`, `README.md`.
2. Settings > Pages > Source: Deploy from a branch > `main` / root > Save.
3. Alamat aplikasi: `https://USERNAME.github.io/NAMA-REPO/`

## 3. Pengaturan akun
1. Buka aplikasi, klik **Daftar akun baru**.
2. Supabase > Authentication > Providers > Email: matikan **Confirm email** bila ingin langsung masuk tanpa konfirmasi.
3. Setelah akun Anda jadi, matikan pendaftaran baru: Authentication > Sign In / Providers > matikan **Allow new users to sign up**, agar hanya Anda yang bisa masuk.
4. Authentication > URL Configuration: isi Site URL dengan alamat GitHub Pages Anda.
