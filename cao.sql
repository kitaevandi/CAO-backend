-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 06, 2026 at 10:27 PM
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
-- Database: `cao`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`) VALUES
(1, 'Food', 'food'),
(2, 'Hotel', 'hotel'),
(3, 'Cafe', 'cafe'),
(4, 'Nature', 'nature'),
(5, 'Bar', 'bar'),
(6, 'Holiday', 'holiday');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `placeId` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `body` text NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `placeId`, `userId`, `body`, `createdAt`) VALUES
(1, 2, 2, 'Nice place', '2026-06-07 02:07:49.497'),
(2, 2, 2, 'Nice place', '2026-06-07 02:07:52.049'),
(3, 2, 2, 'Great Place', '2026-06-07 02:08:13.566'),
(4, 3, 2, 'Nice spot', '2026-06-07 02:34:52.036'),
(5, 3, 2, 'Nice Spot', '2026-06-07 02:36:52.187'),
(6, 3, 2, 'I love this', '2026-06-07 02:44:01.265'),
(7, 3, 2, 'I love this', '2026-06-07 02:44:02.289'),
(8, 3, 2, 'yey', '2026-06-07 02:44:29.895'),
(9, 3, 2, 'wow', '2026-06-07 02:44:48.804'),
(10, 3, 2, 'okelah', '2026-06-07 02:47:52.224'),
(11, 3, 2, 'oke', '2026-06-07 02:48:24.898'),
(12, 2, 2, 'test', '2026-06-07 02:51:22.222'),
(13, 4, 2, 'Very cozy place', '2026-06-07 03:23:01.887');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `isRead` tinyint(1) NOT NULL DEFAULT 0,
  `createdAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `userId`, `title`, `body`, `isRead`, `createdAt`) VALUES
(1, 2, 'Spot Baru Ditambahkan!', 'Admin CAO menambahkan tempat baru: Sudestada di Jl. Irian No.10, Menteng, Jakarta Pusat', 0, '2026-06-07 02:34:21'),
(2, 2, 'Spot Baru Ditambahkan!', 'Admin CAO menambahkan tempat baru: Café Batavia di Jl. Pintu Besar Utara No.14, Kota Tua, Jakarta Barat', 0, '2026-06-07 03:22:29');

-- --------------------------------------------------------

--
-- Table structure for table `places`
--

CREATE TABLE `places` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `address` text NOT NULL,
  `googlePlaceId` varchar(255) DEFAULT NULL,
  `coverUrl` varchar(500) DEFAULT NULL,
  `openTime` varchar(5) DEFAULT NULL,
  `closeTime` varchar(5) DEFAULT NULL,
  `closedDays` varchar(100) DEFAULT NULL,
  `totalReviews` int(11) NOT NULL DEFAULT 0,
  `avgRating` decimal(2,1) NOT NULL DEFAULT 0.0,
  `submittedBy` int(11) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `createdAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `places`
--

INSERT INTO `places` (`id`, `name`, `description`, `address`, `googlePlaceId`, `coverUrl`, `openTime`, `closeTime`, `closedDays`, `totalReviews`, `avgRating`, `submittedBy`, `status`, `createdAt`) VALUES
(2, 'The Post', 'Cozy cafe with modern industrial vibe, perfect for working or chilling', 'Jl. Cipete Dalam No.33, Cipete, Jakarta Selatan', NULL, 'https://manual.co.id/wp-content/uploads/2023/04/ThePost-021_Web-980x719.jpg', '07:00', '22:00', NULL, 4, 5.0, 2, 'approved', '2026-06-07 02:05:57'),
(3, 'Sudestada', 'Argentinian restaurant with warm ambience and great steak', 'Jl. Irian No.10, Menteng, Jakarta Pusat', NULL, 'https://manual.co.id/wp-content/uploads/2019/04/Manual-Jakarta_Sudestada-5-980x719.jpg', '11:00', '23:00', NULL, 8, 0.0, 2, 'approved', '2026-06-07 02:34:01'),
(4, 'Café Batavia', 'Iconic colonial-era cafe overlooking Fatahillah Square in Old Batavia', 'Jl. Pintu Besar Utara No.14, Kota Tua, Jakarta Barat', NULL, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQmA95Lazyn6sEN8BccLubC6dNn0KlFBLVW0A&s', '09:00', '00:00', NULL, 1, 0.0, 2, 'approved', '2026-06-07 03:22:09');

-- --------------------------------------------------------

--
-- Table structure for table `place_categories`
--

CREATE TABLE `place_categories` (
  `placeId` int(11) NOT NULL,
  `categoryId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `place_categories`
--

INSERT INTO `place_categories` (`placeId`, `categoryId`) VALUES
(2, 1),
(3, 1),
(4, 3);

-- --------------------------------------------------------

--
-- Table structure for table `place_tags`
--

