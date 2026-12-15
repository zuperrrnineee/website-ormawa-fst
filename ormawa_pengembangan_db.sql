-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Waktu pembuatan: 15 Des 2026 pada 10.40
-- Versi server: 10.4.28-MariaDB
-- Versi PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ormawa_pengembangan_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `aspirasis`
--

CREATE TABLE `aspirasis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `kategori` varchar(255) NOT NULL,
  `isi_aspirasi` text NOT NULL,
  `status` enum('menunggu','diproses','selesai') NOT NULL DEFAULT 'menunggu',
  `balasan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `aspirasis`
--

INSERT INTO `aspirasis` (`id`, `nama`, `email`, `kategori`, `isi_aspirasi`, `status`, `balasan`, `created_at`, `updated_at`) VALUES
(2, 'Anonim', NULL, 'Fasilitas', 'butuh ac', 'menunggu', NULL, '2026-11-23 02:43:25', '2026-11-23 02:43:25'),
(3, 'Anonim', NULL, 'Sosial', 'Halo', 'menunggu', 'Iya', '2026-11-23 04:41:01', '2026-11-23 04:41:47');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cobas`
--

CREATE TABLE `cobas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kegiatan`
--

CREATE TABLE `kegiatan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ormawa_id` bigint(20) UNSIGNED NOT NULL,
  `nama_kegiatan` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `link_daftar` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(1, '2014_10_12_100000_create_password_resets_table', 1),
(2, '2019_08_19_000000_create_failed_jobs_table', 1),
(3, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(4, '2025_06_08_101149_create_ormawa_table', 1),
(5, '2025_06_08_101150_create_users_table', 1),
(6, '2025_06_08_101619_create_pengurus_table', 1),
(7, '2025_06_08_101620_create_kegiatan_table', 1),
(8, '2025_10_08_083932_create_cobas_table', 1),
(9, '2026_11_23_061315_create_pendaftaran_anggotas_table', 2),
(10, '2026_11_23_091023_create_aspirasis_table', 3),
(11, '2026_11_23_094650_create_pertanyaans_table', 4),
(12, '2026_11_28_111334_add_role_to_users_table', 5);

-- --------------------------------------------------------

--
-- Struktur dari tabel `ormawa`
--

CREATE TABLE `ormawa` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `singkatan` varchar(20) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `deskripsi` text NOT NULL,
  `visi` text NOT NULL,
  `misi` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `ormawa`
--

INSERT INTO `ormawa` (`id`, `nama`, `singkatan`, `logo`, `deskripsi`, `visi`, `misi`, `created_at`, `updated_at`) VALUES
(1, 'Badan Eksekutif Mahasiswa Fakultas Sains & Teknologi', 'bem fst', 'logoKABINET.jpg', '-', '-', '-', '2026-11-22 23:09:29', '2026-11-22 23:09:29'),
(2, 'Himpunan Mahasiswa Informatika', 'hmif', 'logoHMIF.jpg', 'Forza IT', '-', '-', '2026-11-22 23:09:29', '2026-11-22 23:09:29'),
(3, 'Himpunan Mahasiswa Elektro', 'hmte', 'logoHMTE.jpg', '-', '-', '-', '2026-11-22 23:09:29', '2026-11-22 23:09:29'),
(4, 'Himpunan Mahasiswa Matematika', 'hmm', 'logoHMM.jpg', '-', '-', '-', '2026-11-22 23:09:29', '2026-11-22 23:09:29'),
(5, 'Keluarga Mahasiswa Teknik Mesin', 'kmtm', 'logoKMTM.jpg', '-', '-', '-', '2026-11-22 23:09:29', '2026-11-22 23:09:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pendaftaran_anggotas`
--

CREATE TABLE `pendaftaran_anggotas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ormawa_id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `nim` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `no_whatsapp` varchar(255) NOT NULL,
  `alasan` text NOT NULL,
  `status` enum('pending','diterima','ditolak') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pendaftaran_anggotas`
--

