-- StudioMusik — skema database untuk XAMPP (MySQL/MariaDB)
-- Impor lewat phpMyAdmin: buat database db_studio_musik, lalu tab Import, pilih file ini.

CREATE DATABASE IF NOT EXISTS db_studio_musik
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_studio_musik;

CREATE TABLE IF NOT EXISTS alat_musik (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(150) NOT NULL,
  kategori VARCHAR(60) NOT NULL DEFAULT '',
  harga_per_hari INT UNSIGNED NOT NULL DEFAULT 0,
  stok INT UNSIGNED NOT NULL DEFAULT 0,
  kondisi ENUM('Baik','Perlu servis','Rusak') NOT NULL DEFAULT 'Baik',
  dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS member (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(150) NOT NULL,
  telepon VARCHAR(30) NOT NULL DEFAULT '',
  email VARCHAR(150) NOT NULL DEFAULT '',
  status ENUM('Aktif','Nonaktif') NOT NULL DEFAULT 'Aktif',
  bergabung DATE NULL,
  dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS studio (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(150) NOT NULL,
  kapasitas INT UNSIGNED NOT NULL DEFAULT 0,
  harga_per_jam INT UNSIGNED NOT NULL DEFAULT 0,
  fasilitas VARCHAR(255) NOT NULL DEFAULT '',
  status ENUM('Tersedia','Maintenance') NOT NULL DEFAULT 'Tersedia',
  dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS pengguna (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(60) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  peran ENUM('admin','kasir') NOT NULL DEFAULT 'kasir',
  wajib_ganti_password TINYINT(1) NOT NULL DEFAULT 1,
  aktif TINYINT(1) NOT NULL DEFAULT 1,
  dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS booking (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  kode VARCHAR(30) NOT NULL UNIQUE,
  member_id INT UNSIGNED NULL,
  nama_pemesan VARCHAR(150) NOT NULL DEFAULT '',
  hp VARCHAR(30) NOT NULL DEFAULT '',
  kode_member VARCHAR(60) NOT NULL DEFAULT '',
  item VARCHAR(150) NOT NULL,
  alat_tambahan VARCHAR(150) NOT NULL DEFAULT '',
  tanggal DATE NOT NULL,
  jam TIME NULL,
  durasi INT UNSIGNED NOT NULL DEFAULT 1,
  total INT UNSIGNED NOT NULL DEFAULT 0,
  dp INT UNSIGNED NOT NULL DEFAULT 0,
  pembayaran ENUM('Belum Bayar','DP','Lunas') NOT NULL DEFAULT 'Belum Bayar',
  metode ENUM('','Tunai','Transfer','QRIS') NOT NULL DEFAULT '',
  status ENUM('Menunggu Konfirmasi','Terkonfirmasi','Selesai','Ditolak','Kedaluwarsa','Batal')
    NOT NULL DEFAULT 'Menunggu Konfirmasi',
  dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_booking_member FOREIGN KEY (member_id)
    REFERENCES member(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Data contoh (boleh dihapus)
INSERT INTO alat_musik (nama, kategori, harga_per_hari, stok, kondisi) VALUES
  ('Gitar Akustik Yamaha F310', 'Gitar', 50000, 3, 'Baik'),
  ('Keyboard 61 Tuts', 'Keyboard', 75000, 2, 'Baik'),
  ('Drum Elektrik Alesis Nitro', 'Drum', 100000, 1, 'Perlu servis');

INSERT INTO member (nama, telepon, email, status, bergabung) VALUES
  ('Raka Pratama', '0812-3456-7890', 'raka@contoh.id', 'Aktif', '2026-09-12'),
  ('Sari Wulandari', '0813-9876-5432', 'sari@contoh.id', 'Aktif', '2026-10-03');

INSERT INTO studio (nama, kapasitas, harga_per_jam, fasilitas, status) VALUES
  ('Studio A — Band Lengkap', 6, 60000, 'Drum akustik, 2 ampli gitar, 1 ampli bass, mixer', 'Tersedia'),
  ('Studio B — Akustik & Vokal', 3, 40000, 'Piano akustik, mic kondenser, peredam suara', 'Tersedia');

-- Akun contoh (hash bcrypt dari password demo, BUKAN password asli).
-- admin / admin123  dan  kasir / kasir123 — login pertama WAJIB ganti password.
INSERT INTO pengguna (username, password_hash, peran, wajib_ganti_password) VALUES
  ('admin', '$2b$12$OXU2W9.l.YQxyqZGCFN6dOskgosFQV9.jC0jVK/cuoAQ/U3IeV0Uy', 'admin', 1),
  ('kasir', '$2b$12$GLqVlWfMNjfbRwEtbY0L9uNsIpUOIRS4sKKJYGEHGEcmce2eiAHPa', 'kasir', 1)
ON DUPLICATE KEY UPDATE username = username;

INSERT INTO booking (kode, member_id, nama_pemesan, hp, item, tanggal, jam, durasi, total, dp, pembayaran, metode, status) VALUES
  ('BK-20261214-AA01', 1, 'Raka Pratama', '081234567890', 'Studio A — Band Lengkap', '2026-12-15', '19:00:00', 2, 120000, 60000, 'DP', 'Transfer', 'Terkonfirmasi'),
  ('BK-20261214-BB02', 2, 'Sari Wulandari', '081398765432', 'Gitar Akustik', '2026-12-16', NULL, 1, 50000, 25000, 'Belum Bayar', '', 'Menunggu Konfirmasi');
