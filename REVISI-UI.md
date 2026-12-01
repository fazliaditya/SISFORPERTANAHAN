# Revisi UI Final — WebGIS Desa Maduretno

## Perapihan panel dan layer
- Tombol hapus layer ditempatkan pada kolom grid tersendiri, sejajar dengan tombol opsi; tidak lagi jatuh ke baris kedua.
- Panel kiri dan kanan diberi margin luar yang konsisten dan ukuran yang lebih stabil.
- Panel memiliki area gulir vertikal; judul panel tetap terlihat ketika isi digulir.
- Nama layer dan nilai atribut dapat membungkus baris sehingga tidak terpotong atau mendorong elemen lain.
- Pada layar tablet dan ponsel, panel layer dan informasi objek ditampilkan bergantian agar tidak saling menutupi.
- Legenda dirapikan menjadi dua kolom dengan jarak swatch dan label yang konsisten.

## Symbology
- Warna penggunaan lahan diperbarui menjadi palet natural yang berbeda untuk permukiman, tegalan, sawah, lahan terbuka, kebun campur, pendidikan, perdagangan/jasa, pemerintahan, dan jalan.
- Pencocokan kelas penggunaan lahan dibuat tidak peka huruf besar/kecil dan mendukung variasi penulisan umum.
- Warna persil menggunakan palet bumi yang lebih lembut agar tidak terlalu mencolok di atas basemap.

## Penyederhanaan header
- Wordmark pada header aplikasi, header beranda, dan layar masuk disembunyikan.
- Label navigasi “Beranda” disembunyikan.
- Status koneksi tetap ditampilkan tanpa menyebut nama teknologi basis data.
- Istilah teknis basis data di panel atribut disederhanakan menjadi “Luas geometri”.

## Hak akses
- Superadmin: akses penuh termasuk pengelolaan akun.
- Admin: mengimpor dan menghapus layer, melakukan pencarian, tabel, pengukuran, dan ekspor.
- Pengguna: mencari, melihat atribut, membuka tabel, mengukur, dan mengunduh data tanpa mengubah layer.
- Tamu: melihat peta dan atribut umum saja; tidak dapat mencari, membuka tabel, mengukur, mengunduh, mengimpor, menghapus layer, atau mengelola akun.

Pembatasan hak akses tetap diterapkan di frontend dan backend. API untuk tamu menyaring atribut identifikasi persil, termasuk NO_NIB dan NO_HM.

## Revisi 18 November 2026

1. Halaman autentikasi mengikuti gaya navy/biru beranda dan menyediakan tab **Masuk** serta **Buat akun**. Pendaftaran mandiri dibatasi ke dua peran terendah (Pengguna/Tamu) oleh frontend dan backend.
2. Status koneksi **Terhubung** dihapus sepenuhnya dari header aplikasi.
3. Panel kiri, panel informasi, kartu layer, tombol kecil, serta tata letak pada berbagai ukuran layar diperbaiki dengan stylesheet `frontend/revision.css` yang sudah disertakan di Dockerfile.
4. Panel informasi ditutup pada awal dan dibuka ketika memilih objek. Tampilan popup duplikat ditiadakan.
5. Simbologi mengikuti checkbox layer aktif, bukan semua layer. Legenda dibuat dapat dibuka/tutup untuk mengurangi elemen yang menutupi peta.
6. Pintasan akun demo yang mencantumkan kata sandi di UI dihapus; data akun demo lokal tetap dijelaskan dalam README.

Catatan: perubahan backend memerlukan `docker compose up --build -d` agar endpoint registrasi baru aktif.
