-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 16 Des 2026 pada 16.25
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `akademik_didiansyah`
--
CREATE DATABASE IF NOT EXISTS `akademik_didiansyah` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `akademik_didiansyah`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` varchar(10) NOT NULL,
  `nama` varchar(20) DEFAULT NULL,
  `alamat` varchar(15) DEFAULT NULL,
  `jurusan` varchar(15) DEFAULT NULL,
  `ttl` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama`, `alamat`, `jurusan`, `ttl`) VALUES
('246250018', 'Didiansyah', 'Bima', 'Informatika', NULL),
('246250019', 'Ansyah', 'Palu', '2006-08-17', '0000-00-00'),
('246250020', 'Putra', 'Makassar', '2006-08-18', '0000-00-00'),
('246250021', 'Dian', 'Mamuju', '2006-08-19', '0000-00-00'),
('246250022', 'Didi', 'Morowali', '2006-08-20', '0000-00-00'),
('246250023', 'Yayat', 'Gorontalo', '2006-08-21', '0000-00-00'),
('246250024', 'Danda', 'Aceh', '2006-08-22', '0000-00-00'),
('246250025', 'Dayat', 'Jepang', '2006-08-23', '0000-00-00'),
('246250026', 'Aloy', 'Rusia', '2006-08-24', '0000-00-00'),
('246250027', 'Trex', 'Kalimantan', '2006-08-25', '0000-00-00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `matakuliah`
--

CREATE TABLE `matakuliah` (
  `kode_matkul` varchar(20) NOT NULL,
  `nama_matakuliah` varchar(20) DEFAULT NULL,
  `sks` varchar(10) DEFAULT NULL,
  `semester` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `matakuliah`
--

INSERT INTO `matakuliah` (`kode_matkul`, `nama_matakuliah`, `sks`, `semester`) VALUES
('2001', 'Matematika', '2', '1'),
('2002', 'Algoritma', '3', '2'),
('2003', 'Bahasa arab', '4', '3'),
('2004', 'Olahraga', '5', '4'),
('2005', 'Kewarganegaraan', '6', '5');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`);

--
-- Indeks untuk tabel `matakuliah`
--
ALTER TABLE `matakuliah`
  ADD PRIMARY KEY (`kode_matkul`);
--
-- Database: `hotel_didiansyahsaputra_246250018`
--
CREATE DATABASE IF NOT EXISTS `hotel_didiansyahsaputra_246250018` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `hotel_didiansyahsaputra_246250018`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kamar`
--

CREATE TABLE `kamar` (
  `id_kamar` int(11) NOT NULL,
  `tipe_kamar` varchar(30) NOT NULL,
  `harga_per_malam` decimal(10,2) NOT NULL,
  `status_kamar` enum('Tersedia','Dipesan') DEFAULT 'Tersedia'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kamar`
--

INSERT INTO `kamar` (`id_kamar`, `tipe_kamar`, `harga_per_malam`, `status_kamar`) VALUES
(1, 'Deluxe', 500000.00, 'Dipesan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `log_reservasi`
--

CREATE TABLE `log_reservasi` (
  `id_log` int(11) NOT NULL,
  `id_tamu` int(11) DEFAULT NULL,
  `id_kamar` int(11) DEFAULT NULL,
  `waktu` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `log_reservasi`
--

INSERT INTO `log_reservasi` (`id_log`, `id_tamu`, `id_kamar`, `waktu`) VALUES
(1, 1, 1, '2025-11-05 12:14:47');

-- --------------------------------------------------------

--
-- Struktur dari tabel `reservasi`
--

CREATE TABLE `reservasi` (
  `id_reservasi` int(11) NOT NULL,
  `id_tamu` int(11) NOT NULL,
  `id_kamar` int(11) NOT NULL,
  `tanggal_checkin` date NOT NULL,
  `tanggal_checkout` date NOT NULL,
  `total_harga` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `reservasi`
--

INSERT INTO `reservasi` (`id_reservasi`, `id_tamu`, `id_kamar`, `tanggal_checkin`, `tanggal_checkout`, `total_harga`) VALUES
(1, 1, 1, '2025-11-06', '2025-11-08', 1000000.00);

--
-- Trigger `reservasi`
--
DELIMITER $$
CREATE TRIGGER `after_insert_reservasi` AFTER INSERT ON `reservasi` FOR EACH ROW BEGIN
  INSERT INTO Log_Reservasi (id_tamu, id_kamar) VALUES (NEW.id_tamu, NEW.id_kamar);
  UPDATE Kamar SET status_kamar = 'Dipesan' WHERE id_kamar = NEW.id_kamar;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tamu`
--

CREATE TABLE `tamu` (
  `id_tamu` int(11) NOT NULL,
  `nama_tamu` varchar(50) NOT NULL,
  `no_telepon` varchar(20) DEFAULT NULL,
  `alamat` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tamu`
--

INSERT INTO `tamu` (`id_tamu`, `nama_tamu`, `no_telepon`, `alamat`) VALUES
(1, 'Ghina Raudhatul Janna', '08123456789', 'Bandung');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `kamar`
--
ALTER TABLE `kamar`
  ADD PRIMARY KEY (`id_kamar`);

--
-- Indeks untuk tabel `log_reservasi`
--
ALTER TABLE `log_reservasi`
  ADD PRIMARY KEY (`id_log`);

--
-- Indeks untuk tabel `reservasi`
--
ALTER TABLE `reservasi`
  ADD PRIMARY KEY (`id_reservasi`),
  ADD KEY `id_tamu` (`id_tamu`),
  ADD KEY `id_kamar` (`id_kamar`);

--
-- Indeks untuk tabel `tamu`
--
ALTER TABLE `tamu`
  ADD PRIMARY KEY (`id_tamu`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `kamar`
--
ALTER TABLE `kamar`
  MODIFY `id_kamar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `log_reservasi`
--
ALTER TABLE `log_reservasi`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `reservasi`
--
ALTER TABLE `reservasi`
  MODIFY `id_reservasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `tamu`
--
ALTER TABLE `tamu`
  MODIFY `id_tamu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `reservasi`
--
ALTER TABLE `reservasi`
  ADD CONSTRAINT `reservasi_ibfk_1` FOREIGN KEY (`id_tamu`) REFERENCES `tamu` (`id_tamu`),
  ADD CONSTRAINT `reservasi_ibfk_2` FOREIGN KEY (`id_kamar`) REFERENCES `kamar` (`id_kamar`);
--
-- Database: `levelup_market`
--
CREATE DATABASE IF NOT EXISTS `levelup_market` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `levelup_market`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '2026_01_01_000001_create_products_table', 1),
(3, '2026_01_01_000002_create_orders_table', 1),
(4, '2026_01_01_000003_create_security_logs_table', 1),
(5, '2026_11_21_153040_add_payment_fields_to_orders_table', 2),
(6, '2026_11_21_163829_add_payment_fields_to_orders_table', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'menunggu_verifikasi',
  `reference` varchar(30) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `payment_status` varchar(255) NOT NULL DEFAULT 'belum_dibayar',
  `payment_reference` varchar(255) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `product_id`, `amount`, `status`, `reference`, `created_at`, `updated_at`, `payment_method`, `payment_status`, `payment_reference`, `paid_at`) VALUES
(1, 1, 1, 750000.00, 'menunggu_verifikasi', 'LU-6VPZ985SDA', '2026-11-18 22:07:47', '2026-11-18 22:07:47', NULL, 'belum_dibayar', NULL, NULL),
(2, 1, 1, 750000.00, 'menunggu_verifikasi', 'LU-DKDBM4A9TF', '2026-11-18 22:08:10', '2026-11-18 22:08:10', NULL, 'belum_dibayar', NULL, NULL),
(3, 1, 1, 750000.00, 'menunggu_verifikasi', 'LU-HAT5OLC8MK', '2026-11-21 08:47:37', '2026-11-21 08:47:37', NULL, 'belum_dibayar', NULL, NULL),
(4, 1, 1, 750000.00, 'menunggu_verifikasi', 'LU-K2ESIOQAEA', '2026-11-24 05:43:02', '2026-11-25 22:27:12', 'e_wallet', 'berhasil', 'PAY-7FNYUH4ZRJ', '2026-11-25 22:27:12'),
(5, 3, 3, 3500000.00, 'menunggu_verifikasi', 'LU-QHUBYGIGYV', '2026-11-24 08:11:23', '2026-11-24 08:13:10', 'qris', 'berhasil', 'PAY-7S0TZG2BVU', '2026-11-24 08:13:10'),
(6, 3, 2, 150000.00, 'menunggu_verifikasi', 'LU-X0USM2PCBP', '2026-11-24 08:11:40', '2026-11-24 08:13:27', 'e_wallet', 'berhasil', 'PAY-4BPVE7CRGY', '2026-11-24 08:13:27'),
(7, 3, 5, 5750000.00, 'menunggu_verifikasi', 'LU-OGUUB2O78E', '2026-12-10 12:25:53', '2026-12-10 12:26:02', 'e_wallet', 'berhasil', 'PAY-SBN3J2EAEQ', '2026-12-10 12:26:02'),
(8, 3, 2, 150000.00, 'menunggu_verifikasi', 'LU-BOJCOIHBCE', '2026-12-15 14:22:57', '2026-12-15 14:23:53', 'e_wallet', 'berhasil', 'PAY-SEMXTDCYAR', '2026-12-15 14:23:53');

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `game` varchar(80) NOT NULL,
  `title` varchar(120) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `rank_label` varchar(80) DEFAULT NULL,
  `private_notes` longtext DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `user_id`, `game`, `title`, `description`, `price`, `rank_label`, `private_notes`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 2, 'Mobile Legends', 'Akun Mythic - Koleksi Hero', 'Listing contoh untuk demonstrasi marketplace.', 750000.00, 'Mythic', NULL, 1, '2026-11-07 21:04:05', '2026-11-07 21:04:05'),
(2, 1, 'Mobile legends', 'Akun mobile legends epic banyak skin', 'Akun Mobile Legends dengan banyak hero dan skin. Cocok untuk pemain yang ingin melanjutkan permainan dengan koleksi hero yang beragam', 150000.00, 'Epic/45', 'eyJpdiI6IjBLSVRYYUViYktOb1dFTW5SVmtRamc9PSIsInZhbHVlIjoiYlcxY3VScU1aUkdmZFUxeTROd0R0NVJlWVZ2S0o1TmVLaHZ1WTlwRWNoSHp1aUxhMmQyN3M5NG9PL0FtdTJTTjRleUx0THYyTlBJTXNwN3piY293YXYxZ1lMb3d5MTRqZzVpNUh5d3ZjOU9MbzlXVWpucFlpcWJpekkrQ1pSQkRMVk1hdEFJWkxCZ00zeTd2NzYyMkJ0Qm5wYW1QSGNyZVBDT1RyZ2x6VmRDMTdYTVNSSkxHWllqUTJRQU1NZm9iSGtURG9sRENuUTgxc2QvcHh3emhXMjBKWm1oOFVzbHpWOEpjTjYvTk5YMD0iLCJtYWMiOiJjZjc1YmM2YTU3MmY1MTcxNzVmZWIxYjhkYWYzNjg1ZWQwOGI2Y2EyZWMyNTc1ZmMxNmU4MWI3YThiMjc2MjVhIiwidGFnIjoiIn0=', 1, '2026-11-11 21:48:50', '2026-11-11 21:48:50'),
(3, 1, 'Mobile legends', 'AKUN MOBILE LEGENDS SULTAN – MYTHICAL IMMORTAL 450 SKIN', 'Dijual akun Mobile Legends kategori Sultan dengan koleksi skin premium yang sangat banyak. Memiliki 128 hero, total 450 skin, 35 skin Collector, 8 skin Legend, dan 120 skin Epic. Rank tertinggi Mythical Immortal. Cocok untuk kolektor dan pemain kompetitif', 3500000.00, 'Mythical Immortal/125', 'eyJpdiI6Im01NXdhMThGYzVHbHNJVm5ud0NYNWc9PSIsInZhbHVlIjoiaTVPT0F6ZUxlY2VEZWFoZlNwYWxUdXhxSVVadjdlQWJkZU9nUVErQmc0UFpreHgrbHBsekpXZ295cE9ZQ0ZTa3RqQnczVDZUaVhJRm5CYWhlb0lhWUN4T2FnTGErS3RSTTFFU2lyTTFuTDA0Q3pkRW1KMVBwaStQc2trWlNncDI1U2lub2RPcmNVN0RwU2cwK2lrZmw0OGtRUDNtS0NyeWZNblZ0Tmk2SStCK2tTWnU2R2VlTkJLV0RMR2VqK1JkIiwibWFjIjoiYmFlYmMyZmRlNjRhYmU1N2QxYzJkMTBjMTE2ZTU0NDg1ZGY1Yjc2NGQ4Zjg0Nzg4MjMzNzMzYTlhNWYzYzM3YSIsInRhZyI6IiJ9', 1, '2026-11-11 21:54:27', '2026-11-11 21:54:27'),
(4, 1, 'Mobile legends', 'AKUN ML SULTAN FULL SKIN LEGEND + COLLECTOR', 'Akun Mobile Legends koleksi premium dengan 320 skin, 6 skin Legend, 18 skin Collector, dan 128 hero. Memiliki banyak skin langka dan koleksi eksklusif.', 8500000.00, 'Mythical Glory / Level 150', 'eyJpdiI6Iklud055SmIrQjJOSTdDK0t5K2ttemc9PSIsInZhbHVlIjoieEZRRENNUWVJNmxrcmJIVWozNTNkaTN1bDRyOVZaVTR6OTJXWEw5QVp2Z0k0WEVONmJ3RkRBU1J0Q0Z6SmUwYmxyS2RuN2ZJM1hpQTJiamRrMWw4cG85dWpXYUgrc1JNY0tsQnNXeWVBVXAxSmxpT2ZDZEx2a3BBTFB1L0RjUDExWUFDVVY2Y0RVNHpoOWVmczBNT04vUDh5czJlNWlPK01DdUdDTTNabVdYU0tHeWRoVVh5a1lsYTAwa252YWxBIiwibWFjIjoiZTJmNjkzM2NiNGQxZmI1YmFkY2IwOGI1YjNkNjQ4MDJlNzUzN2VjYjMxOGNhMTViN2I4MWJjZjU3YjJmYmNiYSIsInRhZyI6IiJ9', 1, '2026-12-04 04:49:54', '2026-12-04 04:49:54'),
(5, 1, 'Mobile legends', 'AKUN ML FULL EPIC 260 SKIN', 'Akun dengan 125 hero dan 260 skin. Memiliki koleksi Epic, Collector, serta beberapa skin Legend. Cocok untuk kolektor skin.', 5750000.00, 'Mythical Honor / Level 135', 'eyJpdiI6Ind0TVhaTUVweWhVL2gwaG5kMGlSa0E9PSIsInZhbHVlIjoiSFNVNHl2SnVBaTBtZW9kcmlNQ3o4dU5tY3ZWc0NNeWtSYmU4aUpyVlJmSE05VzNGM21HMkxkeW9tM25MK1Z2ZVJOeGhGTm55dzBWMDlxVFAxUFJyS3VNYTZaSHZlNVFGcEsvOStIUkx0SCtrT0ZVTjZUMFNkN1pWeDZLajdEMisiLCJtYWMiOiIyZjc4MzA0Yzg0OTQ0MzI4NTdiMDY5MjU2N2Y0MmQ4YzU0OGVhZWM0NzI5OTQ4ZTY2YzA1ZDNiOTEyNzg2NWZkIiwidGFnIjoiIn0=', 1, '2026-12-04 04:51:54', '2026-12-04 04:51:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `security_logs`
--

CREATE TABLE `security_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(80) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `details` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `security_logs`
--

INSERT INTO `security_logs` (`id`, `user_id`, `event`, `ip_address`, `details`, `created_at`, `updated_at`) VALUES
(1, 1, 'login', '127.0.0.1', 'eyJpdiI6IjluYWo4YXRNZEFaM3dVTldWQitVUnc9PSIsInZhbHVlIjoiNEtiditGNXVZZEJ1My9rMHc5Z1NLZz09IiwibWFjIjoiZTBhNGRiYTAyOTkwZDliMmRlM2U0MjZkMWU3ZWViNTQwNWYyMWE2Y2MxYmJiNGNmYTY1ZjY4MzQ3OWFlZGYwYSIsInRhZyI6IiJ9', '2026-11-07 21:25:40', '2026-11-07 21:25:40'),
(2, 1, 'login', '127.0.0.1', 'eyJpdiI6Ilk5TEwrYmJpYitHd1E5RHQ2VUhUVGc9PSIsInZhbHVlIjoiOGVOWjRHVjd4QUthSVBRZ2wyUzlGZz09IiwibWFjIjoiZmIzYWQ1ZjNkYmFlMzI0MTUyOWMzZWY3YTQyMTQ1M2Y3NzE4ZjFhNWIwYjdjNjExMWNlNWUxOTM0M2VhZGU3OSIsInRhZyI6IiJ9', '2026-11-10 05:03:00', '2026-11-10 05:03:00'),
(3, 1, 'login', '127.0.0.1', 'eyJpdiI6ImNucWhCUWxkTUNPbjJWYmZPek9Ia2c9PSIsInZhbHVlIjoiNTZLRjV2T0p2OFZTalBQaFVjN0ExUT09IiwibWFjIjoiNzAxMDZjMmY2MjM2YTUzZjgyNjAwNmU0OTM3ZDhhYjFkN2U0Njk2YjNlNjkxNzBmN2Y0ZDM4YTM1ZDA4YzMzMyIsInRhZyI6IiJ9', '2026-11-10 05:04:08', '2026-11-10 05:04:08'),
(4, 1, 'login', '127.0.0.1', 'eyJpdiI6ImlEdWhVQ09yaklIWktReWpyWVJQdmc9PSIsInZhbHVlIjoiM0MyM24yOS96azRyaTd1Nkd1M1h2Zz09IiwibWFjIjoiNTZlZjA1MGNlNmU2NDZjYWFiMzUxZDhlODk0ZDRhYWUyYjNmNzNjYTcwZjUzZjBjODQ5NDQ5ZGM3NzQwMjg0MCIsInRhZyI6IiJ9', '2026-11-10 05:16:11', '2026-11-10 05:16:11'),
(5, 1, 'login', '127.0.0.1', 'eyJpdiI6Ild4ZjREVDI5cU1Tbnl1Qml1ZTNldHc9PSIsInZhbHVlIjoiWWFHNmFZOEhrblFuclFoMFA0QzZQdz09IiwibWFjIjoiNjk5ZjViOTJkYjVkNWVmZjkzNDE4ZDgwMWYxNmU0YzMxYzNjODdkYzE0M2M2ZGUzZDRmNjA5ODVlMDUyYmUyMCIsInRhZyI6IiJ9', '2026-11-10 05:19:17', '2026-11-10 05:19:17'),
(6, 2, 'login', '127.0.0.1', 'eyJpdiI6InJVL0k4SUZzUDE0a1lEanZkanpsR3c9PSIsInZhbHVlIjoiRGNpQWxHL2lUR0V6aWdOa2Jic2ZnUT09IiwibWFjIjoiMjJhMzJhMDE2YzU5ODkxNmQ2OTFlODAyNjAxYTY2MjFjZWZmOGIxNzc5N2I2NDFhZWJlNmU2YzY4ODAxNGZiNCIsInRhZyI6IiJ9', '2026-11-11 09:36:31', '2026-11-11 09:36:31'),
(7, 1, 'login', '127.0.0.1', 'eyJpdiI6Ink0eGhaQXV2ZWtERWFVN29vR1dDUGc9PSIsInZhbHVlIjoiQzkzMFNEc1RETnRiZTZ0WlVZRHE2Zz09IiwibWFjIjoiMzU2MjQ4MjA0MGM3ZDA0YzJhY2YyOTIzZGVmNDMwZTA0MzZhMWVjMGNkNjY3YzFjNTdkNTkzZDA0MzQxMmYwMCIsInRhZyI6IiJ9', '2026-11-11 09:37:51', '2026-11-11 09:37:51'),
(8, 1, 'login', '127.0.0.1', 'eyJpdiI6IlQ0bUJ4Skc0S1UrQUlnWStsTWxOd3c9PSIsInZhbHVlIjoiQ1JkVi9OS3AySm1YYWdBTUtkMnJDZz09IiwibWFjIjoiZmQxMTI5YmUwNGRhOWJiMWQ5ZTJhN2Q4MmRmZDY3ZTM5MTk2NThlZGRlMzY2ZWFiNTJjOTdmY2Q3YjQzNWYxOCIsInRhZyI6IiJ9', '2026-11-11 21:32:43', '2026-11-11 21:32:43'),
(9, 1, 'product_created', '127.0.0.1', 'eyJpdiI6IjhRM2hBcktNZDY3Uk9TT29oUkdlL2c9PSIsInZhbHVlIjoicHcyZ1VuZEsraGgzQUdvT28xOExxN2xIKyt5aFJyclM1eGtEOUM4Q0pNVT0iLCJtYWMiOiJlZDU2YWU2Mjc2Y2FhYmZjNTliNGYwNzQ3NmE5OWUxNTZiYzFmNGY3NWRlMGViMWQwNTAwOGI1YzQwMDJmZGI4IiwidGFnIjoiIn0=', '2026-11-11 21:48:50', '2026-11-11 21:48:50'),
(10, 1, 'product_created', '127.0.0.1', 'eyJpdiI6ImprZWNGNHlIQjk0aVpXc2paUUxzclE9PSIsInZhbHVlIjoid3pFY1JDWWY1RFVzYWxYb2ZiSXY2UERTYUhLNlo2RzVQOGpSS1RZOXZKOD0iLCJtYWMiOiI1YWYzZGQ5MWY0NmUyZTQwNjg5YzkxNzdhNWJlYzM4YmZjMzY3MDg0OWU4MmEyMDNlOTA1ZjgzOGM1MzI3MzRhIiwidGFnIjoiIn0=', '2026-11-11 21:54:27', '2026-11-11 21:54:27'),
(11, 2, 'login', '127.0.0.1', 'eyJpdiI6IkZ3MTlpYVBZeUVNZnNjRXIxVy9peVE9PSIsInZhbHVlIjoiNnJhZEdHbE1vZVQ3R2I3T25BY25CZz09IiwibWFjIjoiYzFiZTE3MzBkZDMxNWE1YzQyNDhlODY2OTJhOTcxZWFlOGIzMTZjNmQyODYzNzBlNjY0MjZhMmExY2YwOTBiOSIsInRhZyI6IiJ9', '2026-11-11 21:56:39', '2026-11-11 21:56:39'),
(12, 1, 'login', '127.0.0.1', 'eyJpdiI6ImcyR054U3hqQTBGajdBNVN2NTVKN2c9PSIsInZhbHVlIjoiU2lGbEFRQlIyWWxjVWRMUk9obURSdz09IiwibWFjIjoiMWE5YjMxNmUyMTZiMmZhZjY2ZDlmNTllNDM3MzkyOGU5ZDY1ZWIxY2U1ODU2MjQwYzQ3NzJkYmI0MWM1NzIzYyIsInRhZyI6IiJ9', '2026-11-11 21:57:26', '2026-11-11 21:57:26'),
(13, 1, 'login', '127.0.0.1', 'eyJpdiI6IkNOVzZWamVtSkdjbzdnY0RLK0dpV1E9PSIsInZhbHVlIjoibENDTEk0L3c0Y1RKREM3cTlqN3F1QT09IiwibWFjIjoiMjZiMDdhOTMyODViMWUwMjk4MTUyNDE5YTFmMjJmYmM4NWRkZjVkODY3MjFhNzkwMDQzZjgyNDIzMDM3OGI1ZiIsInRhZyI6IiJ9', '2026-11-15 18:18:49', '2026-11-15 18:18:49'),
(14, 3, 'register', '127.0.0.1', 'eyJpdiI6Ik04dmZwRnJ6WVpvblBuaDJuck9GbFE9PSIsInZhbHVlIjoiU0paOCtNSHA3ZnIzbmJBSmdMUm96dz09IiwibWFjIjoiMDIzOGExOTc1OTkwZGRjOGZmNDQ2MDE0OTdmZTM2M2UxNmE3YzZlMjk3MjcwNTI5MTYwNDk4YmMyMjE5NDdjMCIsInRhZyI6IiJ9', '2026-11-15 18:26:42', '2026-11-15 18:26:42'),
(15, 1, 'login', '127.0.0.1', 'eyJpdiI6ImJ6SEcrU2tYNFhmSldIV2FENk1QOVE9PSIsInZhbHVlIjoiVUhibEV5SnBGcnQzR0o4Nzh3UERWZz09IiwibWFjIjoiODFjMjI4MDc1ODNjMWQwZTNlMmFhMzhmOTJlNTJhMGJhODY1NjBlMWQ5MGRkZmM0ZjBiZDVhMmVkNjllMDdmZCIsInRhZyI6IiJ9', '2026-11-18 20:26:25', '2026-11-18 20:26:25'),
(16, 1, 'login', '127.0.0.1', 'eyJpdiI6IlV3RXJSMndYa3FIRmdmN01iaW5PSUE9PSIsInZhbHVlIjoiN1J1bW9YdHpmUGw3MTB5RlU1VGZidz09IiwibWFjIjoiNmQ5MDhlZWNkZmFjMDBkYWFjZmRhMzQ4MjVjNGE5NjI1ODJmMjIzZjgwMjBmMWY0OGU1MWEzMzk1NmE0ZTEyYiIsInRhZyI6IiJ9', '2026-11-18 22:06:52', '2026-11-18 22:06:52'),
(17, 1, 'order_created', '127.0.0.1', 'eyJpdiI6IkYyb205SXJscDVGZHdudkpjakhpQ1E9PSIsInZhbHVlIjoiL2pkSXBIY2hxcFlPUnBZSEVYcXVFN3BnSE1DVnVzVDB5NTduc1JPQ3JQRT0iLCJtYWMiOiI4YmI2ZGIyNWRkZGQ5NjhjY2QzMzdiMmNiNTZlNzEzNzU4YTExOTUwNmI3NTYxNzQ2YjY4NjBmYTc3NTdkOTY4IiwidGFnIjoiIn0=', '2026-11-18 22:07:47', '2026-11-18 22:07:47'),
(18, 1, 'order_created', '127.0.0.1', 'eyJpdiI6InV3Y0tIclcrVDJEVTJwTEd2Y0gyYWc9PSIsInZhbHVlIjoiOXNtK3UwNncwTUNpUHlJR1JTWUEzYnhhWXRBSHplYmdxeUIwUVhEcnNwRT0iLCJtYWMiOiJjY2U4NzNhMGQzYzkyMmYxNTM2NjNiMjA1ZDRhMDZjZGZhZGU3YzY2ZGNiMzAyMTg2MmMyMDdmOWE0Yzk1YmUwIiwidGFnIjoiIn0=', '2026-11-18 22:08:10', '2026-11-18 22:08:10'),
(19, 1, 'login', '127.0.0.1', 'eyJpdiI6ImZVc0c1am5oRW1BNzQ1R0N4TXVRd0E9PSIsInZhbHVlIjoiemdsTEJPTmdnUTZNc3A0SkxFa2JrUT09IiwibWFjIjoiNTc4MGE2MDhiMjFhZTdjYjU0MzMyOTFmNTVhYzhhNWMwYmVmYjk2ODU1MDkxYjViYWM3YzM4YzJmMTM0OGVjMyIsInRhZyI6IiJ9', '2026-11-18 22:10:40', '2026-11-18 22:10:40'),
(20, 1, 'login', '127.0.0.1', 'eyJpdiI6IlR5cXlSYU5YemhGcExyajRnR2l4aVE9PSIsInZhbHVlIjoiZzl0MFZjWTVIbUEyNjZINWY0QWZLdz09IiwibWFjIjoiMjkxNjQ4YWI5MTZkZjk5YTBmNmJkMGI0MzhhYTRiNmFkMjgxNTlmZDcwZTNlY2IyOWRkOTRkNzk1YmJmM2Y5ZSIsInRhZyI6IiJ9', '2026-11-21 08:47:12', '2026-11-21 08:47:12'),
(21, 1, 'order_created', '127.0.0.1', 'eyJpdiI6IjJNMTJGOFE1bmRkNU10Q20vbXUweGc9PSIsInZhbHVlIjoiQ0w5YjZKNEgxeHRLVzNzYTlxaXFnY0czYU0zVTlNaWVqeXFMUnQyTDB1ST0iLCJtYWMiOiIyNmMxNmFlZjNmNjllM2U1MjNmN2ExYzA4ZjAyMGYzM2ZkNDM2NDk0NDQ0YWE1ZTJiMDRiNmVkYzFmYzZhZmE0IiwidGFnIjoiIn0=', '2026-11-21 08:47:37', '2026-11-21 08:47:37'),
(22, 1, 'login', '127.0.0.1', 'eyJpdiI6IjVzM0labXk5RXFzSTBlZ0xpakVQY1E9PSIsInZhbHVlIjoiZU9odzNYajRNcmdjRXBtUG5KRmVtUT09IiwibWFjIjoiYjQ0N2NjN2JjNzJmOTRiM2I1N2E2YzExOWU5YmE2ZGE5NDM4M2NiZjE3MGVlYWFjYTBmODE3MGZjZjExM2IyOCIsInRhZyI6IiJ9', '2026-11-24 05:42:16', '2026-11-24 05:42:16'),
(23, 1, 'order_created', '127.0.0.1', 'eyJpdiI6IndrWmRqWVNVZ2VGNnBMek1LVlVrTnc9PSIsInZhbHVlIjoiV3dXaS9GaU94TGlYOWJ4UmRvSE1GMU1rNyt0QysvZTlmMDNDSDZlN2VOYz0iLCJtYWMiOiJjN2Q2YjUxNTM5YTVjODI5N2RiYTE3MzRiMmE3M2FjZDMyYWEwYTJmY2IyZTA5ZDdkNDc3NzhlMDg1YjIyZDZhIiwidGFnIjoiIn0=', '2026-11-24 05:43:02', '2026-11-24 05:43:02'),
(24, 1, 'login', '127.0.0.1', 'eyJpdiI6ImhWdnd2UCtaYWpPQmpvVWVrSHJ2UkE9PSIsInZhbHVlIjoiWDd2a3R1d2hZWnBuTWpFRWVOdnA0UT09IiwibWFjIjoiMGRlMDNmOWMwNDdiZWU5YzgyMWRhY2NjODJmMDBlYjlkNzU1YzdlY2ZlM2EyM2ZmMDE2MTQxMmQ4ZThmODQwZCIsInRhZyI6IiJ9', '2026-11-24 08:03:29', '2026-11-24 08:03:29'),
(25, 3, 'login', '127.0.0.1', 'eyJpdiI6Im5sK2I0Z1QvaDlrcnR0MXFvdU9US0E9PSIsInZhbHVlIjoiYzQvdEsvdTUvTGVRTkUrYkJJYUxvQT09IiwibWFjIjoiZTdkZGQ4MmM0MzZjYmU1YWZkMGI5ZWY4YmZiYzJhMjNhYmY3YTgwYWEwMGE0NzlkYzdlMjlhMzFhNzNhNTBjYSIsInRhZyI6IiJ9', '2026-11-24 08:11:07', '2026-11-24 08:11:07'),
(26, 3, 'order_created', '127.0.0.1', 'eyJpdiI6IjhkYlBjUk51YUdDNGxTWXJNOGRUUXc9PSIsInZhbHVlIjoiYW5zV241QU5xY0FZSUlqMnRYWjR1WDdYTEpOR2l0UDlQeW1UZlZnQmN4cz0iLCJtYWMiOiI1MDhhMzlmYTMwM2EzZWFmNTI1NWQyYzY0MTVkMGRmMzczNDNiYzljMjg3OGM0OTM1ZWUxNzU1YWFhYTc3MzcxIiwidGFnIjoiIn0=', '2026-11-24 08:11:23', '2026-11-24 08:11:23'),
(27, 3, 'order_created', '127.0.0.1', 'eyJpdiI6Ijh3ZkZQRGZIK29wK0Z6dXdFN3ViVGc9PSIsInZhbHVlIjoiVFRqbXFFZ204cTNzaWExWkg5MzZ5TXVCM09QelRkT2hWV0srTjR3QXZIQT0iLCJtYWMiOiI0ZTVkZDliNTZiZjljNWU2ZjNkYWJiYjdjODI5NDEyOTQ4NDY0ZmMyZmI0Zjg3ZDBmZWM3MTRjZDBlNDhiNmNmIiwidGFnIjoiIn0=', '2026-11-24 08:11:40', '2026-11-24 08:11:40'),
(28, 1, 'login', '127.0.0.1', 'eyJpdiI6ImZHdFZlM3I3RzZsazRYeWR5NlR1M0E9PSIsInZhbHVlIjoieVJxWEtmYzFkZ3J3UmdVVHpRR1pMdz09IiwibWFjIjoiNDczYjkwMGU5NTBjM2U4MzhjMjI3YzMyZDA3YjQ4MWU1MGVlZjYwZjVjZWI0NDYyOTI2ZWMzMzgzY2E4YzA4YSIsInRhZyI6IiJ9', '2026-11-24 08:16:39', '2026-11-24 08:16:39'),
(29, 1, 'login', '127.0.0.1', 'eyJpdiI6IkhEM2pyclJCOEtRb0pudVQ1NzJrenc9PSIsInZhbHVlIjoiVU9QT0tNQ0pEeE5VdVEzSUcwbVoxQT09IiwibWFjIjoiOGY3YzUwYzljYTQ4NTE4N2RjNmMwMjBiMzEwZDM2ZDFmNmEyMWQ1NDJhZWUwM2JhY2U5MGQ4MzhmN2U3YmI0NyIsInRhZyI6IiJ9', '2026-11-25 21:32:30', '2026-11-25 21:32:30'),
(30, 3, 'login', '127.0.0.1', 'eyJpdiI6InBEZlUrWTBiSjNaZ0NGOW54YkxQYUE9PSIsInZhbHVlIjoiVGJyYTNJVXlPN0N2eG5oS2FLU21OUT09IiwibWFjIjoiZmE5OThiNGVlNGZmOTA0MDAxZjgyMzViNmNjMzZmYjI2ZmZhMGQ1ODJmYzE5YzljZWMxZmFhZjkxMWM4MGUxOSIsInRhZyI6IiJ9', '2026-11-25 21:49:52', '2026-11-25 21:49:52'),
(31, 1, 'login', '127.0.0.1', 'eyJpdiI6Im83eUlXdFc4SEZLVWV3OVpsM3htSEE9PSIsInZhbHVlIjoiK1d6YWVzai93TW9EdTVXWTZLMFRUZz09IiwibWFjIjoiZmFlNjg5YTQ1Njg4NjBmZTkyMWNhNWQ1NTc4NjM5OGQ4NzAwMmNmYWVmODM1NWEwODUzYWE4ZGJiZTRjZmJmMyIsInRhZyI6IiJ9', '2026-12-04 04:44:19', '2026-12-04 04:44:19'),
(32, 1, 'product_created', '127.0.0.1', 'eyJpdiI6Ijg2ZVIvN2I4L2xRRGE1SWJNb3RiWmc9PSIsInZhbHVlIjoiOVJLbWc2VzlRMWx5UVBmQ3g1dVZnZ251UGtLalo4OGpmc0FzcXZZNlNiST0iLCJtYWMiOiI5MGM5ZmM4OWQ3MTgwNGY2MzJmOTIxZTM1MDY2MDBmODI4NDFlYzU4OTQ0YzFkNjMyODBhZjE5ZTI3MGI5NTk4IiwidGFnIjoiIn0=', '2026-12-04 04:49:54', '2026-12-04 04:49:54'),
(33, 1, 'product_created', '127.0.0.1', 'eyJpdiI6Ikw2cGIyQUxDUXJ5T283MXRHZWpnd1E9PSIsInZhbHVlIjoiRXdiYlc0a0E3WnJNUjhrTWVtL0wwS1RVRThnTUxYemJFcEJjUXZQNzA5MD0iLCJtYWMiOiJlMTdmNzZkZTZlYTE0YjhjNTY2OGQzMjMzNDY2ODEyZDllNGUyOTI0NWMwN2NkYjJmZDRmMzhlYjMyMGIyYTVjIiwidGFnIjoiIn0=', '2026-12-04 04:51:54', '2026-12-04 04:51:54'),
(34, 1, 'login', '127.0.0.1', 'eyJpdiI6IlBxdDRrOGg4a0h3R3NOc0xacDRQNEE9PSIsInZhbHVlIjoiZ1hwODlmVTN5RHJZdHNXaUhBNUEzZz09IiwibWFjIjoiZGJmYzJlZGFkYjQ5YjJjZmVjZWU5YjFlOTQyOGE3M2U1YTAyZWZjNDhkZTNmZjA5OWFkNGZhYTc1Mzg4N2QxNiIsInRhZyI6IiJ9', '2026-12-10 12:23:52', '2026-12-10 12:23:52'),
(35, 3, 'login', '127.0.0.1', 'eyJpdiI6InZWeXM0amdUSUVCQXBvNDRQYnlIR0E9PSIsInZhbHVlIjoidFNoRnNlVnMzRFJ4clN6Y0JESkRuQT09IiwibWFjIjoiOThlZTJiY2I1YzE0ODJhNTJhZjQwOTU1MjEwMjk5NGZlNWExNjNkYzRkMTM2M2Y3NmEwYjRlZjdlNmJmOGJhYyIsInRhZyI6IiJ9', '2026-12-10 12:25:28', '2026-12-10 12:25:28'),
(36, 3, 'order_created', '127.0.0.1', 'eyJpdiI6IlV5ODVCdHh6V1p5RVk5b1VhUjQvS1E9PSIsInZhbHVlIjoiOVpZUCtYdUwwclZCNGpzNkRjbU8wNys1UDd5eVp1KzJjMUtmTEhLYjBQOD0iLCJtYWMiOiIxNjI0MmUyNDMyOGQ0YjNlZTMxYzU4Y2ZmYjFjZGYzNTgzMjNlOWI4MGQ1NmUwNGRhMmI3MzAyYzVmMTFkZTZjIiwidGFnIjoiIn0=', '2026-12-10 12:25:53', '2026-12-10 12:25:53'),
(37, 3, 'login', '127.0.0.1', 'eyJpdiI6InZib2Iza0pKRjJTcjJIUWhvR2dmaUE9PSIsInZhbHVlIjoiY3BqTmp4eW5sUWVZYWVJcU5zTG9pUT09IiwibWFjIjoiMzU3ZGVkNmM4MzU0MjFhZjI0YzBhMDU1YjFjYjdmMmZhZGVkMDVhZTU0Yzk0YTFiNzFiNTQwZTU0OTY1MjhiNyIsInRhZyI6IiJ9', '2026-12-15 14:21:37', '2026-12-15 14:21:37'),
(38, 3, 'order_created', '127.0.0.1', 'eyJpdiI6Ik5halJ3ZHJwTTJqNStoek52ZWFHRHc9PSIsInZhbHVlIjoiOHl4NGlZb0RLMVErbGdnK2Q2Z3pBY3JaYloyVmYzUzBEcGFOSDFCcFdicz0iLCJtYWMiOiI1YmJhMjEzNGFhN2U2YTI1NmUzM2FmOTFjMTcyMTgxZWFlZWJkNDJmMWJkYjMwM2NhODBmYTEzMDliMTM1NmQyIiwidGFnIjoiIn0=', '2026-12-15 14:22:58', '2026-12-15 14:22:58'),
(39, 1, 'login', '127.0.0.1', 'eyJpdiI6IjRxMHF2SFdsYmtHNVdVT0VxK0wwMWc9PSIsInZhbHVlIjoiMXJ5VEFEZ0VzcFRWUXc5L2tCVi80dz09IiwibWFjIjoiMWFkNzFmNDczZTM4ZjhhNTFmZTZkZTc0YzUwMDc1Y2VlZTllNjAyYTM1YTJhZDlhZDZkMzQxYTk1NzkzODk3NSIsInRhZyI6IiJ9', '2026-12-15 14:25:28', '2026-12-15 14:25:28'),
(40, 1, 'role_changed', '127.0.0.1', 'eyJpdiI6IjZJS2sxUk1KYWQrMXZLSWJpRk1uMEE9PSIsInZhbHVlIjoia3RzOVRweFRXYlFWNHRSYnMzTU9XMEVMNlkyaUtmM1dUaDNJbzdEelo5Q2dZRUlCSWVBTnQ3WmtZMTFxSWluUiIsIm1hYyI6IjZiMWYxYTdkYWVkMTRhMDVkN2NlZDNiZTU0M2FjZGJmYThkZThhM2FhNDM5OGUxYmEwODExN2FhNDE1NWUxMDIiLCJ0YWciOiIifQ==', '2026-12-15 14:26:32', '2026-12-15 14:26:32'),
(41, 3, 'login', '127.0.0.1', 'eyJpdiI6IldlZHd6d05tWS9XRFJHS3RRRm15SUE9PSIsInZhbHVlIjoiUHUvODFmejFGQnRkVm1MVE5odlJQQT09IiwibWFjIjoiZGJiMzY4NTg3MTI0MjcxZjI1YzFkNGY2YjQ3ZjE1NWExNGFmZTBhMzVkYmYwNzNiNThjNDI4ZGVjNjNjMzQ3YiIsInRhZyI6IiJ9', '2026-12-15 14:30:34', '2026-12-15 14:30:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('buyer','seller','super_admin') NOT NULL DEFAULT 'buyer',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin Demo', 'admin@levelup.test', NULL, '$2y$12$Hn/dC0UVlGZatB1ppoXMM.zlHnnXN9SgxOAYipPnGc0b7XYkuLUze', 'super_admin', NULL, '2026-11-07 21:04:05', '2026-11-07 21:04:05'),
(2, 'Seller Demo', 'seller@levelup.test', NULL, '$2y$12$7qq2Bz/SFIuavduloOXIve5XFx5HQtdeV6z5zDBI653T893OdIGs.', 'seller', NULL, '2026-11-07 21:04:05', '2026-11-07 21:04:05'),
(3, 'Didiansyah saputra', 'didiansyaputra@gmail.com', NULL, '$2y$12$fcwsnsyXVN5vZ2hMhfFkEODVplydk68DLbPD0cxhTtk8tg/4XYTfq', 'seller', NULL, '2026-11-15 18:26:42', '2026-12-15 14:26:32');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_reference_unique` (`reference`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_product_id_foreign` (`product_id`);

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `security_logs`
--
ALTER TABLE `security_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `security_logs_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `security_logs`
--
ALTER TABLE `security_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `security_logs`
--
ALTER TABLE `security_logs`
  ADD CONSTRAINT `security_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data untuk tabel `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2019-10-21 13:37:09', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indeks untuk tabel `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indeks untuk tabel `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indeks untuk tabel `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indeks untuk tabel `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indeks untuk tabel `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indeks untuk tabel `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indeks untuk tabel `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indeks untuk tabel `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indeks untuk tabel `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indeks untuk tabel `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indeks untuk tabel `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indeks untuk tabel `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indeks untuk tabel `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
