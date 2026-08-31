-- ============================================
-- STRUKTUR DATABASE RAPOR
-- Rekonstruksi dari file .frm / .ibd
-- MariaDB / MySQL
-- ============================================

CREATE DATABASE IF NOT EXISTS db_rapor
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE db_rapor;

DROP TABLE IF EXISTS nilai_rapor;
DROP TABLE IF EXISTS mapel;
DROP TABLE IF EXISTS siswa;
DROP TABLE IF EXISTS guru;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT(11) NOT NULL AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'guru', 'siswa') NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci;

CREATE TABLE guru (
    id INT(11) NOT NULL AUTO_INCREMENT,
    nip VARCHAR(20) NOT NULL,
    nama VARCHAR(100) NOT NULL,
    jenis_kelamin ENUM('L', 'P') NOT NULL,
    user_id INT(11) DEFAULT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci;

CREATE TABLE siswa (
    id INT(11) NOT NULL AUTO_INCREMENT,
    nis VARCHAR(10) NOT NULL,
    nama VARCHAR(100) NOT NULL,
    kelas VARCHAR(10) NOT NULL,
    jenis_kelamin ENUM('L', 'P') NOT NULL,
    user_id INT(11) DEFAULT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci;

CREATE TABLE mapel (
    id INT(11) NOT NULL AUTO_INCREMENT,
    kode_mapel VARCHAR(10) NOT NULL,
    nama_mapel VARCHAR(100) NOT NULL,
    guru_id INT(11) DEFAULT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci;

CREATE TABLE nilai_rapor (
    id INT(11) NOT NULL AUTO_INCREMENT,
    siswa_id INT(11) DEFAULT NULL,
    mapel_id INT(11) DEFAULT NULL,
    nilai_kkm INT(11) DEFAULT NULL,
    nilai_pengetahuan INT(11) DEFAULT NULL,
    nilai_keterampilan INT(11) DEFAULT NULL,
    keterangan VARCHAR(50) DEFAULT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci;
