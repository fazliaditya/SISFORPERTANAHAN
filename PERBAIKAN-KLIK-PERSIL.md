# Perbaikan interaksi klik bidang persil — Terraloka

## Masalah
Layer **Batas Administrasi** adalah poligon besar di atas semua persil. Walau `fillOpacity` mendekati nol, fitur tersebut masih menerima klik dan menutup fitur persil yang berada di bawahnya. Selain itu, setelah digitasi dibuat, kanvas digitasi di atas peta berpotensi menahan event klik pada persil.

## Perbaikan
1. Batas administrasi dibuat non-interaktif pada pembuatan layer Leaflet (`interactive: false`) dan tidak diberi event klik. Batas tetap terlihat di peta.
2. Saat layer dinyalakan/dimuat ulang, urutan render selalu: penggunaan lahan → persil → batas administrasi, sehingga persil diprioritaskan untuk klik.
3. Kanvas digitasi tidak menerima klik saat mode Edit digitasi nonaktif; klik persil tetap bekerja sekalipun ada poligon hasil digitasi. Hasil digitasi tetap bisa dipilih melalui daftar objek; aktifkan tombol **Edit** untuk memilih dari peta atau menggeser simpul.
4. Fitur ekspor GeoJSON, KML, dan Shapefile ZIP tidak berubah. Dataset di PostgreSQL/PostGIS juga tidak diubah.

## Menggunakan versi yang sudah diperbaiki
1. Ekstrak ZIP. Jika menimpa proyek lama, jangan hapus folder/volume database atau menjalankan `docker compose down -v`.
2. Buka PowerShell di folder dengan `docker-compose.yml`.
3. Jalankan `docker compose up --build -d` (Docker Desktop harus aktif).
4. Buka `http://localhost:5173` lalu tekan `Ctrl+Shift+R` untuk mengosongkan cache.
5. Aktifkan **Persil Hak Milik** dan **Batas Administrasi**. Klik salah satu persil: panel **Informasi Objek** seharusnya menampilkan atribut persil.

Jika persil masih tidak bisa dipilih, periksa apakah data persil berhasil dimuat, apakah terdapat error API di Developer Tools (Network), dan apakah tombol digitasi **Edit** masih aktif.
