# Revisi 7 Poin — Terraloka WebGIS Desa Maduretno

Tanggal: 18 November 2026

1. **Daftar akun di halaman login:** tab **Buat akun**, nama/email/kata sandi/konfirmasi/peran. Pendaftaran publik hanya menerima `guest` (Tamu) dan `user` (Pengguna). Backend memvalidasi peran dan menolak akun berhak akses tinggi dari endpoint `/api/auth/register`.
2. **Warna sesuai beranda:** autentikasi bergaya navy/biru dengan ilustrasi globe, bukan latar putih dan aksen oranye.
3. **Hapus “Terhubung”:** elemen status koneksi dan permintaan statistik untuk status tersebut dihapus dari header.
4. **Rapikan panel informasi:** panel informasi awalnya tertutup, kemudian terbuka ketika bidang dipilih; popup atribut duplikat dihilangkan.
5. **Cegah overlap:** posisi panel, tombol membuka panel, kontrol peta, daftar layer, dan atribut diatur ulang untuk desktop/tablet/ponsel.
6. **Minimalis/elegan:** komponen, padding, tipografi, warna, panel hak akses, dan legenda dibuat lebih ringkas.
7. **Simbologi hanya layer aktif:** legenda mengambil layer yang dicentang; saat tidak ada layer aktif, legenda hilang. Detail legenda dapat ditutup/dibuka, dan swatch untuk layer nonaktif disembunyikan.

## File inti yang direvisi

- `frontend/index.html`
- `frontend/app.js`
- `frontend/revision.css` (baru)
- `frontend/Dockerfile` (memuat CSS baru)
- `backend/app/main.py`
- `README.md`, `CARA-PASANG.txt`, `HAK-AKSES-PERAN.md`, `REVISI-UI.md`

## Instalasi

Jalankan `docker compose up --build -d` di folder proyek setelah Docker Desktop aktif. Buka `http://localhost:5173`.

**Penting:** jangan menggunakan `docker compose down -v` bila ingin mempertahankan database. Pada deployment publik, ganti password bawaan dan `JWT_SECRET` pada `.env`.

## Verifikasi yang dilakukan

- `node --check frontend/app.js` — lulus.
- `python -m py_compile backend/app/main.py` — lulus.
- Pemeriksaan validasi registrasi: hanya dua peran rendah; duplikasi email dan kesalahan format ditangani — lulus.
- Pemeriksaan pembangkitan legenda: layer nonaktif tidak masuk; legenda disembunyikan jika tidak ada layer aktif — lulus.

Pengujian integrasi pada Docker/PostGIS dan screenshot browser tidak dapat dijalankan pada lingkungan ini; pengujian visual akhir perlu dilakukan pada instalasi lokal.
