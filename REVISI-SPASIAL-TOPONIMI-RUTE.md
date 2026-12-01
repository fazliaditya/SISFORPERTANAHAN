# Terraloka — Revisi Toponimi, Analisis Spasial, dan Navigasi

Versi ini melanjutkan **Terraloka_Perbaikan_Persil_Bisa_Diklik.zip** dan menambahkan semua Shapefile dari berkas pengguna **DATA BARU.zip**. Proyek lama, autentikasi, digitasi, dan ekspor sebelumnya dipertahankan.

## Cara menjalankan di Windows

1. Ekstrak ZIP revisi ini. Buka folder `Terraloka_Firelens_Adapted` yang memuat `docker-compose.yml`.
2. Pastikan Docker Desktop menunjukkan **Engine running**.
3. Jalankan PowerShell di folder proyek:

   ```powershell
   docker compose up --build -d
   docker compose ps
   ```

4. Buka http://localhost:5173 dan tekan `Ctrl + Shift + R` untuk membersihkan cache halaman.
5. Login seperti sebelumnya. Bila database Docker lama dipertahankan, akun dan password sebelumnya juga tetap dipertahankan.

**PENTING:** Tidak perlu menghapus volume database. Jangan jalankan `docker compose down -v` karena itu menghapus data yang tersimpan dalam volume. Bila berencana mengedit data persil, lakukan backup database terlebih dahulu.

Saat backend startup, aplikasi akan mencari layer berdasarkan `source_name` dan menambahkan yang belum ada. Layer lama dan akun tidak dibuang. Data `TOPONIM`, `JALAN`, serta `ZONA_NILAI_TANAH` otomatis diimpor ke PostgreSQL/PostGIS; proses inisialisasi pertama kali bisa lebih lama daripada startup berikutnya.

## Perubahan fungsi

### 1. Pop-up dan edit nomor hak/NIB
- Informasi objek muncul sebagai **pop-up Leaflet tepat di lokasi klik**; panel atribut kanan tidak ditampilkan.
- Tabel atribut besar di bagian bawah dan tombolnya dihapus dari antarmuka.
- Admin/Superadmin dapat mengedit **Nomor Hak (kolom data `NO_HM`)** serta **Nomor Bidang (`NO_NIB`)** melalui tombol pada pop-up persil. Hanya dua isian relevan ini yang dimunculkan; geometri/luas tidak berubah.
- Akun biasa dan Tamu tidak berhak mengubah nomor hak.

### 2. Nama layer saat mengunduh
- Pilih layer pada daftar, klik **Ekspor**, masukkan **Nama berkas unduhan**, kemudian pilih GeoJSON / Shapefile ZIP / Excel / CSV.
- Nama berkas unduhan dan **nama file .shp di dalam ZIP** mengikuti masukan (disanitasi supaya aman).
- Mengubah nama unduhan **tidak mengubah nama layer asli di database**.
- Pada panel Digitasi, masukkan nama di **Nama file hasil digitasi** sebelum mengunduh GeoJSON, KML, atau SHP ZIP.

### 3. Hak Milik di kawasan Perdagangan dan Jasa
- Panel **Analisis spasial** → **Hak Milik di kawasan perdagangan dan jasa**.
- Syarat: `TIPE_HAK='Hak Milik'`, dan luas irisan dengan poligon `PENGGUNAAN='Perdagangan Jasa'` **lebih dari 0,1 m²** (bukan sekadar garis batas bersinggungan).
- Luas klasifikasi dari **luas geometri tanah**, dihitung PostGIS `ST_Area(geom::geography)` dalam m². Bukan angka `LUAS_HAK` pada tabel atribut.
- Kelas: **0–<60**, **60–<120**, **120–<250**, **≥250 m²**. Ada pilihan di bawah 120 m² dan semua kelas.
- Hasil ditampilkan dengan warna kelas, ringkasan jumlah, daftar bidang, dan bisa diekspor GeoJSON.

**Temuan dari file yang diberikan:** terdapat **1 bidang Hak Milik beririsan dengan Perdagangan Jasa**, dan luas geometrinya kira-kira **380 m²**. Jadi kelas **<120 m² = 0 bidang** untuk data saat ini. Hasil aplikasi perlu diperiksa ulang setelah data diperbarui.

### 4. Toponimi, jaringan jalan, dan zona nilai tanah
- Tambahan layer: **Toponimi — Desa Maduretno (94 titik)**, **Jaringan Jalan — Desa Maduretno (81 fitur)**, dan **Zona Nilai Tanah — Desa Maduretno (5 poligon)**.
- `TOPONIM.shp` awalnya EPSG:32749, `JALAN.shp` EPSG:4326, dan `ZONA_NILAI_TANAH.shp` EPSG:32749; seluruh data dinormalisasi ke EPSG:4326 saat impor.
- Toponimi dan jalan aktif secara bawaan; ZNT dapat diaktifkan dari daftar layer. Toponimi juga dapat ditemukan dari kolom pencarian.
- Ada kemungkinan nilai `JNS`, `KEG`, dan `TOPONIM` tidak konsisten dalam data asal. Aplikasi **tidak mengubah atribut sumber secara diam-diam**.

