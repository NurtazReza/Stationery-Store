-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 05, 2026 at 05:05 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `stationery_hub_bd`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Notebooks & Journals', 'notebooks-journals', NULL, '2026-11-29 09:12:14', '2026-11-29 09:12:14'),
(2, 'Pens & Pencils', 'pens-pencils', NULL, '2026-11-29 09:12:14', '2026-11-29 09:12:14'),
(3, 'Art Supplies', 'art-supplies', NULL, '2026-11-29 09:12:14', '2026-11-29 09:12:14'),
(4, 'Office Essentials', 'office-essentials', NULL, '2026-11-29 09:12:14', '2026-11-29 09:12:14'),
(5, 'School Accessories', 'school-accessories', NULL, '2026-11-29 09:12:14', '2026-11-29 09:12:14');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '2026_01_01_000001_create_categories_table', 1),
(3, '2026_01_01_000002_create_products_table', 1),
(4, '2026_01_01_000003_create_orders_table', 1),
(5, '2026_01_01_000004_create_order_items_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_number` varchar(255) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `shipping_address` text NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `shipping_fee` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `payment_method` varchar(255) NOT NULL DEFAULT 'cash_on_delivery',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_number`, `customer_name`, `email`, `phone`, `shipping_address`, `subtotal`, `shipping_fee`, `total`, `status`, `payment_method`, `created_at`, `updated_at`) VALUES
(1, 2, 'SHB-CESTOLDL', 'Navier', 'navier@gmail.com', '0123563435454', '1/9, Malibagh, Dhaka', 575.00, 80.00, 655.00, 'confirmed', 'cash_on_delivery', '2026-12-02 17:51:08', '2026-12-02 18:16:55');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `line_total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `quantity`, `unit_price`, `line_total`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Classic Kraft Notebook', 1, 185.00, 185.00, '2026-12-02 17:51:08', '2026-12-02 17:51:08'),
(2, 1, 3, 'A5 Daily Planner', 1, 390.00, 390.00, '2026-12-02 17:51:08', '2026-12-02 17:51:08');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `image` varchar(1000) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `price`, `stock`, `image`, `is_featured`, `created_at`, `updated_at`) VALUES
(1, 1, 'Classic Kraft Notebook', 'classic-kraft-notebook', 'Minimal kraft-cover notebook for everyday notes.', 185.00, 44, 'https://img.ltwebstatic.com/v4/j/spmp/2026/08/25/d3/17876203572044a939d522a59570687c877598d19a_thumbnail_750x999.jpg', 1, '2026-11-29 09:12:14', '2026-12-02 17:51:08'),
(2, 1, 'Pastel Grid Journal', 'pastel-grid-journal', 'A soft pastel journal with a clean grid layout.', 320.00, 28, 'https://papertree.com.bd/wp-content/uploads/2026/06/8d70703f3b39be11bc6906ef4b4e44d6.jpg_720x720q80.jpg', 1, '2026-11-29 09:12:14', '2026-12-02 10:22:28'),
(3, 1, 'A5 Daily Planner', 'a5-daily-planner', 'Plan your day with a simple, focused layout.', 390.00, 21, 'https://cdn.ahbab.art/public/product/Hiaq41cPPyxeHZ8JTEo.webp', 0, '2026-11-29 09:12:14', '2026-12-02 17:51:08'),
(4, 2, 'Black Gel Pen Set', 'black-gel-pen-set', 'Smooth-writing black gel pens in a set of five.', 150.00, 60, 'https://img.drz.lazcdn.com/static/bd/p/db6619495f4244c85ad2ecd671f4cd2b.jpg_960x960q80.jpg_.webp', 0, '2026-11-29 09:12:14', '2026-12-02 10:23:59'),
(5, 2, 'Pastel Highlighter Pack', 'pastel-highlighter-pack', 'Five soft-colour highlighters for study notes.', 260.00, 35, 'https://img.drz.lazcdn.com/static/bd/p/782222e93a424751bc0437b7c687472c.jpg_960x960q80.jpg_.webp', 0, '2026-11-29 09:12:14', '2026-12-02 10:25:01'),
(6, 2, 'Mechanical Pencil 0.5mm', 'mechanical-pencil-05mm', 'Comfortable mechanical pencil for precise writing.', 120.00, 40, 'https://img.drz.lazcdn.com/static/bd/p/afbcd7bd72d1504a98d8dc1bdcb70575.jpg_720x720q80.jpg', 0, '2026-11-29 09:12:14', '2026-12-02 10:25:44'),
(7, 3, 'Watercolour Set 12 Colours', 'watercolour-set-12-colours', 'A compact watercolour set for creative projects.', 450.00, 18, 'https://img.drz.lazcdn.com/static/bd/p/0c1b856f799205f9712ccba9c1084242.jpg_720x720q80.jpg', 1, '2026-11-29 09:12:14', '2026-12-02 10:26:42'),
(8, 3, 'Sketchbook A4', 'sketchbook-a4', 'Thick pages suitable for pencil and ink sketches.', 280.00, 25, 'https://oxfordnotebooks.co.uk/cdn/shop/files/bb51d1e2c66943edcbef73a8a3ac5907_1024x.jpg?v=1765469686', 0, '2026-11-29 09:12:14', '2026-12-02 10:27:32'),
(9, 3, 'Brush Pen Duo', 'brush-pen-duo', 'Flexible brush tips for lettering and illustration.', 210.00, 30, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmCD2-LMiI0sGgNRfa68Eu9Ta2U7_J8couU90F1lComVSY0Vj1ZSSshWJw&s=10', 0, '2026-11-29 09:12:14', '2026-12-02 10:28:06'),
(10, 4, 'Desk Organizer', 'desk-organizer', 'Keep your desk tidy with a compact organizer.', 520.00, 15, 'https://static-01.daraz.com.bd/p/87c1f147c2b280005880995ad83ac492.jpg', 0, '2026-11-29 09:12:14', '2026-12-02 10:29:13'),
(11, 4, 'Sticky Notes Bundle', 'sticky-notes-bundle', 'Colourful sticky notes for reminders and planning.', 175.00, 50, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjXxoxij5QO71wJ77zzPhsBfzJ2c-uO4PmxNrcQTyrD6lssA3WvsnG9C8&s=10', 0, '2026-11-29 09:12:14', '2026-12-02 10:29:55'),
(12, 4, 'Mini Stapler Set', 'mini-stapler-set', 'Compact stapler with staples included.', 230.00, 20, 'https://static-01.daraz.com.bd/p/fafb4c1dd8a9a6e981f94f62ec6913b4.jpg', 0, '2026-11-29 09:12:14', '2026-12-02 10:30:35'),
(13, 5, 'Geometry Box', 'geometry-box', 'Essential geometry tools in a durable case.', 340.00, 24, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-Bl9bc7x8rFF_N7JSNefHUpn1-UUycOJ0Q1ltIW6Q1WEJSfhZxPNemZoh&s=10', 0, '2026-11-29 09:12:14', '2026-12-02 10:31:11'),
(14, 5, 'Pencil Pouch', 'pencil-pouch', 'A lightweight transparent pouch for stationery.', 190.00, 32, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSV25GgzHbGlvrLup5uauYuOm5Xc1jj6FVvk6GwFAa8tfFhAzLY36zYBf4&s=10', 0, '2026-11-29 09:12:14', '2026-12-02 10:34:33'),
(15, 5, 'Study Flash Cards', 'study-flash-cards', 'Reusable blank cards for revision and practice.', 160.00, 40, 'https://i5.walmartimages.ca/asr/204da6e5-4f1f-47cc-8435-aa0e4b149276.97543fc6be26850e20373b94a3e373b6.jpeg?odnHeight=2000&odnWidth=2000&odnBg=FFFFFF', 0, '2026-11-29 09:12:14', '2026-12-02 10:33:33'),
(16, 2, 'Sharp Pencil', 'sharp-lnivz', NULL, 20.00, 5, 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQP2baYVKJ4oFmGknkZhADx8F5uiJtqZOuLGfVDI6Gu0g&s=10', 0, '2026-11-29 12:48:49', '2026-12-05 07:44:59'),
(17, 5, 'Matador Eraser', 'matador-eraser-ooyxs', 'Features:\r\nefficient erasing keeps no trace\r\ndust free erasing\r\nmade of soft rubber\r\navailabe in Big & Small size\r\nPack Size:\r\nBig\r\n24 pcs/jar\r\n24jar/ carton\r\nSmall\r\n30 pcs/jar\r\n40 jar/carton\r\nType of Packaging:\r\nPlastic Jar', 30.00, 20, 'https://matador.com.bd/stationery/admin/uploads/product/matador-i-teen-eraser/1666092470CwY9i.jpg', 0, '2026-11-29 12:55:49', '2026-11-29 12:55:49');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'customer',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `address`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Store Administrator', 'admin@stationeryhub.local', NULL, NULL, 'admin', NULL, '$2y$12$slIAcYSFwDnEMsb6UqJxIeT2ury/3/vtafdEnqp8R8DhY.a.yRsVK', 'hZlEzt4Ww5jmlr9e8vyteGvqIlV6p84zwoytIoQJCO9hLFscylQdqIVWqALE', '2026-11-29 09:12:15', '2026-12-01 21:27:41'),
(2, 'Navier', 'navier@gmail.com', '0123563435454', NULL, 'customer', NULL, '$2y$12$tqJxNWL2za1vI..b5xMK4ePD11lKIuh8QNyABEPGJ1eaiC7uj.vE6', 'tMaGxmMsMsDVlcagkkBOLCVqvGmVM7v0iWx0ScD7ajaAuP7saNV2agbROyaE', '2026-11-29 09:27:43', '2026-12-01 21:07:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_number_unique` (`order_number`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_category_id_price_index` (`category_id`,`price`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
