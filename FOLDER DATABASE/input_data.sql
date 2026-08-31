-- ============================================
-- DATA / INPUT DATABASE RAPOR
-- Jalankan setelah struktur_database.sql
-- ============================================

USE db_rapor;

INSERT INTO users (id, username, password, role, created_at) VALUES
(1, 'admin_utama', 'admin123', 'admin', '2026-08-19 14:17:14'),
(2, 'guru_ahmad', 'guru123', 'guru', '2026-08-19 14:17:14'),
(3, 'guru_siti', 'guru123', 'guru', '2026-08-19 14:17:14'),
(4, 'siswa_rezky', 'siswa123', 'siswa', '2026-08-19 14:17:14'),
(5, 'siswa_putri', 'siswa123', 'siswa', '2026-08-19 14:17:14'),
(6, 'siswa_fajar', 'siswa123', 'siswa', '2026-08-31 11:56:47'),
(7, 'siswa_nabila', 'siswa123', 'siswa', '2026-08-31 11:56:47'),
(8, 'siswa_dimas', 'siswa123', 'siswa', '2026-08-31 11:56:47'),
(9, 'guru_santasa', 'guru123', 'guru', '2026-08-19 14:17:14'),
(10, 'guru_santisi', 'guru123', 'guru', '2026-08-19 14:17:14'),
(11, 'guru_santusu', 'guru123', 'guru', '2026-08-19 14:17:14');

INSERT INTO guru (id, nip, nama, jenis_kelamin, user_id) VALUES
(1, '198507102010011002', 'Ahmad Ibrahim, S.Pd', 'L', 2),
(2, '874848348743874328', 'Siti Santisi, S.Pd', 'P', 3),
(3, '321507102010011004', 'Budi Santasa, S.Pd', 'L', 9),
(4, '723507102010011005', 'Budi Santisi, S.Pd', 'L', 10),
(5, '982507102010011006', 'Budi Santusu, S.Pd', 'L', 11);

INSERT INTO siswa (id, nis, nama, kelas, jenis_kelamin, user_id) VALUES
(1, '1023001', 'Rezky Pratama', 'X-RPL-1', 'L', 4),
(2, '1023002', 'Putri Maharani', 'X-RPL-1', 'P', 5),
(3, '1023003', 'Fajar Ramadhan', 'X-RPL-2', 'L', 6),
(4, '1023004', 'Nabila Syakieb', 'X-TKJ-1', 'P', 7),
(5, '1023005', 'Dimas Anggara', 'X-TKJ-2', 'L', 8);

INSERT INTO mapel (id, kode_mapel, nama_mapel, guru_id) VALUES
(1, 'OR-11', 'Pendidikan Jasmani', 1),
(2, 'PP-11', 'Pendidikan pancasila', 2),
(3, 'PK-11', 'Pendidikan koding', 3),
(4, 'PBA-11', 'Pendidikan batin dan agama', 4),
(5, 'PI-11', 'Pendidikan indonesia', 5);

INSERT INTO nilai_rapor
(id, siswa_id, mapel_id, nilai_kkm, nilai_pengetahuan, nilai_keterampilan, keterangan)
VALUES
(1, 4, 1, 85, 70, 95, 'buruk'),
(2, 4, 2, 85, 80, 96, 'baik'),
(3, 4, 3, 85, 89, 97, 'buruk'),
(4, 4, 4, 85, 87, 98, 'baik'),
(5, 4, 5, 85, 10, 90, 'baik');
