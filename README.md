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
│   └── index.html      Dashboard admin/kasir (wajib login): statistik, CRUD
│                       alat musik / member / studio / booking, catat DP,
│                       konfirmasi/tolak booking, dan editor "Tampilan &
│                       Konten Website" (khusus admin). Tombol "Lihat Website"
│                       dan "Keluar".
├── api/
│   ├── koneksi.php         Koneksi PDO ke MySQL db_studio_musik (XAMPP)
│   ├── login.php           Login admin/kasir (session + hash password)
│   ├── crud.php            Endpoint CRUD (whitelist + prepared statement + guard sesi)
│   ├── db_studio_musik.sql Skema 5 tabel (termasuk pengguna) + data contoh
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

- Publik bisa lihat katalog dan booking tanpa login (tamu: nama + nomor HP,
  kode member opsional). Booking masuk status **Menunggu Konfirmasi**,
  mengunci slot (anti double booking), kode `BK-YYYYMMDD-XXXX`, pending
  kedaluwarsa 24 jam, maks 1 pending per nomor HP. Total = durasi × harga
  studio + alat tambahan flat.
- Dashboard admin **wajib login**. Akun demo (bukan password asli):
  `admin` / `admin123` (full) dan `kasir` / `kasir123` (terbatas: tidak bisa
  hapus alat/member/studio, tidak bisa edit tampilan). Login demo jalan di
  browser (`sessionStorage`); data di `localStorage` browser yang sama,
  jadi booking dari halaman depan langsung tampil di admin, dan admin/kasir
  mencatat DP (Tunai/Transfer/QRIS) dulu sebelum bisa mengonfirmasi.
  Pembayaran: Belum Bayar / DP / Lunas.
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
