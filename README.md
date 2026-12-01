# Terraloka — WebGIS Persil Tanah (Firelens-inspired)

Aplikasi WebGIS persil tanah Desa Maduretno. Antarmuka mengadaptasi nuansa gelap Firelens-System dengan beranda satu layar yang ringkas, dengan globe bumi tetap dipertahankan, tanpa kartu ilustrasi peta yang menumpang di atas globe atau bagian promosi tambahan. Fokus utama aplikasi adalah ruang peta, atribut persil, pengukuran, layer tematik, serta pengelolaan data.

## Fitur

- Beranda berbahasa Indonesia yang ringkas dengan globe bumi tetap ditampilkan; kartu ilustrasi peta dekoratif dan bagian promosi tambahan dihapus.
- Peta Leaflet dengan basemap OpenStreetMap dan citra satelit Esri.
- Layer persil, penggunaan lahan, dan batas administrasi.
- Warna persil dibedakan per bidang menggunakan identitas fitur; warna penggunaan lahan dibedakan menurut kelas `PENGGUNAAN`.
- Popup informasi atribut melalui panel pemeriksa objek.
- Pengukuran luas bidang dengan satu klik pada poligon. Nilai luas dihitung PostGIS dari geometri (`ST_Area(geom::geography)`). Mode ukur menghentikan propagasi klik poligon agar satu klik tidak sekaligus membuka detail atau tercatat sebagai titik ukur tambahan.
- Pengukuran jarak dengan beberapa titik.
- **Digitasi interaktif** titik, garis, dan poligon, termasuk pratinjau gambar, urungkan simpul, edit simpul dengan drag, nama/keterangan objek, hapus objek, dan ekspor **GeoJSON, KML, atau Shapefile ZIP**.
- Tabel atribut, pencarian, impor Shapefile ZIP dan GeoJSON.
- Ekspor GeoJSON, Shapefile ZIP, CSV, dan Excel XLSX.
- Hak akses Superadmin, Admin, Pengguna, dan Tamu. Pengunjung dapat membuat akun sendiri hanya sebagai **Tamu** atau **Pengguna**; penetapan Admin/Superadmin tidak tersedia pada pendaftaran publik.
- PostgreSQL + PostGIS untuk penyimpanan data spasial.

## Data awal

- Persil Hak Milik Desa Maduretno: 1.810 fitur.
- Penggunaan Lahan Desa Maduretno: 1.967 fitur.
- Batas Administrasi Desa Maduretno: 1 fitur.

Atribut asli dari berkas sumber tetap disimpan sebagai properti fitur.

## Persyaratan

- Windows 10/11
- Docker Desktop dengan Docker Compose v2
- Koneksi internet untuk tile peta, Leaflet CDN, dan Google Fonts

## Menjalankan di Windows

1. Jika proyek WebGIS lama masih berjalan, buka folder proyek lama dan jalankan `docker compose down` (tanpa `-v`) agar port 5173 tidak bentrok.
2. Ekstrak ZIP ke folder terpisah, misalnya `D:\SISFOR\Terraloka_Firelens_Adapted`. Jangan menimpa folder proyek lama.
3. Buka PowerShell pada folder proyek baru.
4. Jalankan:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\RUN-WINDOWS.ps1
```

Atau secara manual:

```powershell
Copy-Item .env.example .env
# Jika file .env sudah ada, jangan menimpanya.
docker compose up --build -d
docker compose ps
```

Tunggu hingga `db` berstatus `healthy`, `backend` berstatus `healthy`, dan `frontend` berstatus `healthy` atau `running`.

- WebGIS: http://localhost:5173
- API: http://localhost:8001
- Dokumentasi API: http://localhost:8001/docs
- PostgreSQL dari host: `localhost:5433`

## Masuk dan membuat akun baru

1. Buka `http://localhost:5173`, kemudian klik **Masuk** atau **Masuk ke ruang peta**.
2. Pilih tab **Buat akun**, masukkan nama, email, kata sandi minimal 8 karakter, dan pilih **Tamu** atau **Pengguna**.
3. Setelah berhasil, akun otomatis masuk ke ruang peta. Pendaftaran tidak bisa menghasilkan akun **Admin** maupun **Superadmin**: pembatasan ini divalidasi di server melalui `POST /api/auth/register`.
4. Admin dan Superadmin tetap masuk melalui tab **Masuk** dengan akun yang telah diberikan pengelola.

