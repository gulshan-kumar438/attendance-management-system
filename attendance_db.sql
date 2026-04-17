-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 15, 2026 at 07:57 PM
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
-- Database: `attendance_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `student_id`, `date`, `status`) VALUES
(1, 1, '2026-03-16', 'Absent'),
(2, 2, '2026-03-16', 'Present'),
(3, 3, '2026-03-16', 'Present'),
(4, 4, '2026-03-16', 'Absent'),
(5, 5, '2026-03-16', 'Present'),
(6, 6, '2026-03-16', 'Absent'),
(7, 1, '2026-03-16', 'Present'),
(8, 2, '2026-03-16', 'Present'),
(9, 3, '2026-03-16', 'Present'),
(10, 4, '2026-03-16', 'Present'),
(11, 5, '2026-03-16', 'Present'),
(12, 6, '2026-03-16', 'Present'),
(13, 1, '2026-03-16', 'Absent'),
(14, 2, '2026-03-16', 'Present'),
(15, 3, '2026-03-16', 'Present'),
(16, 4, '2026-03-16', 'Absent'),
(17, 5, '2026-03-16', 'Present'),
(18, 6, '2026-03-16', 'Absent'),
(19, 1, '2026-03-17', 'Present'),
(20, 2, '2026-03-17', 'Present'),
(21, 3, '2026-03-17', 'Present'),
(22, 4, '2026-03-17', 'Present'),
(23, 5, '2026-03-17', 'Present'),
(24, 6, '2026-03-17', 'Present'),
(25, 7, '2026-03-17', 'Absent'),
(26, 8, '2026-03-17', 'Absent'),
(27, 9, '2026-03-17', 'Present'),
(28, 10, '2026-03-17', 'Present'),
(29, 1, '2026-03-21', 'Present'),
(30, 2, '2026-03-21', 'Absent'),
(31, 3, '2026-03-21', 'Present'),
(32, 4, '2026-03-21', 'Absent'),
(33, 5, '2026-03-21', 'Present'),
(34, 6, '2026-03-21', 'Absent'),
(35, 7, '2026-03-21', 'Present'),
(36, 8, '2026-03-21', 'Present'),
(37, 9, '2026-03-21', 'Present'),
(38, 10, '2026-03-21', 'Present'),
(39, 1, '2026-04-15', 'Present'),
(40, 2, '2026-04-15', 'Present'),
(41, 3, '2026-04-15', 'Absent'),
(42, 4, '2026-04-15', 'Absent'),
(43, 5, '2026-04-15', 'Present'),
(44, 6, '2026-04-15', 'Present'),
(45, 7, '2026-04-15', 'Absent'),
(46, 8, '2026-04-15', 'Absent'),
(47, 9, '2026-04-15', 'Present'),
(48, 10, '2026-04-15', 'Present'),
(49, 11, '2026-04-15', 'Absent');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `class` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `class`) VALUES
(1, 'Saurav', 'BCA'),
(2, 'Gaurav', 'BCA'),
(3, 'Raunak', 'BCA'),
(4, 'Rohit', 'BCA'),
(5, 'Priya', 'BCA'),
(6, 'Aman', 'BCA'),
(7, 'Krishna', 'BCA'),
(8, 'Krishna', 'BCA'),
(9, 'Gyaneshwar ', 'BCA'),
(10, 'Gulshan Kumar', 'BCA'),
(11, 'Krishna Varshney', 'BCA');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(1, 'admin', '1234');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
