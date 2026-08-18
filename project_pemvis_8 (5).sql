-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 17 Jul 2024 pada 15.35
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project_pemvis_8`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `kas`
--

CREATE TABLE `kas` (
  `id_kas` int(11) NOT NULL,
  `nama_admin` varchar(255) NOT NULL,
  `sumber_kas_masuk` varchar(255) NOT NULL,
  `jumlah_kas_masuk` decimal(10,2) NOT NULL,
  `sumber_kas_keluar` varchar(255) NOT NULL,
  `jumlah_kas_keluar` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kas`
--

INSERT INTO `kas` (`id_kas`, `nama_admin`, `sumber_kas_masuk`, `jumlah_kas_masuk`, `sumber_kas_keluar`, `jumlah_kas_keluar`) VALUES
(4, 'admin B', 'Sumber A', 3000.00, 'Kategori B', 50000.00),
(5, 'admin A', 'Sumber B', 4000.00, 'Kategori C', 90000.00),
(6, 'admin A', 'Sumber C', 5000.00, 'kategori D', 10000.00),
(7, 'admin B', 'Sumber A', 3000.00, 'Kategori B', 50000.00),
(8, 'admin A', 'Sumber B', 4000.00, 'Kategori C', 90000.00),
(9, 'admin A', 'Sumber C', 5000.00, 'kategori D', 10000.00),
(10, 'admin B', 'Sumber A', 3000.00, 'Kategori B', 50000.00),
(11, 'admin A', 'Sumber B', 4000.00, 'Kategori C', 90000.00),
(12, 'admin A', 'Sumber C', 5000.00, 'kategori D', 10000.00),
(13, 'admin B', 'Sumber A', 3000.00, 'Kategori B', 50000.00),
(14, 'admin A', 'Sumber B', 4000.00, 'Kategori C', 90000.00),
(15, 'admin A', 'Sumber C', 5000.00, 'kategori D', 10000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `orders`
--

CREATE TABLE `orders` (
  `OrderID` int(10) UNSIGNED NOT NULL,
  `Date` date DEFAULT NULL,
  `TotalAmount` float(10,2) DEFAULT NULL,
  `TotalCost` float(10,2) DEFAULT NULL,
  `TotalProfit` float(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `orders`
--

INSERT INTO `orders` (`OrderID`, `Date`, `TotalAmount`, `TotalCost`, `TotalProfit`) VALUES
(39110, '2023-01-21', 38.00, 19.00, 19.00),
(39111, '2023-02-21', 207.00, 114.00, 93.00),
(39112, '2023-03-21', 119.00, 1.00, 118.00),
(39113, '2023-04-21', 166.00, 96.00, 70.00),
(39114, '2023-05-21', 88.00, 22.00, 66.00),
(39115, '2023-06-21', 189.00, 54.00, 135.00),
(39116, '2023-07-21', 39.00, 1.00, 38.00),
(39117, '2023-08-21', 20.00, 4.00, 16.00),
(39118, '2023-09-21', 138.00, 3.00, 135.00),
(39119, '2023-10-22', 14.00, 10.00, 4.00),
(39120, '2023-11-22', 176.00, 47.00, 129.00),
(39121, '2023-12-22', 119.00, 31.00, 88.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pendapatan`
--

CREATE TABLE `pendapatan` (
  `id_pendapatan` int(11) NOT NULL,
  `nama_admin` varchar(255) NOT NULL,
  `tanggal` date NOT NULL,
  `sumber_pendapatan` varchar(255) NOT NULL,
  `jumlah_pendapatan` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pendapatan`
--

INSERT INTO `pendapatan` (`id_pendapatan`, `nama_admin`, `tanggal`, `sumber_pendapatan`, `jumlah_pendapatan`) VALUES
(4, 'admin A', '2024-05-17', 'Sumber A', 20000.00),
(5, 'admin A', '2024-05-17', 'Sumber B', 20000.00),
(6, 'admin A', '2024-05-17', 'Sumber C', 20000.00),
(7, 'admin A', '2024-05-17', 'Sumber D', 20000.00),
(8, 'admin A', '2024-05-17', 'Sumber A', 20000.00),
(9, 'admin B', '2024-05-18', 'Sumber B', 50000.00),
(10, 'admin A', '2024-05-19', 'Sumber C', 90000.00),
(11, 'admin A', '2024-05-30', 'Sumber D', 10000.00),
(12, 'admin A', '2024-06-17', 'Sumber A', 20000.00),
(13, 'admin B', '2024-06-18', 'Sumber B', 50000.00),
(14, 'admin A', '2024-06-19', 'Sumber C', 90000.00),
(15, 'admin A', '2024-06-30', 'Sumber D', 10000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengeluaran`
--

CREATE TABLE `pengeluaran` (
  `id_pengeluaran` int(11) NOT NULL,
  `nama_admin` varchar(255) NOT NULL,
  `tanggal_pengeluaran` date NOT NULL,
  `kategori_pengeluaran` varchar(255) NOT NULL,
  `jumlah_pengeluaran` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengeluaran`
--

INSERT INTO `pengeluaran` (`id_pengeluaran`, `nama_admin`, `tanggal_pengeluaran`, `kategori_pengeluaran`, `jumlah_pengeluaran`) VALUES
(5, 'admin A', '2024-05-17', 'Kategori A', 20000.00),
(6, 'admin B', '2024-05-18', 'Kategori B', 50000.00),
(7, 'admin A', '2024-05-19', 'Kategori C', 90000.00),
(8, 'admin A', '2024-05-30', 'kategori D', 10000.00),
(9, 'admin A', '2024-06-17', 'Kategori A', 20000.00),
(10, 'admin B', '2024-06-18', 'Kategori B', 50000.00),
(11, 'admin A', '2024-06-19', 'Kategori C', 90000.00),
(12, 'admin A', '2024-06-30', 'kategori D', 10000.00),
(13, 'admin B', '2024-07-18', 'Kategori B', 50000.00),
(14, 'admin A', '2024-07-19', 'Kategori C', 90000.00),
(15, 'admin A', '2024-07-30', 'kategori D', 10000.00),
(16, 'admin B', '2024-08-18', 'Kategori B', 50000.00),
(17, 'admin A', '2024-08-19', 'Kategori C', 90000.00),
(18, 'admin A', '2024-08-30', 'kategori D', 10000.00),
(19, 'admin B', '2024-09-18', 'Kategori B', 50000.00),
(20, 'admin A', '2024-09-19', 'Kategori C', 90000.00),
(21, 'admin A', '2024-10-30', 'kategori D', 10000.00),
(22, 'admin B', '2024-10-18', 'Kategori B', 50000.00),
(23, 'admin A', '2024-10-19', 'Kategori C', 90000.00),
(24, 'admin A', '2024-11-30', 'kategori D', 10000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `piutang`
--

CREATE TABLE `piutang` (
  `id_piutang` int(11) NOT NULL,
  `nama_admin` varchar(255) NOT NULL,
  `tanggal_bayar` date NOT NULL,
  `pinjaman_atas_nama` varchar(255) NOT NULL,
  `penerima_piutang` varchar(255) NOT NULL,
  `jumlah_piutang` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `piutang`
--

INSERT INTO `piutang` (`id_piutang`, `nama_admin`, `tanggal_bayar`, `pinjaman_atas_nama`, `penerima_piutang`, `jumlah_piutang`) VALUES
(3, 'admin A', '2024-05-17', 'atas nama A', 'penerima A', 20000.00),
(4, 'admin B', '2024-05-18', 'atas nama A', 'penerima B', 50000.00),
(5, 'admin A', '2024-05-19', 'atas nama D', 'penerima C', 90000.00),
(6, 'admin A', '2024-05-30', 'atas nama A', 'penerima D', 10000.00),
(7, 'admin A', '2024-06-17', 'atas nama F', 'penerima A', 20000.00),
(8, 'admin B', '2024-06-18', 'atas nama E', 'penerima B', 50000.00),
(9, 'admin A', '2024-06-19', 'atas nama G', 'penerima C', 90000.00),
(10, 'admin A', '2024-06-30', 'atas nama F', 'penerima D', 10000.00),
(11, 'admin A', '2024-07-17', 'atas nama D', 'penerima A', 20000.00),
(12, 'admin B', '2024-07-18', 'atas nama C', 'penerima B', 50000.00),
(13, 'admin A', '2024-07-19', 'atas nama A', 'penerima C', 90000.00),
(14, 'admin A', '2024-07-30', 'atas nama B', 'penerima D', 10000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_admin`
--

CREATE TABLE `tb_admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama_admin` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_admin`
--

INSERT INTO `tb_admin` (`id`, `username`, `password`, `nama_admin`) VALUES
(1, 'admin', 'sss', 'admin1'),
(2, 'admin1', 'admin1', 'admina'),
(4, 'adminb', 'adminb', 'adminb');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_manajer`
--

CREATE TABLE `tb_manajer` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_manajer`
--

INSERT INTO `tb_manajer` (`id`, `username`, `password`) VALUES
(1, 'manager', '1d0258c2440a8d19e716292b231e3190'),
(2, 'manager2', 'manager2');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_peminjam`
--

CREATE TABLE `tb_peminjam` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `namaPeminjam` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_peminjam`
--

INSERT INTO `tb_peminjam` (`id`, `username`, `password`, `namaPeminjam`) VALUES
(1, 'peminjam', '55f3894bc5fc71fead8412d321c2952c', 'peminjam A'),
(2, 'peminjam2', 'peminjam2', 'peminjam B'),
(5, 'peminjam3', 'peminjam3', 'peminjam D'),
(6, 'peminjam4', 'peminjam4', 'peminjam E'),
(7, 'peminjam5', 'peminjam5', 'peminjam F'),
(9, 'peminjam7', 'peminjam7', 'peminjam D');

-- --------------------------------------------------------

--
-- Struktur dari tabel `utang`
--

CREATE TABLE `utang` (
  `id_utang` int(11) NOT NULL,
  `nama_peminjam` varchar(255) NOT NULL,
  `tanggal_utang` date NOT NULL,
  `pemberi_utang` varchar(255) NOT NULL,
  `jumlah_utang` decimal(10,2) NOT NULL,
  `tenggat_waktu` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `utang`
--

INSERT INTO `utang` (`id_utang`, `nama_peminjam`, `tanggal_utang`, `pemberi_utang`, `jumlah_utang`, `tenggat_waktu`) VALUES
(2, 'admin A', '2024-05-17', 'pemberi A', 20000.00, '2024-06-17'),
(3, 'admin B', '2024-05-18', 'pemberi B', 50000.00, '2024-06-17'),
(4, 'admin A', '2024-05-19', 'pemberi C', 90000.00, '2024-06-17'),
(5, 'admin A', '2024-05-30', 'pemberi D', 10000.00, '2024-06-17'),
(6, 'admin A', '2024-06-17', 'pemberi A', 20000.00, '2024-07-17'),
(7, 'admin B', '2024-06-18', 'pemberi B', 50000.00, '2024-07-17'),
(8, 'admin A', '2024-06-19', 'pemberi C', 90000.00, '2024-07-17'),
(9, 'admin A', '2024-06-30', 'pemberi D', 10000.00, '2024-07-17'),
(10, 'admin A', '2024-07-17', 'pemberi A', 20000.00, '2024-08-17'),
(11, 'admin B', '2024-07-18', 'pemberi B', 50000.00, '2024-08-17'),
(12, 'admin A', '2024-07-19', 'pemberi C', 90000.00, '2024-08-17'),
(13, 'admin A', '2024-08-30', 'pemberi D', 10000.00, '2024-08-17'),
(14, 'admina', '2024-07-17', 'admina', 30000.00, '2024-08-21');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `kas`
--
ALTER TABLE `kas`
  ADD PRIMARY KEY (`id_kas`);

--
-- Indeks untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`OrderID`);

--
-- Indeks untuk tabel `pendapatan`
--
ALTER TABLE `pendapatan`
  ADD PRIMARY KEY (`id_pendapatan`);

--
-- Indeks untuk tabel `pengeluaran`
--
ALTER TABLE `pengeluaran`
  ADD PRIMARY KEY (`id_pengeluaran`);

--
-- Indeks untuk tabel `piutang`
--
ALTER TABLE `piutang`
  ADD PRIMARY KEY (`id_piutang`);

--
-- Indeks untuk tabel `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `tb_manajer`
--
ALTER TABLE `tb_manajer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `tb_peminjam`
--
ALTER TABLE `tb_peminjam`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `utang`
--
ALTER TABLE `utang`
  ADD PRIMARY KEY (`id_utang`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `kas`
--
ALTER TABLE `kas`
  MODIFY `id_kas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `orders`
--
ALTER TABLE `orders`
  MODIFY `OrderID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39134;

--
-- AUTO_INCREMENT untuk tabel `pendapatan`
--
ALTER TABLE `pendapatan`
  MODIFY `id_pendapatan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT untuk tabel `pengeluaran`
--
ALTER TABLE `pengeluaran`
  MODIFY `id_pengeluaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT untuk tabel `piutang`
--
ALTER TABLE `piutang`
  MODIFY `id_piutang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tb_manajer`
--
ALTER TABLE `tb_manajer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tb_peminjam`
--
ALTER TABLE `tb_peminjam`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `utang`
--
ALTER TABLE `utang`
  MODIFY `id_utang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
