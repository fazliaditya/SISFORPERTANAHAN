# Revisi Analisis Spasial Lengkap — Terraloka

Versi ini menambah **7 analisis spasial baru**, sehingga total ada **9 pilihan** pada Panel Peta → Analisis spasial → Jenis analisis.

| No | Analisis | Filter / hasil | Sumber |
|---|---|---|---|
| 1 | Klasifikasi luas bidang | Kelas <60, 60–<120, 120–<250, ≥250 m²; filter status hak | Persil; geometri bidang |
| 2 | Status hak atas tanah | Hak Milik, Hak Pakai, status belum tercatat | Persil; TIPE_HAK |
| 3 | Perbandingan luas hak dan geometri | Kelas selisih 0–5%, >5–15%, >15%, tidak tersedia | Persil; LUAS_HAK dan geometri |
| 4 | Hak Milik pada perdagangan dan jasa | Kelas luasan dan irisan perjas | Persil + Penggunaan Lahan |
| 5 | Persil berdasarkan penggunaan lahan | Kategori dinamis dari atribut, filter status hak | Persil + Penggunaan Lahan |
| 6 | Persil berdasarkan Zona Nilai Tanah | Kode/rentang kategori ZNT sesuai data, filter hak | Persil + ZONA_NILAI_TANAH |
| 7 | Jarak bidang tanah ke sekolah | Radius 50, 100, 200 m; memilih sekolah tertentu | Persil + TOPONIM (sekolah terverifikasi pola nama) |
| 8 | Jarak bidang tanah ke fasilitas toponimi | Radius 50, 100, 200 m; kategori fasilitas sesuai data | Persil + TOPONIM |
| 9 | Jarak bidang tanah ke jaringan jalan | Radius 50, 100, 200 m; filter status hak | Persil + JALAN |

## Metodologi dan interpretasi

- Luas dihitung menggunakan `ST_Area(geom::geography)` dalam m², bukan dari luas kartografis di layar. `LUAS_HAK` adalah nilai atribut terpisah.
- Perbandingan luas menggunakan `abs(luas_geometri - LUAS_HAK) / LUAS_HAK * 100`. Angka kosong atau nol dihitung sebagai data tidak tersedia, **bukan** diasumsikan luas 0.
- Penggunaan lahan dan kelas ZNT yang ditetapkan pada persil adalah kategori poligon yang memiliki **luas irisan terbesar** (terdapat kemungkinan satu persil masuk lebih dari satu kategori).
- Kategori `ZNT` di file adalah **rentang/kelas**, bukan angka harga yang dapat dihitung ulang untuk setiap bidang. Aplikasi tidak mengestimasi nilai rupiah atau harga pasar bidang.
- Jarak fasilitas, sekolah, dan jalan merupakan **jarak geometris terdekat**, diproyeksikan ke EPSG:32749 (meter); bukan jarak berkendara atau berjalan.
- Kategori toponimi mengikuti data input. Beberapa label TOPONIM tidak konsisten; interpretasi hasil perlu diverifikasi. Seleksi sekolah tetap menggunakan filter nama dan kategori yang telah ada dari versi sebelumnya.
- `TIPE_HAK = Kosong` ditampilkan sebagai **Status belum tercatat**, bukan bukti tanah tanpa hak.
- Kategori penggunaan lahan, kategori fasilitas, dan kelas ZNT diambil otomatis dari atribut data lokal melalui `/api/spatial/analysis-options`, bukan ditulis manual.
- Hasil klasifikasi dapat ditampilkan pada peta, dipilih untuk melihat bidang, dan diekspor sebagai GeoJSON, Shapefile ZIP, Excel, atau CSV dengan nama berkas yang dapat diganti.

## Instalasi tanpa menghapus database lama

Ekstrak dan ganti file proyek versi sebelumnya. Dari PowerShell folder proyek jalankan:

```powershell
docker compose up --build -d
```

Buka http://localhost:5173 dan tekan Ctrl+Shift+R. **Jangan gunakan `docker compose down -v`** karena volume PostgreSQL dapat terhapus.

## Pemeriksaan pada komputer lokal

1. Login akun Pengguna/Admin/Superadmin, lalu buka panel **Analisis spasial**.
2. Pastikan **9 pilihan** muncul pada Jenis analisis.
3. Pilih **Klasifikasi luas bidang tanah** → Seluruh status hak → Semua kelas luas → Jalankan analisis. Pastikan jumlah dan poligon muncul.
4. Pilih **Status hak atas tanah** dan verifikasi kategori Tidak tercatat bukan Hak Milik.
5. Uji **Penggunaan lahan** → jenis Permukiman, serta **Zona Nilai Tanah** → salah satu kelas ZNT yang ada.
6. Uji analisis jarak sekolah, fasilitas, jalan dengan kelas maksimum 100 m, lalu ekspor hasil yang tidak kosong.
7. Periksa keempat berkas unduhan dan kesesuaian NIB, atribut klasifikasi, serta koordinat pada QGIS/ArcGIS.
8. Jika API gagal, gunakan `docker compose logs --tail=100 backend` dan cek layer **TOPONIM**, **JALAN**, **ZONA_NILAI_TANAH** tersedia.

**Pengujian di lingkungan pembuatan:** pemeriksaan sintaks Python/JavaScript, pengujian dropdown untuk 9 mode, pengujian endpoint dengan database tiruan dan keluaran empat format. Pengujian dengan PostgreSQL/PostGIS yang benar masih diperlukan pada komputer lokal.
