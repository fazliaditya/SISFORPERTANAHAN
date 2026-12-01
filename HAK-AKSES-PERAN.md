# Matriks Hak Akses Terraloka

| Fasilitas | Superadmin | Admin | Pengguna | Tamu |
|---|---:|---:|---:|---:|
| Peta dan basemap | Ya | Ya | Ya | Ya |
| Popup informasi objek | Lengkap | Lengkap | Lengkap | Atribut umum |
| Pencarian NIB/nomor hak/layer | Ya | Ya | Ya | Tidak |
| Tabel atribut | Ya | Ya | Ya | Tidak |
| Ukur luas satu klik | Ya | Ya | Ya | Tidak |
| Ukur jarak | Ya | Ya | Ya | Tidak |
| Ekspor GeoJSON/SHP/CSV/XLSX | Ya | Ya | Ya | Tidak |
| Impor SHP/GeoJSON | Ya | Ya | Tidak | Tidak |
| Hapus layer | Ya | Ya | Tidak | Tidak |
| Kelola akun/peran | Ya | Tidak | Tidak | Tidak |

## Rincian peran

- **Superadmin:** akses penuh ke seluruh fasilitas, termasuk pengelolaan akun dan penetapan peran.
- **Admin:** bertanggung jawab atas operasional layer dan data spasial. Tidak memiliki akses pengelolaan akun.
- **Pengguna:** dapat mencari, membaca atribut, membuka tabel, mengukur, dan mengunduh data. Tidak dapat mengubah atau menghapus layer.
- **Tamu:** hanya dapat menjelajahi peta dan melihat atribut umum. Pencarian, tabel, pengukuran, ekspor, impor, penghapusan layer, serta pengelolaan akun tidak tersedia. API juga membatasi atribut tamu sehingga `NO_NIB` dan `NO_HM` tidak dikirim.

## Penerapan keamanan

Kontrol antarmuka menggunakan matriks `ROLE_ACCESS` pada `frontend/app.js`. Pembatasan server diterapkan melalui dependency `allow_roles` pada `backend/app/main.py`, sehingga endpoint tetap menolak tindakan yang tidak diizinkan walaupun dipanggil di luar antarmuka.

## Pendaftaran mandiri

Tab **Buat akun** di halaman masuk menawarkan dua pilihan saja: **Pengguna** dan **Tamu**. API `POST /api/auth/register` memvalidasi peran tersebut sehingga pengiriman langsung `admin` atau `superadmin` ditolak. Superadmin tetap dapat membuat Admin, Pengguna, atau Tamu melalui panel administrasi.