### 5. Persil dalam radius sekolah
- Panel **Analisis spasial** → **Persil berdasarkan jarak ke sekolah**.
- Pilih satu sekolah tertentu atau semua sekolah (jarak ke sekolah terdekat).
- Sekolah disaring dari `JNS='Pendidikan'` dan nama yang secara eksplisit menunjukkan sekolah. Dari file saat ini ada **5 titik** yang lolos seleksi: KB Al-Furqon Maduretno, MI Al-Huda Maduretno, SDIT Alam Zaid Bin Tsabit II, SDN Maduretno, dan SMP Negeri 1 Kaliangkrik.
- Jarak yang diukur **jarak geometris terpendek dari titik sekolah ke poligon persil**, bukan jarak mengikuti jalan. Pengukuran dihitung dalam EPSG:32749 dalam meter.
- Kelas: **0–50 m**, **>50–100 m**, **>100–200 m**, dan **>200 m**. Pilihan awal adalah **≤100 m**. Bisa memfilter semua persil atau hanya Hak Milik.
- Hasil divisualisasikan, bisa diklik dari daftar, dan diunduh GeoJSON.

**Validasi offline awal:** dari 1.810 bidang persil, sekitar **274 bidang** berada pada jarak ≤100 m dari salah satu 5 sekolah tersebut. Ini bergantung pada definisi sekolah, geometri, dan pembaruan data, serta perlu dikonfirmasi terhadap hasil query PostGIS pada sistem berjalan.

### 6. Penunjuk arah
- Panel **Penunjuk arah desa**: pilih tujuan toponimi, tentukan titik awal dengan klik peta atau izin lokasi browser, kemudian klik **Cari rute melalui jalan**.
- Graf jalan dibuat dari jaringan hasil `JALAN.shp` dengan percabangan di persimpangan; rute menggunakan jalur terpendek berdasarkan panjang lintasan **jalan lokal** (bukan garis lurus).
- Jika titik awal/akhir tidak tepat pada ruas jalan, sambungan pendek digambar **garis putus-putus** (jarak lurus ke jaringan), tidak dianggap jalan yang benar-benar tersedia.
- Jaringan lokal terbatas pada data 81 ruas dan tidak memuat kemacetan, rambu/arah satu jalan, elevasi, atau instruksi turn-by-turn. Apabila jalurnya tidak terhubung, aplikasi menjelaskan ketidaktersediaan alih-alih menampilkan rute palsu.
- Tombol **Buka Google Maps** membuka layanan rute eksternal untuk navigasi lebih lengkap; lokasi awal/tujuan baru dikirim setelah pengguna menekan tombol tersebut.

## Pengujian yang dianjurkan setelah menjalankan Docker

1. **Peta**: login → periksa 6 layer → klik persil → pop-up muncul tanpa panel kanan; batas desa tidak memblokir klik.
2. **Edit hak**: dengan Admin/Superadmin → klik persil → Ubah nomor hak/NIB → Simpan → buka ulang dan pastikan angka baru tampil. Periksa akun Pengguna tidak menampilkan tombol edit.
3. **Ekspor nama**: pilih Toponimi → Ekspor → masukkan `uji_toponim` → unduh SHP ZIP → periksa ada `uji_toponim.shp` di dalam ZIP.
4. **Analisis perjas**: pilih kategori `<120 m²`; pada data saat ini semestinya nol, lalu pilih Semua kelas untuk melihat kelas ≥250 m².
5. **Analisis sekolah**: pilih Semua sekolah dan ≤100 m; lihat daftar serta warna bidang; pilih sekolah tertentu untuk membandingkan hasilnya.
6. **Arah**: pilih tujuan sekolah dari toponimi, titik berangkat di peta, cari rute; coba pula tombol Google Maps.
7. **Digitasi**: gambar dan unduh poligon baru, pastikan geometri dan unduhan tetap berfungsi.

## Cakupan pengujian yang dilakukan saat pembuatan

- Validasi bahwa ketiga Shapefile dibaca dan jumlah fitur sesuai input.
- Pemeriksaan transformasi koordinat, pengelompokan luas/jarak, contoh lintasan jalan lokal, struktur rute API, sintaks Python/JavaScript, dan arsip Shapefile yang telah diganti namanya.
- Pengujian struktur antarmuka dan interaksi pilihan analisis menggunakan Chromium tanpa server PostGIS nyata.
- **Belum dilakukan uji integrasi Docker/PostGIS yang hidup** di lingkungan pembuatan karena engine Docker/PostGIS tidak tersedia. Jalankan cek lokal di atas sebelum penggunaan produksi atau penyusunan hasil penelitian.
