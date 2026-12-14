# Dashboard Admin StudioMusik — jalan di XAMPP

Dashboard admin (`admin/index.html`) sekarang **mode demo**: login demo dan
data contoh jalan di browser (sessionStorage + localStorage), belum
terhubung MySQL. Folder `api/` ini jembatan versi benerannya, termasuk
login server-side. Folder `api/` ini
adalah jembatan ke database tugas CRUD kamu: XAMPP + phpMyAdmin + MySQL/MariaDB
`db_studio_musik`.

> File PHP **tidak jalan di GitHub Pages** — itu normal, GitHub Pages hanya
> menyajikan file statis. PHP jalan di laptop kamu lewat XAMPP.

## Cara jalan di laptop (XAMPP)

1. Buka XAMPP Control Panel, **Start** Apache dan MySQL.
2. Salin folder proyek ini (yang berisi `index.html`, `admin/`, dan `api/`)
   ke `C:\xampp\htdocs\studio-musik\`.
3. Buka `http://localhost/phpmyadmin`, buat database **`db_studio_musik`**,
   lalu tab **Import** → pilih `api/db_studio_musik.sql` → Go.
   (File SQL-nya juga sudah membuat database-nya sendiri kalau belum ada.)
4. Cek `api/koneksi.php`: sesuaikan `$DB_USER` / `$DB_PASS` dengan MySQL kamu
   (default XAMPP biasanya user `root`, password kosong).
   **Jangan commit password asli ke GitHub.**
5. Buka dashboard: `http://localhost/studio-musik/admin/`
6. Login contoh (dari SQL, hash bcrypt, **bukan password asli**):
   `admin` / `admin123` dan `kasir` / `kasir123`.
   Login pertama **wajib ganti password** (`wajib_ganti_password = 1`,
   ganti lewat `POST api/login.php?aksi=ganti-password`).
7. Tes API-nya langsung di browser:
   `http://localhost/studio-musik/api/crud.php?tabel=alat_musik`
   Kalau muncul JSON berisi data alat, koneksi database sudah jalan.

## Endpoint CRUD (`api/crud.php`)

| Method | URL | Fungsi |
|---|---|---|
| GET | `api/crud.php?tabel=alat_musik` | Daftar semua |
| GET | `api/crud.php?tabel=member&id=1` | Satu baris |
| POST | `api/crud.php?tabel=studio` | Tambah (body JSON) |
| PUT | `api/crud.php?tabel=booking&id=1` | Ubah (body JSON) |
| DELETE | `api/crud.php?tabel=alat_musik&id=1` | Hapus |

Tabel yang tersedia: `alat_musik`, `member`, `studio`, `booking`
(`pengguna` hanya lewat `api/login.php`, tidak dibuka di CRUD).
Status booking: `Menunggu Konfirmasi`, `Terkonfirmasi`, `Selesai`,
`Ditolak`, `Kedaluwarsa`, `Batal`. Pembayaran: `Belum Bayar`, `DP`, `Lunas`
via `Tunai` / `Transfer` / `QRIS`. DP wajib dicatat sebelum konfirmasi.

## Login (`api/login.php`)

| Method | URL | Fungsi |
|---|---|---|
| POST | `api/login.php` body `{"username":"admin","password":"..."}` | Masuk, membuat session PHP |
| GET | `api/login.php?aksi=saya` | Cek sesi + peran |
| POST | `api/login.php?aksi=ganti-password` body `{"password_baru":"..."}` | Ganti password |
| POST | `api/login.php?aksi=keluar` | Keluar |

Peran: **admin** full (CRUD, hapus, tampilan/konten, laporan);
**kasir** terbatas (tidak bisa DELETE `alat_musik` / `member` / `studio` —
dijaga di `api/crud.php`). Tulis/hapus tanpa login ditolak 401.

## Langkah berikutnya (belum dikerjakan)

- Sambungkan `admin/index.html` ke `api/crud.php` pakai `fetch()`
  (ganti localStorage), supaya CRUD di dashboard benar-benar menulis ke MySQL.
- Sambungkan form login + booking halaman depan ke `api/login.php` dan
  endpoint booking, termasuk cek bentrok slot dan kedaluwarsa 24 jam
  di server (di demo statis aturan itu jalan di browser).
