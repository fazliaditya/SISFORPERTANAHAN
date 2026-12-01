# Revisi tampilan dan ekspor Terraloka — 1 Desember 2026

## Perbaikan

1. **Basemap:** ArcGIS World Imagery memakai tile asli maksimum zoom 17, dan Leaflet memperbesar gambar untuk zoom hingga 22. Tile OpenStreetMap maksimum zoom asli 19 lalu diperbesar sampai zoom 22. Tujuannya mencegah permintaan tile satelit tingkat tinggi yang menampilkan pesan *Map data not yet available*. Gambar dapat terlihat lebih buram setelah zoom 17; ini keterbatasan resolusi citra sumber, bukan hilangnya data persil.
2. **Panel layer:** daftar berbasis teks tanpa swatch warna, tanpa garis pemisah dan tanpa kartu per layer. Ada pencarian layer, tampilkan/sembunyikan semua, detail kategori, jumlah objek, geometri, WGS 84, opasitas tampilan, fokus lokasi, menu unduh, dan hapus layer sesuai izin akun.
3. **Format ekspor analisis:** GeoJSON, Shapefile ZIP, XLSX, dan CSV; nama berkas dapat diubah. GeoJSON dan Shapefile menyimpan geometri, CSV dan XLSX berisi atribut.
4. **Istilah antarmuka:** menghilangkan tanda pisah dalam nama layer, serta tanda kurung pada label nomor hak, nomor bidang, opsi kategori luasan, dan teks formulir. Nama kolom asli `NO_HM` dan `NO_NIB` pada data tetap dipertahankan agar kompatibel dengan database.
5. **Edit nomor:** kolom kosong ditampilkan sebagai input kosong dengan placeholder, bukan dimasukkan sebagai teks literal.

## Cara memasang

Ekstrak ZIP, buka PowerShell di folder proyek, jalankan `docker compose up --build -d`, lalu buka http://localhost:5173 dan tekan `Ctrl + Shift + R`. Tidak perlu menghapus volume/database lama.

## Catatan

Perubahan tile menggunakan pembesaran gambar pada tingkat zoom tinggi, bukan menambah resolusi citra asli. Tes sintaks dan ekspor dilakukan tanpa database PostGIS aktif; uji data penuh tetap dilakukan setelah build pada Docker pengguna.