CREATE TABLE `place_tags` (
  `placeId` int(11) NOT NULL,
  `tagId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `place_tags`
--

INSERT INTO `place_tags` (`placeId`, `tagId`) VALUES
(2, 1),
(2, 2),
(2, 4),
(3, 2),
(3, 3),
(3, 5),
(4, 1),
(4, 2),
(4, 3),
(4, 4);

-- --------------------------------------------------------

--
-- Table structure for table `saved_places`
--

CREATE TABLE `saved_places` (
  `userId` int(11) NOT NULL,
  `placeId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `saved_places`
--

INSERT INTO `saved_places` (`userId`, `placeId`, `createdAt`) VALUES
(2, 3, '2026-06-07 03:14:12.054'),
(2, 4, '2026-06-07 03:23:10.565');

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `name`, `slug`) VALUES
(1, 'Solo', 'solo'),
(2, 'Couple', 'couple'),
(3, 'Family', 'family'),
(4, 'Friends', 'friends'),
(5, 'Business', 'business'),
(6, 'Pet Friendly', 'pet-friendly');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `avatarUrl` varchar(500) DEFAULT NULL,
  `fcmToken` varchar(255) DEFAULT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `submittedBy` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `avatarUrl`, `fcmToken`, `role`, `createdAt`, `submittedBy`) VALUES
(1, 'Alexio Clive', 'clivevandana@gmail.com', '$2b$12$ayvKkQPTDgzk9QxZMR1Y8.6Okq3oyg6zIoZdzo0HTf.6ecbPcEoUG', NULL, NULL, 'admin', '2026-06-07 01:27:27.804', NULL),
(2, 'AlexioClive2', 'clivevandana2@gmail.com', '$2b$12$EtZWG0nWiJw.nVJxR7/0m.CsO7nwfu2mCLy0p8oJ4l/ihMYiS7IpW', NULL, NULL, 'user', '2026-06-07 01:37:00.215', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `_prisma_migrations`
--

CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `_prisma_migrations`
--

INSERT INTO `_prisma_migrations` (`id`, `checksum`, `finished_at`, `migration_name`, `logs`, `rolled_back_at`, `started_at`, `applied_steps_count`) VALUES
('3abf3567-c05d-459f-a77d-be4e9042928f', 'c2d54a2767c0c04392e413e7329dd27813ef243010bd5df78e8dce4d97b45abf', '2026-06-06 05:22:22.869', '20260606052222_add_saved_places', NULL, NULL, '2026-06-06 05:22:22.427', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_key` (`name`),
  ADD UNIQUE KEY `categories_slug_key` (`slug`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_placeId_fkey` (`placeId`),
  ADD KEY `comments_userId_fkey` (`userId`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `userId` (`userId`);

--
-- Indexes for table `places`
--
ALTER TABLE `places`
  ADD PRIMARY KEY (`id`),
  ADD KEY `places_submittedBy_fkey` (`submittedBy`);

--
-- Indexes for table `place_categories`
--
ALTER TABLE `place_categories`
  ADD PRIMARY KEY (`placeId`,`categoryId`),
  ADD KEY `place_categories_categoryId_fkey` (`categoryId`);

--
-- Indexes for table `place_tags`
--
ALTER TABLE `place_tags`
  ADD PRIMARY KEY (`placeId`,`tagId`),
  ADD KEY `place_tags_tagId_fkey` (`tagId`);

--
-- Indexes for table `saved_places`
--
ALTER TABLE `saved_places`
  ADD PRIMARY KEY (`userId`,`placeId`),
  ADD KEY `saved_places_placeId_fkey` (`placeId`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tags_name_key` (`name`),
  ADD UNIQUE KEY `tags_slug_key` (`slug`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_key` (`email`);

--
-- Indexes for table `_prisma_migrations`
--
ALTER TABLE `_prisma_migrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `places`
--
ALTER TABLE `places`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_placeId_fkey` FOREIGN KEY (`placeId`) REFERENCES `places` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `comments_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `places`
--
ALTER TABLE `places`
  ADD CONSTRAINT `places_submittedBy_fkey` FOREIGN KEY (`submittedBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `place_categories`
--
ALTER TABLE `place_categories`
  ADD CONSTRAINT `place_categories_categoryId_fkey` FOREIGN KEY (`categoryId`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `place_categories_placeId_fkey` FOREIGN KEY (`placeId`) REFERENCES `places` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `place_tags`
--
ALTER TABLE `place_tags`
  ADD CONSTRAINT `place_tags_placeId_fkey` FOREIGN KEY (`placeId`) REFERENCES `places` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `place_tags_tagId_fkey` FOREIGN KEY (`tagId`) REFERENCES `tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `saved_places`
--
ALTER TABLE `saved_places`
  ADD CONSTRAINT `saved_places_placeId_fkey` FOREIGN KEY (`placeId`) REFERENCES `places` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `saved_places_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
