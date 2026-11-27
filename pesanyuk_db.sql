-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 27 Nov 2026 pada 02.31
-- Versi server: 10.11.16-MariaDB
-- Versi PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `pesanyuk_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_pesanan`
--

CREATE TABLE `detail_pesanan` (
  `id` int(11) NOT NULL,
  `pesanan_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `nama_menu` varchar(120) NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `detail_pesanan`
--

INSERT INTO `detail_pesanan` (`id`, `pesanan_id`, `menu_id`, `nama_menu`, `harga`, `jumlah`, `subtotal`) VALUES
(1, 1, 1, 'Nasi Goreng Kampung', 18000.00, 2, 36000.00),
(2, 1, 4, 'Tahu Crispy', 10000.00, 2, 20000.00),
(3, 2, 2, 'Ayam Geprek Sambal Ijo', 20000.00, 1, 20000.00),
(4, 2, 5, 'Es Teh Manis', 5000.00, 1, 5000.00),
(5, 3, 7, 'Kopi Susu Senja', 22000.00, 2, 44000.00),
(6, 3, 9, 'Croissant Butter', 25000.00, 1, 25000.00),
(7, 4, 1, 'Nasi Goreng Kampung', 18000.00, 1, 18000.00),
(8, 4, 3, 'Mie Ayam Bakso', 15000.00, 1, 15000.00),
(9, 4, 4, 'Tahu Crispy', 10000.00, 2, 20000.00),
(10, 5, 2, 'Ayam Geprek Sambal Ijo', 20000.00, 2, 40000.00),
(11, 5, 5, 'Es Teh Manis', 5000.00, 2, 10000.00),
(12, 6, 1, 'Nasi Goreng Kampung', 18000.00, 2, 36000.00),
(13, 6, 6, 'Jus Alpukat', 12000.00, 1, 12000.00),
(14, 7, 8, 'Americano', 18000.00, 1, 18000.00),
(15, 7, 10, 'Matcha Latte', 24000.00, 1, 24000.00),
(16, 8, 3, 'Mie Ayam Bakso', 15000.00, 1, 15000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id` int(11) NOT NULL,
  `nama` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id`, `nama`) VALUES
(3, 'Camilan'),
(1, 'Makanan'),
(2, 'Minuman');

-- --------------------------------------------------------

--
-- Struktur dari tabel `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `umkm_id` int(11) NOT NULL,
  `kategori_id` int(11) NOT NULL,
  `nama_menu` varchar(120) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `harga` decimal(12,2) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `foto` varchar(255) DEFAULT NULL,
  `tersedia` tinyint(1) NOT NULL DEFAULT 1,
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `menu`
--

INSERT INTO `menu` (`id`, `umkm_id`, `kategori_id`, `nama_menu`, `deskripsi`, `harga`, `stok`, `foto`, `tersedia`, `dibuat_pada`) VALUES
(1, 1, 1, 'Nasi Goreng Kampung', 'Nasi goreng dengan telur, ayam, dan sambal bawang.', 18000.00, 40, 'uploads/menu/warung-nasi-goreng-kampung.png', 1, '2026-11-01 14:40:54'),
(2, 1, 1, 'Ayam Geprek Sambal Ijo', 'Ayam crispy digeprek sambal ijo, plus nasi hangat.', 20000.00, 35, 'uploads/menu/warung-ayam-geprek-sambal-ijo.png', 1, '2026-11-01 14:40:54'),
(3, 1, 1, 'Mie Ayam Bakso', 'Mie ayam gurih dengan bakso sapi dan pangsit.', 15000.00, 30, 'uploads/menu/warung-mie-ayam-bakso.png', 1, '2026-11-01 14:40:54'),
(4, 1, 3, 'Tahu Crispy', 'Tahu goreng renyah dengan bumbu tabur.', 10000.00, 50, 'uploads/menu/warung-tahu-crispy.png', 1, '2026-11-01 14:40:54'),
(5, 1, 2, 'Es Teh Manis', 'Teh manis dingin, segar untuk menemani makan.', 5000.00, 100, 'uploads/menu/warung-es-teh-manis.png', 1, '2026-11-01 14:40:54'),
(6, 1, 2, 'Jus Alpukat', 'Alpukat segar dengan susu dan sedikit gula.', 12000.00, 25, 'uploads/menu/warung-jus-alpukat.png', 1, '2026-11-01 14:40:54'),
(7, 2, 2, 'Kopi Susu Senja', 'Espresso, susu segar, dan gula aren.', 22000.00, 40, 'uploads/menu/kopi-kopi-susu-senja.png', 1, '2026-11-01 14:40:54'),
(8, 2, 2, 'Americano', 'Kopi hitam manual brew, disajikan dingin.', 18000.00, 30, 'uploads/menu/kopi-americano.png', 1, '2026-11-01 14:40:54'),
(9, 2, 3, 'Croissant Butter', 'Croissant panggang dengan mentega premium.', 25000.00, 15, 'uploads/menu/kopi-croissant-butter.png', 1, '2026-11-01 14:40:54'),
(10, 2, 2, 'Matcha Latte', 'Matcha Jepang dengan susu creamy.', 24000.00, 25, 'uploads/menu/kopi-matcha-latte.png', 1, '2026-11-01 14:40:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id` int(11) NOT NULL,
  `pesanan_id` int(11) NOT NULL,
  `metode` enum('TRANSFER_BANK','E_WALLET','QRIS') NOT NULL,
  `jumlah` decimal(12,2) NOT NULL,
  `status` enum('MENUNGGU','LUNAS','GAGAL') NOT NULL DEFAULT 'MENUNGGU',
  `referensi` varchar(60) DEFAULT NULL,
  `dibayar_pada` datetime DEFAULT NULL,
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pembayaran`
--

INSERT INTO `pembayaran` (`id`, `pesanan_id`, `metode`, `jumlah`, `status`, `referensi`, `dibayar_pada`, `dibuat_pada`) VALUES
(1, 1, 'QRIS', 56000.00, 'LUNAS', 'PAY-DEMO-1', '2026-11-01 14:17:00', '2026-11-01 14:15:00'),
(2, 2, 'E_WALLET', 25000.00, 'LUNAS', 'PAY-DEMO-2', '2026-11-01 14:32:00', '2026-11-01 14:30:00'),
(3, 3, 'TRANSFER_BANK', 69000.00, 'LUNAS', 'PAY-DEMO-3', '2026-10-31 15:22:00', '2026-10-31 15:20:00'),
(4, 4, 'QRIS', 53000.00, 'LUNAS', 'PAY-DEMO-4', '2026-10-30 12:07:00', '2026-10-30 12:05:00'),
(5, 5, 'E_WALLET', 50000.00, 'LUNAS', 'PAY-DEMO-5', '2026-10-29 19:42:00', '2026-10-29 19:40:00'),
(6, 6, 'TRANSFER_BANK', 48000.00, 'LUNAS', 'PAY-DEMO-6', '2026-10-28 11:17:00', '2026-10-28 11:15:00'),
(7, 7, 'QRIS', 42000.00, 'LUNAS', 'PAY-DEMO-7', '2026-10-27 16:32:00', '2026-10-27 16:30:00'),
(8, 8, 'E_WALLET', 15000.00, 'GAGAL', NULL, NULL, '2026-10-26 13:00:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengguna`
--

CREATE TABLE `pengguna` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('ADMIN','PENJUAL','PELANGGAN') NOT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengguna`
--

INSERT INTO `pengguna` (`id`, `nama`, `email`, `password_hash`, `role`, `aktif`, `dibuat_pada`) VALUES
(1, 'Admin PesanYuk', 'admin@pesanyuk.id', 'pbkdf2$120000$5JsH6SSKqKRn6r3UDcRmxw==$/h9825VhRF6hkdvQzKCMnjRTFwgy5901ut9O9JDch+Y=', 'ADMIN', 1, '2026-11-01 14:40:54'),
(2, 'Sari Wulandari', 'warung@pesanyuk.id', 'pbkdf2$120000$+4YSV8raPjYsmPkJc6gQEA==$kxCUhNjZQ8taWMlAFbQfwzOf9TCLtgvoxjZ/vBr5Fyg=', 'PENJUAL', 1, '2026-11-01 14:40:54'),
(3, 'Dimas Pratama', 'kopi@pesanyuk.id', 'pbkdf2$120000$BiC73C4dHdXjJ+TVEG5ePQ==$DgB9Uw4OlCfZXg88/ksw0V1j0WaUe3Bfr3nmd727O+0=', 'PENJUAL', 1, '2026-11-01 14:40:54'),
(4, 'Rina Marlina', 'rina@pesanyuk.id', 'pbkdf2$120000$mWzlY9FcohXQGnVHY1qRVA==$mRO405F7bv8oJXIsVsPfQ42BGa9E44hUPhrq/qw0DX4=', 'PENJUAL', 1, '2026-11-01 14:40:54'),
(5, 'Muhammad Fadhlan Ikhsani', 'pelanggan@pesanyuk.id', 'pbkdf2$120000$AJQqjKK/HEeRf7mU8dPFcw==$VpZBICG5Mf79OJJOJhVvMPdoOF+YwcgCbwXWmPEzvSo=', 'PELANGGAN', 1, '2026-11-01 14:40:54'),
(6, 'Nadia Putri', 'nadia@pesanyuk.id', 'pbkdf2$120000$AbIA5AHAZGTtj6sMBxl8bg==$cT0Q0NPiaETJgw1GHjqjQAihK1C63tJaw65qMy6+ce0=', 'PELANGGAN', 1, '2026-11-01 14:40:54'),
(7, 'Muhammad Fadhlan Imhsani', 'fadhlanikhsani@mail.com', 'pbkdf2$120000$TM+B50+1VHuWnGmtsf7Z4g==$tMbBI5/YJ2HBPpZbRATwQBdolBoh+u6Yq4y/wPK9L/M=', 'PELANGGAN', 0, '2026-11-01 15:04:58'),
(8, 'Muhammad Fadhlan Imhsani', 'fadlanikhsani@mail.com', 'pbkdf2$120000$h84GH2cNUyK0z0xJrvenxQ==$RLcxzpo5cUysfF4tlp4nQdXf6PTAqahtfkikGOwzeUA=', 'PELANGGAN', 0, '2026-11-01 15:05:14');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pesanan`
--

CREATE TABLE `pesanan` (
  `id` int(11) NOT NULL,
  `kode` varchar(30) NOT NULL,
  `pelanggan_id` int(11) NOT NULL,
  `umkm_id` int(11) NOT NULL,
  `jenis` enum('AMBIL_SENDIRI','PENGANTARAN') NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `status` enum('MENUNGGU','DIPROSES','SIAP','SELESAI','DIBATALKAN') NOT NULL DEFAULT 'MENUNGGU',
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp(),
  `diperbarui_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pesanan`
--

INSERT INTO `pesanan` (`id`, `kode`, `pelanggan_id`, `umkm_id`, `jenis`, `alamat`, `catatan`, `subtotal`, `status`, `dibuat_pada`, `diperbarui_pada`) VALUES
(1, 'PY-DEMO-001', 5, 1, 'PENGANTARAN', 'Jl. Kenanga No. 21, Depok', 'Sambal dipisah ya, terima kasih.', 56000.00, 'SIAP', '2026-11-01 14:15:00', '2026-11-01 15:22:50'),
(2, 'PY-DEMO-002', 6, 1, 'AMBIL_SENDIRI', NULL, 'Diambil sekitar jam 12.', 25000.00, 'SIAP', '2026-11-01 14:30:00', '2026-11-01 15:22:00'),
(3, 'PY-DEMO-003', 6, 2, 'AMBIL_SENDIRI', NULL, NULL, 69000.00, 'SELESAI', '2026-10-31 15:20:00', '2026-10-31 15:20:00'),
(4, 'PY-DEMO-004', 5, 1, 'PENGANTARAN', 'Jl. Kenanga No. 21, Depok', NULL, 53000.00, 'SELESAI', '2026-10-30 12:05:00', '2026-10-30 12:05:00'),
(5, 'PY-DEMO-005', 5, 1, 'AMBIL_SENDIRI', NULL, NULL, 50000.00, 'SELESAI', '2026-10-29 19:40:00', '2026-10-29 19:40:00'),
(6, 'PY-DEMO-006', 6, 1, 'PENGANTARAN', 'Jl. Mawar No. 7, Depok', NULL, 48000.00, 'SELESAI', '2026-10-28 11:15:00', '2026-10-28 11:15:00'),
(7, 'PY-DEMO-007', 5, 2, 'AMBIL_SENDIRI', NULL, 'Less sugar.', 42000.00, 'SELESAI', '2026-10-27 16:30:00', '2026-10-27 16:30:00'),
(8, 'PY-DEMO-008', 6, 1, 'AMBIL_SENDIRI', NULL, NULL, 15000.00, 'DIBATALKAN', '2026-10-26 13:00:00', '2026-10-26 13:00:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `umkm`
--

CREATE TABLE `umkm` (
  `id` int(11) NOT NULL,
  `pengguna_id` int(11) NOT NULL,
  `nama_umkm` varchar(120) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `telepon` varchar(30) DEFAULT NULL,
  `status` enum('PENDING','TERVERIFIKASI','DITANGGUHKAN') NOT NULL DEFAULT 'PENDING',
  `dibuat_pada` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `umkm`
--

INSERT INTO `umkm` (`id`, `pengguna_id`, `nama_umkm`, `deskripsi`, `alamat`, `telepon`, `status`, `dibuat_pada`) VALUES
(1, 2, 'Warung Bu Sari', 'Masakan rumahan khas Depok dengan sambal ijo andalan.', 'Jl. Margonda Raya No. 12, Depok', '0812-3456-7890', 'TERVERIFIKASI', '2026-11-01 14:40:54'),
(2, 3, 'Kedai Kopi Senja', 'Kopi manual brew dan pastry untuk teman sore.', 'Jl. Kemang Raya No. 8, Jakarta Selatan', '0813-2233-4455', 'TERVERIFIKASI', '2026-11-01 14:40:54'),
(3, 4, 'Dapur Rina', 'Kue basah dan camilan tradisional.', 'Jl. Kukusan Teknik No. 3, Depok', '0857-8899-1122', 'TERVERIFIKASI', '2026-11-01 14:40:54');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_detail_pesanan` (`pesanan_id`),
  ADD KEY `fk_detail_menu` (`menu_id`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama` (`nama`);

--
-- Indeks untuk tabel `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_menu_umkm` (`umkm_id`),
  ADD KEY `fk_menu_kategori` (`kategori_id`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pesanan_id` (`pesanan_id`);

--
-- Indeks untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode` (`kode`),
  ADD KEY `idx_pesanan_pelanggan` (`pelanggan_id`),
  ADD KEY `idx_pesanan_umkm` (`umkm_id`),
  ADD KEY `idx_pesanan_tanggal` (`dibuat_pada`);

--
-- Indeks untuk tabel `umkm`
--
ALTER TABLE `umkm`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_umkm_pengguna` (`pengguna_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=97;

--
-- AUTO_INCREMENT untuk tabel `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `umkm`
--
ALTER TABLE `umkm`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD CONSTRAINT `fk_detail_menu` FOREIGN KEY (`menu_id`) REFERENCES `menu` (`id`),
  ADD CONSTRAINT `fk_detail_pesanan` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `menu`
--
ALTER TABLE `menu`
  ADD CONSTRAINT `fk_menu_kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `fk_menu_umkm` FOREIGN KEY (`umkm_id`) REFERENCES `umkm` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `fk_pembayaran_pesanan` FOREIGN KEY (`pesanan_id`) REFERENCES `pesanan` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `fk_pesanan_pelanggan` FOREIGN KEY (`pelanggan_id`) REFERENCES `pengguna` (`id`),
  ADD CONSTRAINT `fk_pesanan_umkm` FOREIGN KEY (`umkm_id`) REFERENCES `umkm` (`id`);

--
-- Ketidakleluasaan untuk tabel `umkm`
--
ALTER TABLE `umkm`
  ADD CONSTRAINT `fk_umkm_pengguna` FOREIGN KEY (`pengguna_id`) REFERENCES `pengguna` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
