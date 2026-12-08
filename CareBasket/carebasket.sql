-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 31, 2025 at 05:37 PM
-- Server version: 8.0.42-0ubuntu0.24.04.2
-- PHP Version: 8.3.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `carebasket`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `old_price` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `discount` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `old_price`, `image`, `discount`, `created_at`) VALUES
(1, 'Marny Wood', 143.00, 232.00, 'https://nepmed-uat.s3.ap-southeast-1.amazonaws.com/products/600x600/90576/sinex_tablet_10_s_BTNxNA%241.jpg', 'Proident duis moles', '2025-07-30 07:01:24');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'customer',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'Patience Cunningham', 'deniheke@mailinator.com', '$2y$10$zLd.TCYaxSSYCgf9J3USS.kioyO0uZ9Y4xFsjwUySCvLoXwjq0Dba', 'customer', '2025-07-31 16:21:13'),
(2, 'test', 'test@gmail.com', '$2y$10$zd8bqyoMLBOGOW3DSAF5g.KbEkzz9I7f9eGhQBlB0lgc18ZnIVnL2', 'customer', '2025-07-31 16:26:29'),
(3, 'Sebastian Pruitt', 'woo@yopmail.com', '$2y$10$eNmsTKppkkLDV3fpJDxMaeuag9Y6WV6PPoBdAp4fBwXFvR1uvMwj.', 'customer', '2025-07-31 16:33:43'),
(4, 'Warren Hardin', 'test2@yopmail.com', '$2y$10$8FffcQGcjtfdrMPUeBvGmuNSQarjRmu4jfI.ThwhghGRLLoH2x6rW', 'customer', '2025-07-31 16:36:10'),
(5, 'Sara Kemp', 'test@yopmail.com', '$2y$10$ddzWQJAVWogDS3O78MHzRO7pWyJVWc.kZW39.MdLsbL2u1cQKsxwy', 'customer', '2025-07-31 17:19:20'),
(6, 'Wade Sanchez', 'sujab@yopmail.com', '$2y$10$wNuql4du24dUkjqVw66y4e.yGMrElHpjno8qU2eZGQqqExMEKPnTm', 'customer', '2025-07-31 17:27:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
