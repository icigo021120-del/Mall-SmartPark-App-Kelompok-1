-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 17, 2026 at 05:37 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cashless_parking`
--

-- --------------------------------------------------------

--
-- Table structure for table `tabel_anggota`
--

CREATE TABLE `tabel_anggota` (
  `id_emoney` varchar(20) NOT NULL,
  `nama_pemilik` varchar(100) NOT NULL,
  `nomor_telepon` varchar(15) NOT NULL,
  `status_keanggotaan` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabel_anggota`
--

INSERT INTO `tabel_anggota` (`id_emoney`, `nama_pemilik`, `nomor_telepon`, `status_keanggotaan`) VALUES
('123456', 'Aisy', '086817239', 'Member'),
('789012', 'Manda', '082735163', 'Non-Member');

-- --------------------------------------------------------

--
-- Table structure for table `tabel_parkir_aktif`
--

CREATE TABLE `tabel_parkir_aktif` (
  `id_emoney` varchar(20) NOT NULL,
  `plat_nomor` varchar(15) NOT NULL,
  `jenis_kendaraan` varchar(10) NOT NULL,
  `kode_slot` varchar(10) NOT NULL,
  `saldo_simulasi` int(11) NOT NULL,
  `waktu_masuk` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabel_parkir_aktif`
--

INSERT INTO `tabel_parkir_aktif` (`id_emoney`, `plat_nomor`, `jenis_kendaraan`, `kode_slot`, `saldo_simulasi`, `waktu_masuk`) VALUES
('789012', 'D 9012 MDF', 'Motor', 'A2', 50000, '2026-06-17 14:06:33');

-- --------------------------------------------------------

--
-- Table structure for table `tabel_riwayat_keluar`
--

CREATE TABLE `tabel_riwayat_keluar` (
  `id_riwayat` int(11) NOT NULL,
  `id_emoney` varchar(20) NOT NULL,
  `plat_nomor` varchar(15) NOT NULL,
  `jenis_kendaraan` varchar(10) NOT NULL,
  `durasi_jam` int(11) NOT NULL,
  `total_biaya` int(11) NOT NULL,
  `waktu_keluar` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabel_riwayat_keluar`
--

INSERT INTO `tabel_riwayat_keluar` (`id_riwayat`, `id_emoney`, `plat_nomor`, `jenis_kendaraan`, `durasi_jam`, `total_biaya`, `waktu_keluar`) VALUES
(1, '123456', 'BA 5678 AAS', 'Mobil', 1, 5000, '2026-06-17 14:07:57');

-- --------------------------------------------------------

--
-- Table structure for table `tabel_slot_lantai`
--

CREATE TABLE `tabel_slot_lantai` (
  `kode_slot` varchar(10) NOT NULL,
  `lantai_gedung` varchar(10) NOT NULL,
  `status_ketersediaan` varchar(20) DEFAULT 'Kosong'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tabel_slot_lantai`
--

INSERT INTO `tabel_slot_lantai` (`kode_slot`, `lantai_gedung`, `status_ketersediaan`) VALUES
('A1', 'P1', 'Kosong'),
('A2', 'P1', 'Terisi'),
('B1', 'P2', 'Kosong'),
('B8', 'P9', 'Kosong');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tabel_anggota`
--
ALTER TABLE `tabel_anggota`
  ADD PRIMARY KEY (`id_emoney`);

--
-- Indexes for table `tabel_parkir_aktif`
--
ALTER TABLE `tabel_parkir_aktif`
  ADD PRIMARY KEY (`id_emoney`),
  ADD KEY `kode_slot` (`kode_slot`);

--
-- Indexes for table `tabel_riwayat_keluar`
--
ALTER TABLE `tabel_riwayat_keluar`
  ADD PRIMARY KEY (`id_riwayat`);

--
-- Indexes for table `tabel_slot_lantai`
--
ALTER TABLE `tabel_slot_lantai`
  ADD PRIMARY KEY (`kode_slot`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tabel_riwayat_keluar`
--
ALTER TABLE `tabel_riwayat_keluar`
  MODIFY `id_riwayat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tabel_parkir_aktif`
--
ALTER TABLE `tabel_parkir_aktif`
  ADD CONSTRAINT `tabel_parkir_aktif_ibfk_1` FOREIGN KEY (`id_emoney`) REFERENCES `tabel_anggota` (`id_emoney`) ON DELETE CASCADE,
  ADD CONSTRAINT `tabel_parkir_aktif_ibfk_2` FOREIGN KEY (`kode_slot`) REFERENCES `tabel_slot_lantai` (`kode_slot`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
