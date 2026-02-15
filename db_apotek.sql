-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 13 Feb 2026 pada 15.47
-- Versi server: 8.0.30
-- Versi PHP: 8.3.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_apotek`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `apotekers`
--

CREATE TABLE `apotekers` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `nama_apoteker` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_telepon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `apotekers`
--

INSERT INTO `apotekers` (`id`, `user_id`, `nama_apoteker`, `no_telepon`, `alamat`, `created_at`, `updated_at`) VALUES
(2, 22, 'Apt. Budi Santoso, S.Farm.', '081234567890', 'Jl. Kesehatan No. 12, Jember no 23', '2026-02-13 01:26:09', '2026-02-13 01:34:59'),
(3, 23, 'Apt. Siti Aminah, S.Farm.', '085712345678', 'Jl. Apotek Merdeka No. 5, Surabaya', '2026-02-13 01:30:17', '2026-02-13 01:30:17'),
(4, 24, 'Apt. Ahmad Hidayat, M.Farm.', '089686868686', 'Jl. kebonsari', '2026-02-13 01:34:38', '2026-02-13 01:34:38');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_12_052814_create_tabel_supliers_table', 1),
(5, '2026_02_12_052815_create_tabel_obats_table', 1),
(6, '2026_02_12_052848_create_pembelians_table', 1),
(7, '2026_02_12_052902_create_tabel_pelanggans_table', 1),
(8, '2026_02_12_052914_create_penjualans_table', 1),
(9, '2026_02_12_053054_create_penjualan_details_table', 1),
(10, '2026_02_12_053135_create_pembelian_details_table', 1),
(11, '2026_02_12_122737_create_apotekers_table', 1),
(12, '2026_02_13_125850_add_id_user_to_pelanggans_table', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembelians`
--

