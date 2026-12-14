# StudioMusik — Website Booking Studio & Rental Alat Musik

Paket mandiri StudioMusik: website publik + dashboard admin dalam satu kesatuan.
Paket ini **tidak berisi file portofolio** dan tidak ada link balik ke
portofolio di dalamnya — paket ini berdiri sendiri, siap dikumpul ke kampus.

## Struktur

```
studio-musik/
├── index.html          Website publik: katalog, booking hitung harga live,
│                       lacak booking, harga & aturan, FAQ, live chat demo.
│                       Tombol "Masuk Admin" di header.
├── admin/
│   └── index.html      Dashboard admin: statistik, CRUD alat musik / member /
│                       studio / booking, dan editor "Tampilan & Konten
│                       Website" (nama studio, tagline, teks hero, kontak,
│                       nama + harga katalog). Tombol "Lihat Website".
├── api/
│   ├── koneksi.php         Koneksi PDO ke MySQL db_studio_musik (XAMPP)
│   ├── crud.php            Endpoint CRUD dasar (whitelist + prepared statement)
│   ├── db_studio_musik.sql Skema 4 tabel + data contoh, siap impor phpMyAdmin
│   └── README.md           Panduan menjalankan mode XAMPP
├── assets/             Favicon
├── favicon.svg
├── site.webmanifest
├── sitemap.xml
└── robots.txt
```

## Mode 1 — GitHub Pages (demo online)

File statis apa adanya: push folder ini ke repo GitHub, aktifkan
Settings → Pages → Deploy from a branch `main` / root.

Di mode ini:

- Booking adalah simulasi di browser, tidak tersimpan ke database.
- CRUD admin dan editor tampilan tersimpan di `localStorage` browser yang sama,
  jadi perubahan di admin langsung kelihatan di halaman utama browser itu
  (termasuk harga yang dipakai hitung booking).
- File PHP di `api/` tidak jalan di GitHub Pages — itu normal.

## Mode 2 — XAMPP localhost (CRUD MySQL beneran)

1. Nyalakan Apache + MySQL di XAMPP.
2. Salin folder ini ke `htdocs`, misalnya `htdocs/studio-musik/`.
3. Buka `http://localhost/phpmyadmin`, buat database `db_studio_musik`,
   lalu impor `api/db_studio_musik.sql`.
4. Sesuaikan user/password MySQL di `api/koneksi.php` bila perlu
   (bawaan XAMPP: user `root`, password kosong).
5. Buka `http://localhost/studio-musik/` untuk website dan
   `http://localhost/studio-musik/admin/` untuk dashboard admin.
   Endpoint CRUD tersedia di `api/crud.php` (lihat `api/README.md`).

## Catatan jujur

Semua harga, nama, dan data di paket ini adalah data contoh untuk demo/proyek
ujian. Nomor WhatsApp dan alamat yang tampil adalah contoh dan bisa diganti
lewat editor tampilan di dashboard admin.
