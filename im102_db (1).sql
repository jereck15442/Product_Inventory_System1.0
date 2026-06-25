-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 25, 2026 at 07:57 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `im102_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Electronics'),
(2, 'Food'),
(3, 'Office Supplies'),
(4, 'Clothing'),
(5, 'Home Appliances');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `category_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `stock`, `category_id`, `supplier_id`, `created_at`) VALUES
(1, 'Laptop', '150-inch business laptop', 45000.00, 13, 1, 1, '2026-06-15 08:55:43'),
(2, 'Mouse', 'Wireless optical mouse', 500.00, 50, 1, 1, '2026-06-15 08:55:43'),
(3, 'Keyboard', 'Mechanical keyboard', 1500.00, 30, 1, 1, '2026-06-15 08:55:43'),
(4, 'Bread', 'Fresh loaf bread', 50.00, 100, 2, 2, '2026-06-15 08:55:43'),
(5, 'Milk', '1-liter fresh milk', 95.00, 60, 2, 2, '2026-06-15 08:55:43'),
(6, 'Coffee', 'Instant coffee pack', 120.00, 40, 2, 2, '2026-06-15 08:55:43'),
(7, 'Notebook', '80-page notebook', 35.00, 200, 3, 3, '2026-06-15 08:55:43'),
(8, 'Ballpen', 'Blue ink pen', 15.00, 300, 3, 3, '2026-06-15 08:55:43'),
(9, 'T-Shirt', 'Cotton round-neck shirt', 250.00, 80, 4, 3, '2026-06-15 08:55:43'),
(10, 'Jeans', 'Denim pants', 850.00, 40, 4, 3, '2026-06-15 08:55:43'),
(11, 'Electric Fan', '16-inch stand fan', 1800.00, 25, 5, 1, '2026-06-15 08:55:43'),
(12, 'Rice Cooker', '1.8L rice cooker', 2200.00, 20, 5, 1, '2026-06-15 08:55:43'),
(13, '12313', '123', 123.00, 12, 1, 2, '2026-06-17 11:01:50'),
(14, '12', '12', 121.00, 121, 1, 2, '2026-06-17 11:09:03');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `contact_person`, `phone`) VALUES
(1, 'TechCorp', 'John Reyes', '0912-345-6789'),
(2, 'FreshMart', 'Maria Santos', '0918-765-4321'),
(3, 'SupplyHub', 'Carlo Cruz', '0999-123-4567');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','staff') DEFAULT 'staff',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `role`, `created_at`) VALUES
(2, 'Jay1', 'regeenaraeong@gmail.com', '$2y$10$C53efgMz1kWYBF9u20h3HuEuUlNlRQRM8IJ2LMBAMhWJeAeqktSBe', 'staff', '2026-06-22 08:51:39'),
(3, 'jereck', 'wjaj@gmail.com', '$2y$10$ROgxjEgmG5N3o5WMrfNJH.ooQf22czeKSPzVKKW.SxbGAY9xkQ5zy', 'staff', '2026-06-22 09:19:05'),
(4, 'jacob', 'jacob1@gmail.com', '$2y$10$rWFsjnmLBnH0m0FlPzojwuh32hIyb8THzCSeN1BZn5ISoeH/58MxC', 'staff', '2026-06-22 09:53:51'),
(5, 'jerecko', 'jerecko@gmail.com', '$2y$10$D3.1cmGR28c/APp3zrbVyOLXQgWinGhCKeoWUb63aDB26xOo2FUMq', 'staff', '2026-06-23 15:21:09'),
(6, 'Admin', 'AdminUeser@gmial.com', '$2y$10$.UoMOEZCGZeB4JESd745AOZZoBU0VlBfeg1t48sLULVQpaliXBCq2', 'admin', '2026-06-24 21:12:37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