Tampilan autentikasi kini menggunakan warna biru gelap yang senada dengan beranda. Kartu demo berisi kata sandi tidak lagi ditampilkan di halaman login. Status “Terhubung” di header peta dihapus.

## Akun demo lokal

| Peran | Email | Kata sandi |
|---|---|---|
| Superadmin | `superadmin@webgis.local` | `GantiSuperAdmin123!` |
| Admin | `admin@webgis.local` | `GantiAdmin123!` |
| Pengguna | `user@webgis.local` | `GantiUser123!` |
| Tamu | `guest@webgis.local` | `GantiGuest123!` |

Akun dibuat ketika database pertama kali diinisialisasi. Jika email sudah ada di database, proses seed tidak mengganti kata sandi yang tersimpan. Untuk mengganti kata sandi akun lama, gunakan database baru atau ubah akun melalui mekanisme administrasi yang sesuai.

## Hak akses

| Fasilitas | Superadmin | Admin | Pengguna | Tamu |
|---|:---:|:---:|:---:|:---:|
| Melihat peta dan basemap | ✓ | ✓ | ✓ | ✓ |
| Melihat informasi objek | ✓ | ✓ | ✓ | ✓ terbatas |
| Pencarian NIB/nomor hak/layer | ✓ | ✓ | ✓ | — |
| Tabel atribut | ✓ | ✓ | ✓ | — |
| Pengukuran luas dan jarak | ✓ | ✓ | ✓ | — |
| Digitasi titik/garis/poligon dan unduh hasil | ✓ | ✓ | ✓ | — |
| Unduh GeoJSON, SHP, CSV, XLSX | ✓ | ✓ | ✓ | — |
| Impor layer | ✓ | ✓ | — | — |
| Hapus layer | ✓ | ✓ | — | — |
| Kelola akun dan peran | ✓ | — | — | — |

- **Superadmin:** akses penuh, termasuk administrasi akun dan seluruh data.
- **Admin:** mengelola layer dan data spasial, tetapi tidak dapat membuat atau menghapus akun.
- **Pengguna:** melakukan pencarian dan analisis data tanpa mengubah layer.
- **Tamu:** hanya melihat peta dan atribut umum. Identitas persil seperti `NO_NIB` dan `NO_HM` tidak dikirim oleh API untuk peran tamu.

Pembatasan diterapkan pada antarmuka dan endpoint backend. Menyembunyikan tombol bukan satu-satunya pengamanan.

## Layer, simbologi, dan tampilan responsif

- Saat pertama kali membuka peta, panel **Informasi objek** tertutup. Panel tersebut terbuka saat bidang dipilih. Tidak ada popup atribut kedua yang menimpa peta.
- Layer dengan checkbox **dicentang** dianggap aktif dan tampil pada peta. Legenda/simbologi hanya menampilkan layer yang aktif; ketika semua layer tidak dicentang, legenda disembunyikan. Klik **Legenda layer aktif** untuk membuka detail simbologi.
- Panel kiri/kanan dapat ditutup; pada layar tablet dan ponsel, panel tidak saling menutupi dan kontrol yang berpotensi bertabrakan disembunyikan ketika panel terbuka.
- Warna, jarak, ukuran kartu, dan kontras teks panel diselaraskan dengan tema beranda. Tata letak baru ditempatkan dalam `frontend/revision.css` dan disertakan oleh Dockerfile frontend.

## Pengukuran luas satu klik

1. Aktifkan **Ukur luas bidang**.
2. Klik satu kali pada poligon persil atau penggunaan lahan.
3. Luas dalam m² dan hektare muncul pada panel hasil ukur.
4. Mode ukur selesai otomatis. Klik berikutnya tidak akan menggandakan titik ukur.

Pengukuran luas menggunakan geometri tersimpan di PostGIS, bukan nilai label atau atribut `LUAS_HAK`. Nilai atribut sumber tetap ditampilkan terpisah.

## Digitasi langsung pada peta (fitur baru)

Fitur ini aktif untuk **Superadmin, Admin, dan Pengguna**. Akun Tamu tidak dapat menggunakan alat digitasi.

