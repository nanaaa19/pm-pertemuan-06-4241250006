# Wisata Akhir Pekan

Aplikasi Flutter untuk menjelajahi enam rekomendasi destinasi wisata di Sumatera Utara. Tugas ini berfokus pada layout responsif dan navigasi menggunakan `go_router`.

## Fitur

- Daftar destinasi dalam grid responsif: 2 kolom untuk lebar di bawah 600 dp, 3 kolom di bawah 900 dp, dan 4 kolom untuk ukuran yang lebih besar.
- Navigasi bawah pada lebar layar di bawah 840 dp dan `NavigationRail` mulai 840 dp.
- Detail destinasi dengan tata letak bertumpuk pada lebar di bawah 700 dp dan dua panel berdampingan mulai 700 dp.
- Rute tidak dikenal dan ID destinasi yang tidak ditemukan menampilkan halaman 404.
- Layout diuji pada lebar 360–1280 dp untuk memastikan tidak terjadi overflow.

## Alasan desain responsif

| Area | Perilaku | Alasan |
| --- | --- | --- |
| Grid destinasi | 2 kolom di bawah 600 dp, 3 kolom di bawah 900 dp, selain itu 4 kolom | `LayoutBuilder` memakai lebar konten yang tersedia agar kartu tetap terbaca dan ruang layar yang lebih luas dimanfaatkan. |
| Navigasi | `NavigationBar` di bawah 840 dp, `NavigationRail` mulai 840 dp | Navigasi bawah lebih mudah dijangkau di layar sempit; rail memanfaatkan ruang horizontal pada layar lebar. |
| Detail | Ditumpuk di bawah 700 dp, hero di atas dua panel mulai 700 dp | Deskripsi dan tips tetap nyaman dibaca di ponsel, sementara layar lebar dapat menampilkan keduanya berdampingan. |
| Pengujian | Lebar 360–1280 dp, termasuk tepat di sekitar breakpoint | Memeriksa batas ponsel hingga desktop dan mengurangi risiko overflow saat layout berpindah ukuran. |

## Tangkapan layar

Empat tangkapan layar berikut menunjukkan daftar pada desktop dan ponsel, detail destinasi, serta halaman Tentang.

### Daftar destinasi — desktop

![Daftar destinasi pada desktop](screenshots/01-destinations-desktop.jpeg)

### Daftar destinasi — ponsel

![Daftar destinasi pada ponsel](screenshots/02-destinations-mobile.png)

### Detail Danau Toba — desktop

![Detail Danau Toba pada desktop](screenshots/03-detail-desktop.png)

### Tentang

![Halaman Tentang](screenshots/04-about.jpeg)

## Menjalankan aplikasi

Pastikan Flutter SDK tersedia, lalu jalankan:

```bash
flutter pub get
flutter run -d chrome
```

## Rute

| Rute | Halaman |
| --- | --- |
| `/` | Daftar destinasi |
| `/destinasi/:id` | Detail destinasi |
| `/tentang` | Informasi aplikasi dan pembuat |

## Pembuat

**Ananda Syafika** · NIM 4241250006
