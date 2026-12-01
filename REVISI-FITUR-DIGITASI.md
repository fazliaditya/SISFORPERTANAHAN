# Revisi Terraloka — Digitasi dan Unduh Hasil

## Ringkasan

Versi ini meneruskan `Terraloka_Revisi_7_Poin.zip` dan mempertahankan login, pendaftaran Pengguna/Tamu, panel rapi, warna biru gelap, pengukuran, layer, pencarian, serta impor dan ekspor data lama.

Fitur baru:

1. Gambar geometri **titik** (1 klik), **garis** (minimal 2 simpul) dan **poligon** (minimal 3 simpul).
2. Pratinjau saat menggambar; tombol **Urungkan**, **Selesaikan**, dan **Batal**; panel kontrol mengambang ketika digitasi aktif.
3. Edit geometri melalui **drag simpul** dan edit atribut **nama/keterangan**.
4. Daftar hasil digitasi dengan pemilihan/zoom objek, penghapusan satu objek, dan pengosongan seluruh hasil dengan konfirmasi.
5. Ekspor hasil menjadi GeoJSON, KML, atau Shapefile ZIP; proyek mendukung **gabungan geometri**. SHP dipisahkan per jenis geometri agar kompatibel dengan QGIS/ArcGIS.
6. Draf disimpan otomatis di `localStorage` **per ID pengguna** pada browser yang sama.
7. Validasi dasar geometri: simpul minimum, simpul duplikat, poligon bersilangan, panjang/luas minimum, koordinat WGS84.
8. Hak akses: Superadmin, Admin, Pengguna bisa digitasi; Tamu tidak.
9. Layer persil asli dan database **tidak diubah** saat digitasi. Admin dapat mengimpor GeoJSON hasil digitasi ke layer permanen secara terpisah.

## File yang berubah

- `frontend/index.html`: panel Digitasi serta toolbar tindakan pada peta.
- `frontend/digitasi.js`: penggambaran, atribut, edit vertex, penyimpanan browser, GeoJSON dan KML, panggilan SHP.
- `frontend/digitasi.css`: tampilan minimalis, adaptif, palet biru tua.
- `frontend/app.js`: integrasi state digitasi dengan mode ukur/klik layer dan hak akses, legenda hasil digitasi.
- `frontend/Dockerfile`: menyalin berkas JS/CSS baru.
- `backend/app/main.py`: `POST /api/digitasi/export?format=shp`, konversi Shapefile tanpa menulis database.
- `README.md`: petunjuk penggunaan dan daftar hak akses.

## Instalasi / upgrade dari ZIP sebelumnya

Buka PowerShell pada folder proyek hasil ekstrak versi baru, lalu jalankan:

```powershell
docker compose up --build -d
```

Buka `http://localhost:5173`, lalu tekan **Ctrl+Shift+R** agar aset JS/CSS terbaru tidak menggunakan cache. **Jangan gunakan `docker compose down -v`** karena perintah itu menghapus data dalam volume database. Pastikan `.env` yang digunakan tetap sesuai dengan lingkungan lama; saat mengganti seluruh folder, salin konfigurasi `.env` yang sudah digunakan bila berbeda dari template.

## Catatan keterbatasan

- Penyimpanan hasil digitasi adalah **di browser**, bukan basis data pusat. Pengguna harus mengunduh GeoJSON/KML/SHP untuk menyalin ke komputer lain atau mengarsipkannya.
- Penggambaran dibatasi maksimal 1.000 objek dan 500 simpul per objek per akun/browser demi performa.
- SHP hanya mendukung geometri 2D Point/LineString/Polygon yang valid dan menggunakan EPSG:4326.
- Layer data dasar tetap utuh; fitur digitasi bukan pengesahan batas bidang tanah secara hukum.

## Pemeriksaan yang telah dilakukan

- Lulus pemeriksaan sintaks `node --check` untuk JS dan `python -m py_compile` untuk backend.
- Uji interaksi browser dengan pustaka peta tiruan: buat titik, garis, poligon, ubah atribut, geser simpul, unduh GeoJSON/KML/ZIP, tanpa error JS.
- Uji backend secara langsung: ZIP hasil konversi berisi semua file Shapefile yang dibutuhkan dan dapat dibaca kembali sebagai titik/garis/poligon dengan pustaka `pyshp`.
- Uji Docker/PostGIS end-to-end perlu dilakukan di komputer yang menjalankan Docker dan mengakses tile peta.