CREATE TABLE `pembelians` (
  `nota` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_nota` date NOT NULL,
  `kd_supplier` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `diskon` decimal(5,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pembelians`
--

INSERT INTO `pembelians` (`nota`, `tgl_nota`, `kd_supplier`, `diskon`, `created_at`, `updated_at`) VALUES
('NB001', '2026-02-13', 'SUP001', 0.00, '2026-02-12 21:16:03', NULL),
('NB002', '2026-02-13', 'SUP017', 0.00, '2026-02-12 21:16:03', NULL),
('NB003', '2026-02-13', 'SUP008', 0.00, '2026-02-12 21:16:03', NULL),
('NB004', '2026-02-13', 'SUP005', 0.00, '2026-02-12 21:16:03', NULL),
('NB005', '2026-02-13', 'SUP001', 0.00, '2026-02-12 21:16:03', NULL),
('NB006', '2026-02-13', 'SUP008', 0.00, '2026-02-12 21:16:03', NULL),
('NB007', '2026-02-13', 'SUP019', 0.00, '2026-02-12 21:16:03', NULL),
('NB008', '2026-02-13', 'SUP006', 0.00, '2026-02-12 21:16:03', NULL),
('NB009', '2026-02-13', 'SUP009', 0.00, '2026-02-12 21:16:03', NULL),
('NB010', '2026-02-13', 'SUP006', 0.00, '2026-02-12 21:16:03', NULL),
('NB011', '2026-02-13', 'SUP016', 0.00, '2026-02-12 21:16:03', NULL),
('NB012', '2026-02-13', 'SUP016', 0.00, '2026-02-12 21:16:03', NULL),
('NB013', '2026-02-13', 'SUP001', 0.00, '2026-02-12 21:16:03', NULL),
('NB014', '2026-02-13', 'SUP006', 0.00, '2026-02-12 21:16:03', NULL),
('NB015', '2026-02-13', 'SUP017', 0.00, '2026-02-12 21:16:03', NULL),
('NB016', '2026-02-13', 'SUP009', 0.00, '2026-02-12 21:16:03', NULL),
('NB017', '2026-02-13', 'SUP007', 0.00, '2026-02-12 21:16:03', NULL),
('NB018', '2026-02-13', 'SUP010', 0.00, '2026-02-12 21:16:03', NULL),
('NB019', '2026-02-13', 'SUP018', 0.00, '2026-02-12 21:16:03', NULL),
('NB020', '2026-02-13', 'SUP018', 0.00, '2026-02-12 21:16:03', NULL),
('NB021', '2026-02-13', 'SUP008', 0.00, '2026-02-13 03:40:23', '2026-02-13 03:40:23'),
('NB022', '2026-02-13', 'SUP008', 0.00, '2026-02-13 03:41:52', '2026-02-13 03:41:52');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembelian_details`
--

CREATE TABLE `pembelian_details` (
  `nota` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kd_obat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pembelian_details`
--

INSERT INTO `pembelian_details` (`nota`, `kd_obat`, `jumlah`, `created_at`, `updated_at`) VALUES
('NB001', 'OBT005', 3, '2026-02-12 21:16:03', NULL),
('NB002', 'OBT014', 3, '2026-02-12 21:16:03', NULL),
('NB003', 'OBT001', 5, '2026-02-12 21:16:03', NULL),
('NB004', 'OBT002', 2, '2026-02-12 21:16:03', NULL),
('NB005', 'OBT005', 2, '2026-02-12 21:16:03', NULL),
('NB006', 'OBT020', 2, '2026-02-12 21:16:03', NULL),
('NB007', 'OBT006', 3, '2026-02-12 21:16:03', NULL),
('NB008', 'OBT020', 1, '2026-02-12 21:16:03', NULL),
('NB009', 'OBT020', 1, '2026-02-12 21:16:03', NULL),
('NB010', 'OBT004', 2, '2026-02-12 21:16:03', NULL),
('NB011', 'OBT001', 4, '2026-02-12 21:16:03', NULL),
('NB012', 'OBT006', 2, '2026-02-12 21:16:03', NULL),
('NB013', 'OBT001', 4, '2026-02-12 21:16:03', NULL),
('NB014', 'OBT006', 1, '2026-02-12 21:16:03', NULL),
('NB015', 'OBT010', 4, '2026-02-12 21:16:03', NULL),
('NB016', 'OBT002', 2, '2026-02-12 21:16:03', NULL),
('NB017', 'OBT007', 3, '2026-02-12 21:16:03', NULL),
('NB018', 'OBT019', 3, '2026-02-12 21:16:03', NULL),
('NB019', 'OBT015', 2, '2026-02-12 21:16:03', NULL),
('NB020', 'OBT020', 4, '2026-02-12 21:16:03', NULL),
('NB021', 'OBT004', 2, '2026-02-13 03:40:23', '2026-02-13 03:40:23'),
('NB021', 'OBT005', 8, '2026-02-13 03:40:23', '2026-02-13 03:40:23'),
('NB021', 'OBT011', 3, '2026-02-13 03:40:23', '2026-02-13 03:40:23'),
('NB021', 'OBT014', 5, '2026-02-13 03:40:23', '2026-02-13 03:40:23'),
('NB021', 'OBT017', 6, '2026-02-13 03:40:23', '2026-02-13 03:40:23'),
('NB022', 'OBT011', 3, '2026-02-13 03:41:52', '2026-02-13 03:41:52');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penjualans`
--

CREATE TABLE `penjualans` (
  `nota` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_nota` date NOT NULL,
  `kd_pelanggan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `diskon` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total_harga` int NOT NULL DEFAULT '0',
  `total_pembayaran` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `penjualans`
--

INSERT INTO `penjualans` (`nota`, `tgl_nota`, `kd_pelanggan`, `diskon`, `created_at`, `updated_at`, `total_harga`, `total_pembayaran`) VALUES
('NJ006', '2026-02-13', 'CUST015', 0, '2026-02-12 21:16:03', NULL, 0, 0),
('NJ007', '2026-02-13', 'CUST007', 0, '2026-02-12 21:16:03', NULL, 0, 0),
('NJ008', '2026-02-13', 'CUST001', 0, '2026-02-12 21:16:03', NULL, 0, 0),
('NJ009', '2026-02-13', 'CUST016', 0, '2026-02-12 21:16:03', NULL, 0, 0),
('NJ010', '2026-02-13', 'CUST008', 0, '2026-02-12 21:16:03', NULL, 0, 0),
('NJ011', '2026-02-13', 'CUST010', 0, '2026-02-12 21:16:03', NULL, 0, 0),
('NJ012', '2026-02-13', 'CUST013', 0, '2026-02-12 21:16:03', NULL, 0, 0),
('NJ013', '2026-02-13', 'CUST018', 0, '2026-02-12 21:16:03', NULL, 0, 0),
('NJ014', '2026-02-13', 'CUST002', 0, '2026-02-12 23:49:23', '2026-02-12 23:49:23', 16000, 16000),
('NJ015', '2026-02-13', 'CUST003', 2000, '2026-02-12 23:49:47', '2026-02-13 00:20:05', 30000, 28000),
('NJ016', '2026-02-13', 'CUST005', 0, '2026-02-13 05:31:07', '2026-02-13 05:31:07', 47000, 47000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `penjualan_details`
--

CREATE TABLE `penjualan_details` (
  `nota` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kd_obat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `qty` int NOT NULL,
  `subtotal` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `penjualan_details`
--

INSERT INTO `penjualan_details` (`nota`, `kd_obat`, `created_at`, `updated_at`, `qty`, `subtotal`) VALUES
('NJ001', 'OBT004', '2026-02-12 21:16:03', NULL, 4, 0),
('NJ002', 'OBT017', '2026-02-12 21:16:03', NULL, 5, 0),
('NJ003', 'OBT019', '2026-02-12 21:16:03', NULL, 3, 0),
('NJ006', 'OBT009', '2026-02-12 21:16:03', NULL, 3, 0),
('NJ007', 'OBT003', '2026-02-12 21:16:03', NULL, 5, 0),
('NJ008', 'OBT017', '2026-02-12 21:16:03', NULL, 5, 0),
('NJ009', 'OBT017', '2026-02-12 21:16:03', NULL, 1, 0),
('NJ010', 'OBT004', '2026-02-12 21:16:03', NULL, 2, 0),
('NJ011', 'OBT002', '2026-02-12 21:16:03', NULL, 3, 0),
('NJ012', 'OBT015', '2026-02-12 21:16:03', NULL, 1, 0),
('NJ013', 'OBT017', '2026-02-12 21:16:03', NULL, 4, 0),
('NJ014', 'OBT001', '2026-02-12 23:49:23', '2026-02-12 23:49:23', 1, 16000),
('NJ014', 'OBT009', '2026-02-12 21:16:03', NULL, 4, 0),
('NJ015', 'OBT007', '2026-02-12 21:16:03', NULL, 5, 0),
('NJ015', 'OBT015', '2026-02-12 23:49:47', '2026-02-12 23:49:47', 1, 30000),
('NJ016', 'OBT002', '2026-02-13 05:31:07', '2026-02-13 05:31:07', 1, 17000),
('NJ016', 'OBT014', '2026-02-12 21:16:03', NULL, 1, 0),
('NJ016', 'OBT015', '2026-02-13 05:31:07', '2026-02-13 05:31:07', 1, 30000),
('NJ017', 'OBT018', '2026-02-12 21:16:03', NULL, 4, 0),
('NJ018', 'OBT011', '2026-02-12 21:16:03', NULL, 3, 0),
('NJ019', 'OBT015', '2026-02-12 21:16:03', NULL, 4, 0),
('NJ020', 'OBT009', '2026-02-12 21:16:03', NULL, 5, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('7j3yQGRxaw9z1sOSzT5N2k0sdbx3Tsvq3M7F6lDR', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiS0tNRUdMc1dpUUVLeDExcEZGU1N5blBUOWNqUGZKVEloMVFaTWhSaSI7czo1OiJhbGVydCI7YTowOnt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6OToiZGFzaGJvYXJkIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1770996297);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_obats`
--

CREATE TABLE `tabel_obats` (
  `kd_obat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nm_obat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `satuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga_beli` int NOT NULL,
  `harga_jual` int NOT NULL,
  `stok` int NOT NULL,
  `kd_supplier` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_kadaluarsa` date NOT NULL,
  `status` enum('aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tabel_obats`
--

INSERT INTO `tabel_obats` (`kd_obat`, `nm_obat`, `jenis`, `satuan`, `harga_beli`, `harga_jual`, `stok`, `kd_supplier`, `tgl_kadaluarsa`, `status`, `created_at`, `updated_at`) VALUES
('OBT001', 'Obat Nomor 1', 'Tablet', 'Strip', 11000, 16000, 57, 'SUP007', '2028-01-01', 'aktif', '2026-02-12 21:16:03', '2026-02-12 23:49:23'),
('OBT002', 'Obat Nomor 2', 'Tablet', 'Strip', 12000, 17000, 77, 'SUP002', '2028-01-01', 'aktif', '2026-02-12 21:16:03', '2026-02-13 05:31:07'),
('OBT003', 'Obat Nomor 3', 'Tablet', 'Strip', 13000, 18000, 20, 'SUP015', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT004', 'Obat Nomor 4', 'Tablet', 'Strip', 14000, 19000, 12, 'SUP008', '2028-01-01', 'aktif', '2026-02-12 21:16:03', '2026-02-13 03:40:23'),
('OBT005', 'Obat Nomor 5', 'Tablet', 'Strip', 15000, 20000, 67, 'SUP008', '2028-01-01', 'aktif', '2026-02-12 21:16:03', '2026-02-13 03:40:23'),
('OBT006', 'Obat Nomor 6', 'Tablet', 'Strip', 16000, 21000, 69, 'SUP015', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT007', 'Obat Nomor 7', 'Tablet', 'Strip', 17000, 22000, 13, 'SUP017', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT008', 'Obat Nomor 8', 'Tablet', 'Strip', 18000, 23000, 53, 'SUP018', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT009', 'Obat Nomor 9', 'Tablet', 'Strip', 19000, 24000, 14, 'SUP017', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT010', 'Obat Nomor 10', 'Tablet', 'Strip', 20000, 25000, 89, 'SUP019', '2028-01-01', 'aktif', '2026-02-12 21:16:03', '2026-02-13 00:18:32'),
('OBT011', 'Obat Nomor 11', 'Tablet', 'Strip', 21000, 26000, 95, 'SUP008', '2028-01-01', 'aktif', '2026-02-12 21:16:03', '2026-02-13 03:41:52'),
('OBT012', 'Obat Nomor 12', 'Tablet', 'Strip', 22000, 27000, 80, 'SUP007', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT013', 'Obat Nomor 13', 'Tablet', 'Strip', 23000, 28000, 61, 'SUP011', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT014', 'Obat Nomor 14', 'Tablet', 'Strip', 24000, 29000, 26, 'SUP008', '2028-01-01', 'aktif', '2026-02-12 21:16:03', '2026-02-13 03:40:23'),
('OBT015', 'Obat Nomor 15', 'Tablet', 'Strip', 25000, 30000, 48, 'SUP012', '2028-01-01', 'aktif', '2026-02-12 21:16:03', '2026-02-13 05:31:07'),
('OBT016', 'Obat Nomor 16', 'Tablet', 'Strip', 26000, 31000, 30, 'SUP013', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT017', 'Obat Nomor 17', 'Tablet', 'Strip', 27000, 32000, 41, 'SUP008', '2028-01-01', 'aktif', '2026-02-12 21:16:03', '2026-02-13 03:40:23'),
('OBT018', 'Obat Nomor 18', 'Tablet', 'Strip', 28000, 33000, 84, 'SUP020', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT019', 'Obat Nomor 19', 'Tablet', 'Strip', 29000, 34000, 18, 'SUP020', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL),
('OBT020', 'Obat Nomor 20', 'Tablet', 'Strip', 30000, 35000, 33, 'SUP013', '2028-01-01', 'aktif', '2026-02-12 21:16:03', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_pelanggans`
--

CREATE TABLE `tabel_pelanggans` (
  `kd_pelanggan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_user` bigint UNSIGNED DEFAULT NULL,
  `nm_pelanggan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `kota` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telpon` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tabel_pelanggans`
--

INSERT INTO `tabel_pelanggans` (`kd_pelanggan`, `id_user`, `nm_pelanggan`, `alamat`, `kota`, `telpon`, `created_at`, `updated_at`) VALUES
('CUST001', NULL, 'Pelanggan 1', 'kbs', 'Kota 1', '0899876541', '2026-02-12 21:16:03', '2026-02-12 21:20:55'),
('CUST002', NULL, 'Pelanggan 2', 'Alamat Pelanggan 2', 'Kota 2', '0899876542', '2026-02-12 21:16:03', NULL),
('CUST003', NULL, 'Pelanggan 3', 'Alamat Pelanggan 3', 'Kota 3', '0899876543', '2026-02-12 21:16:03', NULL),
('CUST004', NULL, 'Pelanggan 4', 'Alamat Pelanggan 4', 'Kota 4', '0899876544', '2026-02-12 21:16:03', NULL),
('CUST005', NULL, 'Pelanggan 5', 'Alamat Pelanggan 5', 'Kota 5', '0899876545', '2026-02-12 21:16:03', NULL),
('CUST006', NULL, 'Pelanggan 6', 'Alamat Pelanggan 6', 'Kota 6', '0899876546', '2026-02-12 21:16:03', NULL),
('CUST007', NULL, 'Pelanggan 7', 'Alamat Pelanggan 7', 'Kota 7', '0899876547', '2026-02-12 21:16:03', NULL),
('CUST008', NULL, 'Pelanggan 8', 'Alamat Pelanggan 8', 'Kota 8', '0899876548', '2026-02-12 21:16:03', NULL),
('CUST009', NULL, 'Pelanggan 9', 'Alamat Pelanggan 9', 'Kota 9', '0899876549', '2026-02-12 21:16:03', NULL),
('CUST010', NULL, 'Pelanggan 10', 'Alamat Pelanggan 10', 'Kota 10', '08998765410', '2026-02-12 21:16:03', NULL),
('CUST011', NULL, 'Pelanggan 11', 'Alamat Pelanggan 11', 'Kota 11', '08998765411', '2026-02-12 21:16:03', NULL),
('CUST012', NULL, 'Pelanggan 12', 'Alamat Pelanggan 12', 'Kota 12', '08998765412', '2026-02-12 21:16:03', NULL),
('CUST013', NULL, 'Pelanggan 13', 'Alamat Pelanggan 13', 'Kota 13', '08998765413', '2026-02-12 21:16:03', NULL),
('CUST014', NULL, 'Pelanggan 14', 'Alamat Pelanggan 14', 'Kota 14', '08998765414', '2026-02-12 21:16:03', NULL),
('CUST015', NULL, 'Pelanggan 15', 'Alamat Pelanggan 15', 'Kota 15', '08998765415', '2026-02-12 21:16:03', NULL),
('CUST016', NULL, 'Pelanggan 16', 'Alamat Pelanggan 16', 'Kota 16', '08998765416', '2026-02-12 21:16:03', NULL),
('CUST017', NULL, 'Pelanggan 17', 'Alamat Pelanggan 17', 'Kota 17', '08998765417', '2026-02-12 21:16:03', NULL),
('CUST018', NULL, 'Pelanggan 18', 'Alamat Pelanggan 18', 'Kota 18', '08998765418', '2026-02-12 21:16:03', NULL),
('CUST019', NULL, 'Pelanggan 19', 'Alamat Pelanggan 19', 'Kota 19', '08998765419', '2026-02-12 21:16:03', NULL),
('CUST020', NULL, 'kukis', 'dsdsdsd', 'dsdsdsd', '0101010101010', '2026-02-13 05:50:54', '2026-02-13 05:50:54'),
('CUST021', 30, 'kukis', 'asasa', 'Kota 2', '0101010101010', '2026-02-13 06:17:37', '2026-02-13 06:17:37'),
('CUST022', 31, 'candra', 'kbs', 'jember', '0899876541', '2026-02-13 07:15:34', '2026-02-13 07:15:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tabel_supliers`
--

CREATE TABLE `tabel_supliers` (
  `kd_supplier` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nm_supplier` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `kota` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telpon` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tabel_supliers`
--

INSERT INTO `tabel_supliers` (`kd_supplier`, `nm_supplier`, `alamat`, `kota`, `telpon`, `created_at`, `updated_at`) VALUES
('SUP001', 'Supplier 1', 'Alamat Supplier 1', 'Kota 1', '0812345671', '2026-02-12 21:16:03', NULL),
('SUP002', 'Supplier 2', 'Alamat Supplier 2', 'Kota 2', '0812345672', '2026-02-12 21:16:03', NULL),
('SUP003', 'Supplier 3', 'Alamat Supplier 3', 'Kota 3', '0812345673', '2026-02-12 21:16:03', NULL),
('SUP004', 'Supplier 4', 'Alamat Supplier 4', 'Kota 4', '0812345674', '2026-02-12 21:16:03', NULL),
('SUP005', 'Supplier 5', 'Alamat Supplier 5', 'Kota 5', '0812345675', '2026-02-12 21:16:03', NULL),
('SUP006', 'Supplier 6', 'Alamat Supplier 6', 'Kota 6', '0812345676', '2026-02-12 21:16:03', NULL),
('SUP007', 'Supplier 7', 'Alamat Supplier 7', 'Kota 7', '0812345677', '2026-02-12 21:16:03', NULL),
('SUP008', 'Supplier 8', 'Alamat Supplier 8', 'Kota 8', '0812345678', '2026-02-12 21:16:03', NULL),
('SUP009', 'Supplier 9', 'Alamat Supplier 9', 'Kota 9', '0812345679', '2026-02-12 21:16:03', NULL),
('SUP010', 'Supplier 10', 'Alamat Supplier 10', 'Kota 10', '08123456710', '2026-02-12 21:16:03', NULL),
('SUP011', 'Supplier 11', 'Alamat Supplier 11', 'Kota 11', '08123456711', '2026-02-12 21:16:03', NULL),
('SUP012', 'Supplier 12', 'Alamat Supplier 12', 'Kota 12', '08123456712', '2026-02-12 21:16:03', NULL),
('SUP013', 'Supplier 13', 'Alamat Supplier 13', 'Kota 13', '08123456713', '2026-02-12 21:16:03', NULL),
('SUP014', 'Supplier 14', 'Alamat Supplier 14', 'Kota 14', '08123456714', '2026-02-12 21:16:03', NULL),
('SUP015', 'Supplier 15', 'Alamat Supplier 15', 'Kota 15', '08123456715', '2026-02-12 21:16:03', NULL),
('SUP016', 'Supplier 16', 'Alamat Supplier 16', 'Kota 16', '08123456716', '2026-02-12 21:16:03', NULL),
('SUP017', 'Supplier 17', 'Alamat Supplier 17', 'Kota 17', '08123456717', '2026-02-12 21:16:03', NULL),
('SUP018', 'Supplier 18', 'Alamat Supplier 18', 'Kota 18', '08123456718', '2026-02-12 21:16:03', NULL),
('SUP019', 'Supplier 19', 'Alamat Supplier 19', 'Kota 19', '08123456719', '2026-02-12 21:16:03', NULL),
('SUP020', 'Supplier 20', 'Alamat Supplier 20', 'Kota 20', '08123456720', '2026-02-12 21:16:03', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','apoteker','pelanggan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pelanggan',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@gmail.com', NULL, '$2y$12$y9gHiJiufO3FqIq4T8bQaOK0XvebPhGERxKRWYo1zjTidghHwCwB6', 'admin', NULL, '2026-02-12 21:15:54', '2026-02-12 21:17:32'),
(2, 'apoteker', 'apoteker@gmail.com', NULL, '$2y$12$81tNmeTxNNJxnoChuev4C.T2cOmmpujFe46GKg45dlOXs762FnA2S', 'apoteker', NULL, '2026-02-12 21:15:54', '2026-02-13 04:22:33'),
(3, 'User 3', 'user3@gmail.com', NULL, '$2y$12$yg711oW58UabaRPb3Cy5de2LvDnX4h9JwDekxsfyU30e9EBeXyqD2', 'apoteker', NULL, '2026-02-12 21:15:55', NULL),
(4, 'User 4', 'user4@gmail.com', NULL, '$2y$12$pLQNFz9CTaMRKKQcoUzRF.gSIGhhUOtz9jOlbFE.ioBjxGc0R.gUW', 'apoteker', NULL, '2026-02-12 21:15:55', NULL),
(5, 'User 5', 'user5@gmail.com', NULL, '$2y$12$MzzQ8L/bb4CDItxtGDuwn.ctohBf9dCIuCmnbEH2O5i2WiwRRAqWu', 'apoteker', NULL, '2026-02-12 21:15:56', NULL),
(6, 'muti', 'muti@gmail.com', NULL, '$2y$12$Js.Z0OWhdhxpDvQe4EnE..9t.u.0DT/43EL71SjPZeAlYwrOOQM0G', 'pelanggan', NULL, '2026-02-12 21:15:56', '2026-02-13 04:32:16'),
(7, 'User 7', 'user7@gmail.com', NULL, '$2y$12$DgS9FHZMpKksGsvy9tBcduMu4lOVhwbOG1ZG0RkUeGug2dLDhlb52', 'pelanggan', NULL, '2026-02-12 21:15:57', NULL),
(8, 'User 8', 'user8@gmail.com', NULL, '$2y$12$DBV5CKBybYtmgZFAbBBLuuI0kwxG6s3HZphFP28kQdhSeCzi9pyq2', 'pelanggan', NULL, '2026-02-12 21:15:57', NULL),
(9, 'User 9', 'user9@gmail.com', NULL, '$2y$12$ZqLi4PTL1FksH7YaL/CWh.f.nabR.F514wII2EjFVMFEXg1trXJ2.', 'pelanggan', NULL, '2026-02-12 21:15:58', NULL),
(10, 'User 10', 'user10@gmail.com', NULL, '$2y$12$In4Sy1trqGQkIpxhlpGI3eFLFSIwD2dZv9jbEcljTi7ptTrkteIx.', 'pelanggan', NULL, '2026-02-12 21:15:58', NULL),
(11, 'User 11', 'user11@gmail.com', NULL, '$2y$12$dhgZOnmoJTWBdpBrehA.UOZ8JYzEoAB6ztQxn5P0sfzsu2G5V2S5W', 'pelanggan', NULL, '2026-02-12 21:15:59', NULL),
(12, 'User 12', 'user12@gmail.com', NULL, '$2y$12$iF80hqemW2mbpJHecmIP4euC.OXNLE9BA9XrqfGBrHtU.zVWxj546', 'pelanggan', NULL, '2026-02-12 21:15:59', NULL),
(13, 'User 13', 'user13@gmail.com', NULL, '$2y$12$0hiVSMkXvM7S67w2jQtd6OhIBchXhPmtXytr3NTNMqm2JIygRfgSS', 'pelanggan', NULL, '2026-02-12 21:16:00', NULL),
(14, 'User 14', 'user14@gmail.com', NULL, '$2y$12$x2urqpaIjwydsojUrVllPef6zk0638a7xjXVOZUWWrrpIZzJJ5S.S', 'pelanggan', NULL, '2026-02-12 21:16:00', NULL),
(15, 'User 15', 'user15@gmail.com', NULL, '$2y$12$Z9.iGl9w3viGdgywCpdUDefIkJqodpeBRw5tTdWZEb1PAJOZ6HAEq', 'pelanggan', NULL, '2026-02-12 21:16:01', NULL),
(16, 'User 16', 'user16@gmail.com', NULL, '$2y$12$s9Lr7MB4J9iYbxDTCMXCoeM.B2BwYIXHUDRA7qtpfjFtozC.tWLWy', 'pelanggan', NULL, '2026-02-12 21:16:01', NULL),
(17, 'User 17', 'user17@gmail.com', NULL, '$2y$12$H2p81AzshHU6rmGAvXaXgeE/jSka32xo0ks.zU2oOhI2y3wub26be', 'pelanggan', NULL, '2026-02-12 21:16:02', NULL),
(18, 'User 18', 'user18@gmail.com', NULL, '$2y$12$ioxf.ah7EZ36tqZJqeq/WerUpkmYYnKVUMTl8WUTer01CgjK/yHAa', 'pelanggan', NULL, '2026-02-12 21:16:02', NULL),
(19, 'User 19', 'user19@gmail.com', NULL, '$2y$12$dgFUhYPR43JmlBXC03xdcOiIxp9szjpE9wCdaDdgXI29HaHx9rJsu', 'pelanggan', NULL, '2026-02-12 21:16:02', NULL),
(20, 'User 20', 'user20@gmail.com', NULL, '$2y$12$FPM875cvBA/b4RjcL3IamegASIgqG24nL/UBBliUQWPPmB2P4MD0i', 'pelanggan', NULL, '2026-02-12 21:16:03', NULL),
(22, 'Budi Santoso', 'budi.apoteker@gmail.com', NULL, '$2y$12$aNuJox0TM0ZKpr3CuGgrfe/cnKMEB8KZpuMImbT4LTDapQxnLPsqK', 'apoteker', NULL, '2026-02-13 01:26:09', '2026-02-13 01:26:09'),
(23, 'Siti Aminah', 'siti.aminah@gmail.com', NULL, '$2y$12$c9piaQlNmqOcoWan7F9xuul3KOHs/Inzz08CpRDR3Vw7FArYyDVoG', 'apoteker', NULL, '2026-02-13 01:30:17', '2026-02-13 01:30:17'),
(24, 'Ahmad Hidayat', 'ahmad.hidayat@gmail.com', NULL, '$2y$12$X/Zv8vIH/dlPi.hg1CG8j.sAc.6WRfTmaDD7N8D/v0OipnuKPrji6', 'apoteker', NULL, '2026-02-13 01:34:38', '2026-02-13 01:34:38'),
(29, 'Pelanggan 1', 'mutiara4yu.czxzxzd@gmail.com', NULL, '$2y$12$cU5.96ziij7N7o76MepHrOs1E/Ml2SQPKl3tHLzmMOSQkhVulqQlm', 'pelanggan', NULL, '2026-02-13 06:17:18', '2026-02-13 06:17:18'),
(30, 'kukis', 'mutiara4yu.aaacd@gmail.com', NULL, '$2y$12$Wuj6PyqeNNvDEbRXd5faSu7fVrIDEJWiyUZI8yRPMvBFGdRRjcRiC', 'pelanggan', NULL, '2026-02-13 06:17:37', '2026-02-13 06:17:37'),
(31, 'candra', 'audie67@example.net', NULL, '$2y$12$In9JMDyDeuk.aaAX4TlzX.gzMEIthAH4orXN3bn7jOfro.OQgpANC', 'pelanggan', NULL, '2026-02-13 07:15:34', '2026-02-13 07:15:34');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `apotekers`
--
ALTER TABLE `apotekers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `apotekers_user_id_unique` (`user_id`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `pembelians`
--
ALTER TABLE `pembelians`
  ADD PRIMARY KEY (`nota`);

--
-- Indeks untuk tabel `pembelian_details`
--
ALTER TABLE `pembelian_details`
  ADD PRIMARY KEY (`nota`,`kd_obat`);

--
-- Indeks untuk tabel `penjualans`
--
ALTER TABLE `penjualans`
  ADD PRIMARY KEY (`nota`);

--
-- Indeks untuk tabel `penjualan_details`
--
ALTER TABLE `penjualan_details`
  ADD PRIMARY KEY (`nota`,`kd_obat`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `tabel_obats`
--
ALTER TABLE `tabel_obats`
  ADD PRIMARY KEY (`kd_obat`),
  ADD KEY `tabel_obats_kd_supplier_foreign` (`kd_supplier`);

--
-- Indeks untuk tabel `tabel_pelanggans`
--
ALTER TABLE `tabel_pelanggans`
  ADD PRIMARY KEY (`kd_pelanggan`),
  ADD KEY `tabel_pelanggans_id_user_foreign` (`id_user`);

--
-- Indeks untuk tabel `tabel_supliers`
--
ALTER TABLE `tabel_supliers`
  ADD PRIMARY KEY (`kd_supplier`);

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
-- AUTO_INCREMENT untuk tabel `apotekers`
--
ALTER TABLE `apotekers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `apotekers`
--
ALTER TABLE `apotekers`
  ADD CONSTRAINT `apotekers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tabel_obats`
--
ALTER TABLE `tabel_obats`
  ADD CONSTRAINT `tabel_obats_kd_supplier_foreign` FOREIGN KEY (`kd_supplier`) REFERENCES `tabel_supliers` (`kd_supplier`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tabel_pelanggans`
--
ALTER TABLE `tabel_pelanggans`
  ADD CONSTRAINT `tabel_pelanggans_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