1. Masuk ke ruang peta, di panel kiri klik **Digitasi peta** untuk membuka alat.
2. Pilih **Titik**, **Garis**, atau **Poligon**. Klik peta untuk membuat simpul. Mode titik selesai setelah satu klik.
3. Untuk garis, klik minimal 2 titik, lalu **Selesaikan**; untuk poligon, klik minimal 3 titik, lalu **Selesaikan**. Tekan **Urungkan titik** untuk membatalkan simpul terakhir atau **Batal** untuk menghapus draft yang belum selesai. Toolbar tindakan juga muncul mengambang agar dapat dipakai saat panel peta tertutup pada layar kecil.
4. Isi **Nama objek** dan **Keterangan** sebelum menggambar (atau pilih objek yang selesai dibuat pada daftar hasil untuk mengubah atributnya); klik **Simpan atribut objek terpilih** jika memperbarui atribut.
5. Pilih sebuah objek, klik mode **Edit**, lalu seret simpul berwarna putih untuk menggeser koordinatnya. Perubahan disimpan otomatis. Gunakan **Selesaikan** untuk keluar dari mode edit.
6. Di bagian **Unduh hasil digitasi**, pilih **GeoJSON**, **SHP ZIP**, atau **KML**. Ketiga format menyertakan semua hasil digitasi yang sudah selesai, bukan simpul gambar sementara.

**Perbedaan format:**

- **GeoJSON**: satu berkas `.geojson` berisi seluruh jenis geometri dalam satu FeatureCollection dan atribut, siap digunakan pada QGIS/ArcGIS maupun WebGIS lain.
- **Shapefile ZIP**: satu berkas `.zip` berisi subfolder `titik`, `garis`, dan/atau `poligon` sesuai isi digitasi; setiap subfolder memuat `.shp`, `.shx`, `.dbf`, `.prj`, dan `.cpg`. Konversi dilakukan lewat endpoint `POST /api/digitasi/export` pada backend, sehingga backend harus berjalan.
- **KML**: satu berkas `.kml` untuk Google Earth atau aplikasi GIS yang mendukung KML.

**Penyimpanan dan perlindungan data:**

- Draft yang selesai **tersimpan otomatis pada localStorage browser berdasarkan ID akun**. Draft tetap ada setelah refresh di browser tersebut, tetapi **tidak tersinkron ke perangkat lain** dan akan hilang jika penyimpanan situs dihapus. Segera unduh berkas sebagai cadangan.
- **Digitasi tidak mengubah data persil, layer resmi, maupun database PostGIS.** Untuk menjadikan hasilnya layer permanen bersama, Superadmin/Admin dapat mengimpor file GeoJSON yang sudah diunduh melalui tombol **Tambah layer** (fitur impor lama).
- Digitasi dan ekspor Shapefile dibatasi pada akun Superadmin, Admin, dan Pengguna. Backend juga mengecek token dan memvalidasi geometri/koordinat saat konversi Shapefile.

Lihat `REVISI-FITUR-DIGITASI.md` untuk detail fitur dan pengujian.

## Menghentikan aplikasi

```powershell
docker compose down
```

Perintah tersebut tidak menghapus volume database. Jangan gunakan `docker compose down -v` kecuali memang ingin menghapus seluruh database dan data yang tersimpan.

## Catatan desain dan lisensi

Firelens-System (LeonardoSya) digunakan sebagai referensi struktur visual/komposisi antarmuka. Tekstur globe bumi tetap digunakan; kartu ilustrasi peta dekoratif di atas globe telah dihapus. Antarmuka aplikasi, konten pertanahan, backend, dan integrasi data disusun untuk kebutuhan WebGIS persil tanah.


## Revisi UI Final
Perapihan terakhir mencakup perbaikan susunan tombol pada kartu layer, posisi panel kiri/kanan, panel informasi yang dapat digulir, pembungkusan teks atribut, legenda dua kolom, dan palet symbology penggunaan lahan yang lebih natural. Pada layar menengah dan kecil, panel layer dan panel informasi tampil bergantian agar tidak menutupi ruang peta. Wordmark dan label navigasi beranda disembunyikan sesuai permintaan tampilan.
Lihat `REVISI-UI.md` dan `CARA-PASANG.txt` untuk rincian perubahan dan langkah menjalankan proyek.
