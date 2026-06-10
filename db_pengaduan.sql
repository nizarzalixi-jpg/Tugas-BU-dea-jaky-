-- ============================================================
-- DATABASE: db_pengaduan_jaki
-- Aplikasi Pengaduan Sarana Sekolah
-- UKK RPL 2025/2026 - Jaki
-- ============================================================

CREATE DATABASE IF NOT EXISTS db_pengaduan_jaki
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE db_pengaduan_jaki;

-- TABEL ADMIN
CREATE TABLE IF NOT EXISTS admin (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  username  VARCHAR(50) NOT NULL UNIQUE,
  password  VARCHAR(255) NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- TABEL SISWA
CREATE TABLE IF NOT EXISTS siswa (
  nis       INT(10) PRIMARY KEY,
  nama      VARCHAR(100) NOT NULL,
  kelas     VARCHAR(10) NOT NULL,
  password  VARCHAR(255) NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- TABEL KATEGORI
CREATE TABLE IF NOT EXISTS kategori (
  id_kategori   INT(5) AUTO_INCREMENT PRIMARY KEY,
  ket_kategori  VARCHAR(30) NOT NULL,
  created_at    DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- TABEL ASPIRASI
CREATE TABLE IF NOT EXISTS aspirasi (
  id_aspirasi   INT(5) AUTO_INCREMENT PRIMARY KEY,
  nis           INT(10) NOT NULL,
  id_kategori   INT(5) NOT NULL,
  lokasi        VARCHAR(50),
  ket           VARCHAR(255),
  foto          VARCHAR(255) DEFAULT NULL,
  status        ENUM('Menunggu','Proses','Selesai') DEFAULT 'Menunggu',
  feedback      TEXT,
  created_at    DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_aspirasi_siswa    FOREIGN KEY (nis)         REFERENCES siswa(nis)            ON DELETE CASCADE,
  CONSTRAINT fk_aspirasi_kategori FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- SEED KATEGORI
INSERT INTO kategori (ket_kategori) VALUES
  ('Sarana Kelas'),
  ('Prasarana Gedung'),
  ('Kebersihan'),
  ('Keamanan'),
  ('Fasilitas Toilet'),
  ('Lainnya');