INSERT INTO `pendaftaran_anggotas` (`id`, `ormawa_id`, `nama`, `nim`, `email`, `no_whatsapp`, `alasan`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'hendra', '255314137', 'hendratester@gmail.com', '08XXXXXXXXXXX', 'Karena ingin menjadi bagian anggota', 'diterima', '2026-11-22 23:55:19', '2026-11-23 00:16:00'),
(2, 2, 'hendra', '255314137', 'hendratester@gmail.com', '08XXXXXXXXXXX', 'ingin menjadi bagian dari anggota himpunan', 'pending', '2026-11-23 02:37:47', '2026-11-23 02:37:47'),
(3, 2, 'hendra', '225314137', 'hendratester@gmail.com', '08XXXXXXXXXXX', 'Ingin me jadi anggota himpunan', 'diterima', '2026-11-23 03:50:00', '2026-11-23 03:55:33'),
(6, 2, 'anggota infor', '123456789', 'tester@gmail.com', '08XXXXXXXXXXX', 'P', 'pending', '2026-11-30 00:33:24', '2026-11-30 00:33:24'),
(7, 3, 'anggota elektro', '123456789', 'tester@gmail.com', '08XXXXXXXXXXX', 'P', 'pending', '2026-11-30 00:33:48', '2026-11-30 00:33:48'),
(8, 4, 'anggota matematika', '123456789', 'tester@gmail.com', '08XXXXXXXXXXX', 'P', 'pending', '2026-11-30 00:34:17', '2026-11-30 00:34:17'),
(9, 5, 'anggota mesin', '12345678', 'tester@gmail.com', '08XXXXXXXXXXX', 'P', 'pending', '2026-11-30 00:34:44', '2026-11-30 00:34:44');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengurus`
--

CREATE TABLE `pengurus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ormawa_id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jabatan` varchar(100) NOT NULL,
  `foto` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pertanyaans`
--

CREATE TABLE `pertanyaans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `subjek` varchar(255) NOT NULL,
  `isi_pertanyaan` text NOT NULL,
  `jawaban` text DEFAULT NULL,
  `status` enum('menunggu','dijawab') NOT NULL DEFAULT 'menunggu',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pertanyaans`
--

INSERT INTO `pertanyaans` (`id`, `nama`, `email`, `subjek`, `isi_pertanyaan`, `jawaban`, `status`, `created_at`, `updated_at`) VALUES
(1, 'hendra', 'hendratester@gmail.com', 'Nanya', 'haloo?', 'iya?', 'dijawab', '2026-11-23 03:06:35', '2026-11-23 03:07:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'pengurus_bemf',
  `ormawa_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `ormawa_id`, `created_at`, `updated_at`) VALUES
(1, 'hendra', '$2y$10$aq3jgwcbgAtVDE5XYQ7oJuFaQxUH1AYcihjPGYeWf7xyfdyWk/rjO', 'pengurus_bemf', 1, '2026-11-22 23:09:29', '2026-11-22 23:09:29');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `aspirasis`
--
ALTER TABLE `aspirasis`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `cobas`
--
ALTER TABLE `cobas`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `kegiatan`
--
ALTER TABLE `kegiatan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kegiatan_ormawa_id_foreign` (`ormawa_id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `ormawa`
--
ALTER TABLE `ormawa`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `pendaftaran_anggotas`
--
ALTER TABLE `pendaftaran_anggotas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pendaftaran_anggotas_ormawa_id_foreign` (`ormawa_id`);

--
-- Indeks untuk tabel `pengurus`
--
ALTER TABLE `pengurus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengurus_ormawa_id_foreign` (`ormawa_id`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `pertanyaans`
--
ALTER TABLE `pertanyaans`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD KEY `users_ormawa_id_foreign` (`ormawa_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `aspirasis`
--
ALTER TABLE `aspirasis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `cobas`
--
ALTER TABLE `cobas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kegiatan`
--
ALTER TABLE `kegiatan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `ormawa`
--
ALTER TABLE `ormawa`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `pendaftaran_anggotas`
--
ALTER TABLE `pendaftaran_anggotas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `pengurus`
--
ALTER TABLE `pengurus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pertanyaans`
--
ALTER TABLE `pertanyaans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `kegiatan`
--
ALTER TABLE `kegiatan`
  ADD CONSTRAINT `kegiatan_ormawa_id_foreign` FOREIGN KEY (`ormawa_id`) REFERENCES `ormawa` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pendaftaran_anggotas`
--
ALTER TABLE `pendaftaran_anggotas`
  ADD CONSTRAINT `pendaftaran_anggotas_ormawa_id_foreign` FOREIGN KEY (`ormawa_id`) REFERENCES `ormawa` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pengurus`
--
ALTER TABLE `pengurus`
  ADD CONSTRAINT `pengurus_ormawa_id_foreign` FOREIGN KEY (`ormawa_id`) REFERENCES `ormawa` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ormawa_id_foreign` FOREIGN KEY (`ormawa_id`) REFERENCES `ormawa` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
