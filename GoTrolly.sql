-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 08, 2026 at 09:36 AM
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
-- Database: `trollygo`
--

-- --------------------------------------------------------

--
-- Table structure for table `b2b_catalog`
--

CREATE TABLE `b2b_catalog` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `unit` varchar(50) NOT NULL,
  `emoji` varchar(10) NOT NULL,
  `category` enum('Dairy','Grocery','Beverages','Bakery') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `b2b_catalog`
--

INSERT INTO `b2b_catalog` (`id`, `name`, `unit`, `emoji`, `category`) VALUES
(1, 'Milk Packets', 'per packet', '🥛', 'Dairy'),
(2, 'Curd/Yogurt', '100ml', '🥣', 'Dairy'),
(3, 'Butter & Ghee', '50ml', '🧈', 'Dairy'),
(4, 'Cheese', 'block', '🧀', 'Dairy'),
(5, 'Paneer', 'packet', '⬜', 'Dairy'),
(6, 'Rice Bag', '25kg', '🌾', 'Grocery'),
(7, 'Wheat Flour', '5kg', '🍞', 'Grocery'),
(8, 'Cooking Oil', '1L', '🛢️', 'Grocery'),
(9, 'Sugar', '1kg', '🍚', 'Grocery'),
(10, 'Soft Drink', '500ml', '🥤', 'Beverages'),
(11, 'Mineral Water', '1L', '💧', 'Beverages'),
(12, 'Fruit Juice', '200ml', '🧃', 'Beverages'),
(13, 'Bread Loaf', 'packet', '🍞', 'Bakery'),
(14, 'Buns/Pav', 'set of 4', '🥯', 'Bakery'),
(15, 'Cakes', 'per piece', '🍰', 'Bakery');

-- --------------------------------------------------------

--
-- Table structure for table `b2b_routes`
--

CREATE TABLE `b2b_routes` (
  `id` int(11) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `route_name` varchar(100) NOT NULL,
  `warehouse_address` text NOT NULL,
  `shop_address` text NOT NULL,
  `category` varchar(50) NOT NULL,
  `items` text NOT NULL,
  `stops` int(2) NOT NULL DEFAULT 2,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `b2b_routes`
--

INSERT INTO `b2b_routes` (`id`, `user_email`, `route_name`, `warehouse_address`, `shop_address`, `category`, `items`, `stops`, `created_at`) VALUES
(1, 'kommumaheshmahesh24@gmail.com', 'Route to sff', 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '22F9+C98, Kuthambakkam, Tamil Nadu 602105, India', 'Bakery', 'Bread Loaf, Buns/Pav, Cakes', 2, '2025-12-31 04:26:27'),
(2, 'kommumaheshmahesh24@gmail.com', 'Route to sff', 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '22F9+C98, Kuthambakkam, Tamil Nadu 602105, India', 'Bakery', 'Bread Loaf, Buns/Pav, Cakes', 2, '2025-12-31 04:26:31'),
(3, 'kommumaheshmahesh24@gmail.com', 'Route to sff', 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '22F9+C98, Kuthambakkam, Tamil Nadu 602105, India', 'Bakery', 'Bread Loaf, Buns/Pav, Cakes', 2, '2025-12-31 04:26:32'),
(4, 'kommumaheshmahesh24@gmail.com', 'Route to skkd', '22G9+FP9 Arasishan Villa, 50, near Katrambakkam, Saveetha Nagar, Kuthambakkam, Tamil Nadu 602105, India', '22H9+3VF, Kuthambakkam, Tamil Nadu 602105, India', 'Beverages', 'Mineral Water, Fruit Juice', 3, '2026-01-03 04:01:06');

-- --------------------------------------------------------

--
-- Table structure for table `drivers`
--

CREATE TABLE `drivers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `vehicle_type` varchar(50) NOT NULL,
  `vehicle_no` varchar(20) NOT NULL,
  `license_no` varchar(50) NOT NULL,
  `vehicle_reg_no` varchar(20) NOT NULL,
  `otp` varchar(6) DEFAULT NULL,
  `verified` int(1) DEFAULT 0,
  `is_online` int(1) DEFAULT 0,
  `rating` decimal(2,1) DEFAULT 4.5,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `latitude` decimal(10,8) DEFAULT 0.00000000,
  `longitude` decimal(11,8) DEFAULT 0.00000000,
  `fcm_token` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `drivers`
--

INSERT INTO `drivers` (`id`, `name`, `email`, `phone`, `vehicle_type`, `vehicle_no`, `license_no`, `vehicle_reg_no`, `otp`, `verified`, `is_online`, `rating`, `created_at`, `latitude`, `longitude`, `fcm_token`) VALUES
(1, 'Kommu Mahesh Mahesh', 'kommumaheshmahesh24@gmail.com', '918978275375', 'Auto', '', 'DL-56897', 'KA-01-AB-12', '118076', 1, 1, 4.5, '2025-12-31 06:52:20', 0.00000000, 0.00000000, 'cvo8HubfSPyh1j5TmG_Vvi:APA91bGeHeItyC0daZXJ8DhP0zcrfR636bS9POBkgFJibHnq33YZTbPk9vDQ748LCQPUKJSJ1FyYUrXgLycSqVAbmflWuAYYlZax6ZtT4_qg8M9USNg6xKg'),
(2, 'Kommu Mahesh Mahesh', 'kommumahesh275@gmail.com', '918978275375', 'E Rickshaw', '', 'DL-8976543', 'KA-01-AB-12432', '789366', 1, 1, 4.5, '2026-01-05 04:04:47', 0.00000000, 0.00000000, 'cLwI4SagSU2FsAz_0D7sz9:APA91bG9MWPf6il_xVKMqUOmCICOFxoBmWokw49ndtuOV0DW8gFtWipROAFrDIABLdzHGcERdhBrwaLmGhhnzXl20qCBeSaALNo8jbrw-RfHYbOqeXrwpF0');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `ride_id` int(11) DEFAULT NULL,
  `customer_email` varchar(100) NOT NULL,
  `amount` varchar(20) NOT NULL,
  `payment_id` varchar(100) NOT NULL,
  `method` varchar(20) NOT NULL,
  `service_type` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `ride_id`, `customer_email`, `amount`, `payment_id`, `method`, `service_type`, `created_at`) VALUES
(1, 0, 'kommumaheshmahesh24@gmail.com', '33', 'pay_S0FO8tN11jEDbR', 'UPI', 'Auto Ride', '2026-01-05 15:30:22'),
(2, 0, 'kommumaheshmahesh24@gmail.com', '51', 'pay_S0Fgg4oW6qt9eI', 'UPI', 'Auto Ride', '2026-01-05 15:47:55'),
(3, 0, 'kommumaheshmahesh24@gmail.com', '38', 'pay_S0Fm6gW84Xhc6p', 'UPI', 'Auto Ride', '2026-01-05 15:53:06'),
(4, 0, 'kommumaheshmahesh24@gmail.com', '36', 'CASH_PAYMENT', 'Cash', 'Auto Ride', '2026-01-05 16:07:22'),
(5, 0, 'kommumaheshmahesh24@gmail.com', '699', 'pay_S0GbqP3oa1LSMZ', 'UPI', 'Auto Rental (6 Hours)', '2026-01-05 16:42:04'),
(6, 0, 'kommumaheshmahesh24@gmail.com', '299', 'pay_S0Gmf7bQxobBO2', 'UPI', 'Auto Rental (2 Hours)', '2026-01-05 16:52:19'),
(7, 0, 'kommumaheshmahesh24@gmail.com', '48', 'CASH_PAYMENT', 'Cash', 'Auto Ride', '2026-01-06 14:08:05'),
(8, 0, 'kommumaheshmahesh24@gmail.com', '46', 'pay_S0cYRCQpGrGT0m', 'UPI', 'Auto Ride', '2026-01-06 14:10:05'),
(9, 0, 'kommumaheshmahesh24@gmail.com', '62', 'CASH_PAYMENT', 'Cash', 'Auto Ride', '2026-01-06 14:17:28'),
(10, NULL, 'kommumaheshmahesh24@gmail.com', '450', 'pay_S0d0QIpqEumYUF', 'UPI', 'Goods Transport', '2026-01-06 14:36:34'),
(11, NULL, 'kommumaheshmahesh24@gmail.com', '159', 'pay_S0d7q4J0cjPg7Y', 'UPI', 'Daily Delivery', '2026-01-06 14:43:35'),
(12, NULL, 'velpulavinay1@gmail.com', '2724', 'CASH_PAYMENT', 'Cash', 'Auto Ride', '2026-01-06 15:13:56'),
(13, NULL, 'kommumaheshmahesh24@gmail.com', '499', 'pay_S0phEluYFRzSAe', 'UPI', 'Auto Rental (4 Hours)', '2026-01-07 03:01:26'),
(14, NULL, 'kommumaheshmahesh24@gmail.com', '53', 'pay_S0piqadqzbcIfU', 'UPI', 'Auto Ride', '2026-01-07 03:03:44'),
(15, NULL, 'kommumaheshmahesh24@gmail.com', '450', 'CASH_PAYMENT', 'Cash', 'Goods Transport', '2026-01-07 06:19:12'),
(16, NULL, 'kommumaheshmahesh24@gmail.com', '450', 'CASH_PAYMENT', 'Cash', 'Goods Transport', '2026-01-07 06:19:13');

-- --------------------------------------------------------

--
-- Table structure for table `rides`
--

CREATE TABLE `rides` (
  `id` int(11) NOT NULL,
  `customer_email` varchar(100) NOT NULL,
  `driver_email` varchar(100) DEFAULT NULL,
  `pickup_location` text NOT NULL,
  `drop_location` text NOT NULL,
  `vehicle_type` varchar(100) DEFAULT NULL,
  `fare` varchar(10) NOT NULL,
  `payment_method` varchar(20) DEFAULT 'Cash',
  `ride_otp` varchar(6) DEFAULT '1234',
  `status` enum('pending','accepted','completed','cancelled') DEFAULT 'pending',
  `is_goods` int(1) DEFAULT 0,
  `transport_item` varchar(100) DEFAULT NULL,
  `item_count` int(11) DEFAULT 1,
  `item_size` varchar(20) DEFAULT NULL,
  `item_weight` varchar(20) DEFAULT NULL,
  `need_loading` int(1) DEFAULT 0,
  `pickup_flat` varchar(50) DEFAULT NULL,
  `delivery_flat` varchar(50) DEFAULT NULL,
  `pickup_contact` varchar(15) DEFAULT NULL,
  `delivery_contact` varchar(15) DEFAULT NULL,
  `special_instructions` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `ride_otps` varchar(6) DEFAULT '1234',
  `assigned_driver` varchar(100) DEFAULT NULL,
  `driver_name` varchar(100) DEFAULT NULL,
  `assigned_worker_email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rides`
--

INSERT INTO `rides` (`id`, `customer_email`, `driver_email`, `pickup_location`, `drop_location`, `vehicle_type`, `fare`, `payment_method`, `ride_otp`, `status`, `is_goods`, `transport_item`, `item_count`, `item_size`, `item_weight`, `need_loading`, `pickup_flat`, `delivery_flat`, `pickup_contact`, `delivery_contact`, `special_instructions`, `created_at`, `ride_otps`, `assigned_driver`, `driver_name`, `assigned_worker_email`) VALUES
(1, 'kommumaheshmahesh24@gmail.com', NULL, 'NE7, St Joseph University, Bengaluru - Chennai Hwy, PO, Nazarathpettai, Chennai, Tamil Nadu 600123, India', '3/41, Perumal Koil Street, Thandalam, Sriperumbudur, Tamil Nadu 600123, India', 'Goods - Boxes & Cartons', '286', 'Cash', '4242', 'pending', 1, 'Boxes & Cartons', 1, 'Medium', 'Medium', 0, 's', 'kh', '3552463544', '33852597', '', '2025-12-31 03:31:41', '1234', NULL, NULL, NULL),
(2, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '22GF+4M6, Chembarambakkam, Tamil Nadu 600123, India', 'Extra Space Auto', '48', 'Cash', '4260', 'pending', 0, '', 1, '', '', 0, '', '', '', '', '', '2025-12-31 03:33:21', '1234', NULL, NULL, NULL),
(3, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Kanchipuram - Chennai Rd, Sriperumbadur, Chennai, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 6 Hours', '699', 'Cash', '6801', 'pending', 0, NULL, 1, '', '', 0, '', '', '', '', '', '2026-01-03 03:50:14', '1234', NULL, NULL, NULL),
(4, 'kommumaheshmahesh24@gmail.com', NULL, '22G9+FP9 Arasishan Villa, 50, near Katrambakkam, Saveetha Nagar, Kuthambakkam, Tamil Nadu 602105, India', '22H9+3VF, Kuthambakkam, Tamil Nadu 602105, India', 'B2B Delivery - Beverages', '159', 'Cash', '3521', 'accepted', 1, NULL, 1, 'Small (Under 2kg)', '', 0, '', '', '', '', 'B2B Slot Delivery', '2026-01-03 04:01:18', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(5, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '162, Poonamallee High Road, Poonamallee, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '43', 'Cash', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 04:02:30', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(6, 'kommumahesh275@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '22GC+C6J, 91, near Katrambakkam, Saveetha Nagar, Kuthambakkam, Tamil Nadu 602105, India', 'Normal Auto', '38', 'Cash', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 04:40:47', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(7, 'kommumaheshmahesh24@gmail.com', NULL, '44, near Katrambakkam, Saveetha Nagar, Kuthambakkam, Tamil Nadu 602105, India', '22F6+77H, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '53', 'Cash', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 04:59:25', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(8, 'kommumaheshmahesh24@gmail.com', NULL, '22H9+689, Kuthambakkam, Tamil Nadu 602105, India', 'Saveetha Nagar, Kanchipuram - Chennai Rd, Sriperumbadur, Chennai, Tamil Nadu 602105, India', 'Extra Space Auto', '34', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 08:27:55', '1234', NULL, NULL, NULL),
(9, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '1A, Post, Chettipedu Village, Thandalam, Sriperunbudur Taluk, Tamil Nadu 602105, India', 'Extra Space Auto', '44', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 08:38:15', '1234', NULL, NULL, NULL),
(10, 'kommumahesh275@gmail.com', NULL, '22H9+3VF, Kuthambakkam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 08:43:54', '1234', NULL, NULL, NULL),
(11, 'kommumahesh275@gmail.com', NULL, '22H9+3VF, Kuthambakkam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 08:44:17', '1234', NULL, NULL, NULL),
(12, 'kommumahesh275@gmail.com', NULL, '22H9+3VF, Kuthambakkam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 08:45:20', '1234', NULL, NULL, NULL),
(13, 'kommumahesh275@gmail.com', NULL, '22H9+3VF, Kuthambakkam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 08:45:22', '1234', NULL, NULL, NULL),
(14, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '118, near Katrambakkam, Saveetha Nagar, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '45', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:03:27', '1234', NULL, NULL, NULL),
(15, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '118, near Katrambakkam, Saveetha Nagar, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '45', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:04:49', '1234', NULL, NULL, NULL),
(16, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '118, near Katrambakkam, Saveetha Nagar, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '45', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:11:08', '1234', NULL, NULL, NULL),
(17, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '118, near Katrambakkam, Saveetha Nagar, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '45', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:11:09', '1234', NULL, NULL, NULL),
(18, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '22HC+553 Saveetha bus parking, Kuthambakkam, Tamil Nadu 602105, India', 'B2B Delivery - Grocery', '169', 'Cash', '1234', 'pending', 1, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:18:59', '1234', NULL, NULL, NULL),
(19, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '45', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:27:47', '1234', NULL, NULL, NULL),
(20, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '45', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:31:19', '1234', NULL, NULL, NULL),
(21, 'kommumaheshmahesh24@gmail.com', NULL, 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '22HC+553 Saveetha bus parking, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '37', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:33:18', '1234', NULL, NULL, NULL),
(22, 'kommumaheshmahesh24@gmail.com', NULL, 'No:36 &37, VGP Queens Town Chettipedu, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', '22GC+W26, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '32', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:38:07', '1234', NULL, NULL, NULL),
(23, 'kommumaheshmahesh24@gmail.com', NULL, 'No:36 &37, VGP Queens Town Chettipedu, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', '22GC+W26, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '32', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:38:08', '1234', NULL, NULL, NULL),
(24, 'kommumaheshmahesh24@gmail.com', NULL, 'No:36 &37, VGP Queens Town Chettipedu, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', '22GC+W26, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '32', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:38:08', '1234', NULL, NULL, NULL),
(25, 'kommumaheshmahesh24@gmail.com', NULL, 'No:36 &37, VGP Queens Town Chettipedu, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', '22GC+W26, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '32', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 09:38:09', '1234', NULL, NULL, NULL),
(26, 'kommumaheshmahesh24@gmail.com', NULL, '2296+PH7, Thandal, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', '2296+PH7, Thandal, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '33', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 13:54:29', '1234', NULL, NULL, NULL),
(27, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:00:40', '1234', NULL, NULL, NULL),
(28, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:00:52', '1234', NULL, NULL, NULL),
(29, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '2276+77X, Tiruvallur, Tamil Nadu 602105, India', 'Extra Space Auto', '42', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:01:20', '1234', NULL, NULL, NULL),
(30, 'kommumaheshmahesh24@gmail.com', NULL, '2294+6VG, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', '68/1, Kevaloor, Road, Thandal, Thandalam, Mevalurkuppam, Tamil Nadu 602105, India', 'Extra Space Auto', '38', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:05:31', '1234', NULL, NULL, NULL),
(31, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'S No 174/3 Keevalur Road, Thandalam, Sriperumbudur, Tamil Nadu 602105, India', 'Extra Space Auto', '49', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:08:48', '1234', NULL, NULL, NULL),
(32, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '2265+V5G, Mevalurkuppam, Tamil Nadu 602105, India', 'Normal Auto', '38', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:12:44', '1234', NULL, NULL, NULL),
(33, 'kommumaheshmahesh24@gmail.com', NULL, '22C7+CR, Kuthambakkam, Tamil Nadu 602105, India', '2296+GFG, Thandal, Thandalam, Kuthambakkam, Tamil Nadu 602105, India', 'B2B Delivery - Dairy', '149', 'Cash', '1234', 'pending', 1, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:13:27', '1234', NULL, NULL, NULL),
(34, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Goods - Electronics', '280', 'UPI', '1234', 'pending', 1, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:14:40', '1234', NULL, NULL, NULL),
(35, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Goods - Electronics', '280', 'Cash', '1234', 'pending', 1, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:15:02', '1234', NULL, NULL, NULL),
(36, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Goods - Electronics', '280', 'Cash', '1234', 'pending', 1, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:19:24', '1234', NULL, NULL, NULL),
(37, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Goods - Electronics', '280', 'Cash', '1234', 'pending', 1, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:19:24', '1234', NULL, NULL, NULL),
(38, 'kommumaheshmahesh24@gmail.com', NULL, '2296+PH7, Thandal, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', '2274+VFX, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Extra Space Auto', '51', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:33:37', '1234', NULL, NULL, NULL),
(39, 'kommumaheshmahesh24@gmail.com', NULL, '2296+C2G, Arakkonam Hwy, Thandal, Kuthambakkam, Tamil Nadu 602105, India', '48, Kuthambakkam, Tamil Nadu 602105, India', 'Normal Auto', '44', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:37:10', '1234', NULL, NULL, NULL),
(40, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '293/1, Thandal, Kattagaram, Mevalurkuppam, Tamil Nadu 602105, India', 'Extra Space Auto', '47', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:47:01', '1234', NULL, NULL, NULL),
(41, 'kommumaheshmahesh24@gmail.com', NULL, '38, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', '2284+CQ4, Perumalpattu - Kottamedu Rd, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Extra Space Auto', '33', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 14:53:02', '1234', NULL, NULL, NULL),
(42, 'kommumaheshmahesh24@gmail.com', NULL, '2284+9RC, Perumalpattu - Kottamedu Rd, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', '22F6+77H, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '50', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 15:00:05', '1234', NULL, NULL, NULL),
(43, 'kommumaheshmahesh24@gmail.com', NULL, 'No:276, 6, MDR 447, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', '2265+V5G, Mevalurkuppam, Tamil Nadu 602105, India', 'Extra Space Auto', '55', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 15:24:02', '1234', NULL, NULL, NULL),
(44, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', '2265+V5G, Mevalurkuppam, Tamil Nadu 602105, India', 'Extra Space Auto', '47', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 15:25:24', '1234', NULL, NULL, NULL),
(45, 'kommumaheshmahesh24@gmail.com', NULL, '68/1, Kevaloor, Road, Thandal, Thandalam, Mevalurkuppam, Tamil Nadu 602105, India', '2274+MP3, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Normal Auto', '33', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 15:30:07', '1234', NULL, NULL, NULL),
(46, 'kommumaheshmahesh24@gmail.com', NULL, '2274+MP3, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', '230/11, Arakkonam Hwy, Mevalurkuppam Village, Sriperumbudur, Tamil Nadu 602105, India', 'Extra Space Auto', '51', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 15:47:10', '1234', NULL, NULL, NULL),
(47, 'kommumaheshmahesh24@gmail.com', NULL, '22F4+2PG, Mevalurkuppam Village Rd, Thandal, Kuthambakkam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 6 Hours', '699', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 15:49:19', '1234', NULL, NULL, NULL),
(48, 'kommumaheshmahesh24@gmail.com', NULL, '2265+V5G, Mevalurkuppam, Tamil Nadu 602105, India', 'Sipcot Industrial Park, B-62, Dharapara, Mevalurkuppam, Tamil Nadu 602117, India', 'Normal Auto', '38', 'UPI', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 15:52:47', '1234', NULL, NULL, NULL),
(49, 'kommumaheshmahesh24@gmail.com', NULL, '28 F, NH 4, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', '2265+V5G, Mevalurkuppam, Tamil Nadu 602105, India', 'Normal Auto', '33', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:00:44', '1234', NULL, NULL, NULL),
(50, 'kommumaheshmahesh24@gmail.com', NULL, '2274+VFX, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'No 7, Kivalure Road, Mevalurkuppam, Tamil Nadu 602105, India', 'Extra Space Auto', '36', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:07:15', '1234', NULL, NULL, NULL),
(51, 'kommumaheshmahesh24@gmail.com', NULL, '22F2+6R9, Thandalam, Kuthambakkam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:08:12', '1234', NULL, NULL, NULL),
(52, 'kommumaheshmahesh24@gmail.com', NULL, '2284+CQ4, Perumalpattu - Kottamedu Rd, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:10:36', '1234', NULL, NULL, NULL),
(53, 'kommumaheshmahesh24@gmail.com', NULL, '2284+CQ4, Perumalpattu - Kottamedu Rd, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:10:41', '1234', NULL, NULL, NULL),
(54, 'kommumaheshmahesh24@gmail.com', NULL, '2284+CQ4, Perumalpattu - Kottamedu Rd, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:11:39', '1234', NULL, NULL, NULL),
(55, 'kommumaheshmahesh24@gmail.com', NULL, '2284+CQ4, Perumalpattu - Kottamedu Rd, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:12:24', '1234', NULL, NULL, NULL),
(56, 'kommumaheshmahesh24@gmail.com', NULL, '254/1, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 6 Hours', '699', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:23:18', '1234', NULL, NULL, NULL),
(57, 'kommumaheshmahesh24@gmail.com', NULL, '254/1, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 6 Hours', '699', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:23:29', '1234', NULL, NULL, NULL),
(58, 'kommumaheshmahesh24@gmail.com', NULL, '254/1, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 6 Hours', '699', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:27:26', '1234', NULL, NULL, NULL),
(59, 'kommumaheshmahesh24@gmail.com', NULL, '2274+MP3, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 6 Hours', '699', 'Cash', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:30:49', '1234', 'kommumahesh275@gmail.com', NULL, NULL),
(60, 'kommumaheshmahesh24@gmail.com', NULL, '68/1, Kevaloor, Road, Thandal, Thandalam, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 6 Hours', '699', 'Pending', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:40:50', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(61, 'kommumaheshmahesh24@gmail.com', NULL, '2284+CQ4, Perumalpattu - Kottamedu Rd, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 2 Hours', '299', 'Pending', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 16:51:55', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(62, 'kommumaheshmahesh24@gmail.com', NULL, 'No:276, 6, MDR 447, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 6 Hours', '699', 'Pending', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-05 17:08:08', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(63, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Normal Auto', '48', 'Cash', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-06 14:07:58', '1234', NULL, NULL, NULL),
(64, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Normal Auto', '48', 'Cash', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-06 14:07:59', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(65, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Saveetha Nagar, Thandalam, Kanchipuram - Chennai Rd, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Normal Auto', '46', 'UPI', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-06 14:08:33', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(66, 'kommumaheshmahesh24@gmail.com', NULL, '262/11B, SH-50B, Mevalurkuppam, Sriperumbudur, Thandal, Chennai, Kuthambakkam, Tamil Nadu 602105, India', 'Main Block, Mevalurkuppam, Tamil Nadu 602105, India', 'Extra Space Auto', '52', 'Cash', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-06 14:16:27', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(67, 'kommumaheshmahesh24@gmail.com', NULL, 'ASV COMPLEC, No3, Bangalore high road, near Pandiyan hotel, Thandal, Thandalam, Mevalurkuppam, Tamil Nadu 602105, India', '22C7+CR, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '62', 'Cash', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-06 14:16:55', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(68, 'kommumaheshmahesh24@gmail.com', NULL, '22F6+77H, Kuthambakkam, Tamil Nadu 602105, India', '22F5+5JF, Kuthambakkam, Tamil Nadu 602105, India', 'B2B Delivery - Dairy', '149', 'Cash', '1234', 'accepted', 1, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-06 14:37:44', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(69, 'kommumaheshmahesh24@gmail.com', NULL, '2296+PH7, Thandal, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', '22F6+77H, Kuthambakkam, Tamil Nadu 602105, India', 'B2B Delivery - Beverages', '159', 'Cash', '1234', 'accepted', 1, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-06 14:43:16', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(70, 'velpulavinay1@gmail.com', NULL, 'Q9X8+XX GRR farms, Beggilipalle, Poduru, Andhra Pradesh 517425, India', '2295+75F, Thandal, Mevalurkuppam, Tamil Nadu 602105, India', 'Normal Auto', '2724', 'Cash', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-06 15:13:45', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL),
(71, 'kommumaheshmahesh24@gmail.com', NULL, '22JC+V3M, Chethipet Road, Kuthambakkam, Parvatharajapuram, Tamil Nadu 602105, India', 'Rental Service', 'Auto Rental - 4 Hours', '499', 'Pending', '1234', 'pending', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-07 03:00:56', '1234', NULL, NULL, NULL),
(72, 'kommumaheshmahesh24@gmail.com', NULL, 'Katagaram Galada Fram, Street, Mevalurkuppam, Kuthambakkam, Tamil Nadu 602105, India', '309/2, A Block 100, Chettipedu Village, Thandalam Post, Taluk, Sriperumbudur, Kuthambakkam, Tamil Nadu 602105, India', 'Extra Space Auto', '53', 'Cash', '1234', 'accepted', 0, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-01-07 03:01:53', '1234', 'kommumaheshmahesh24@gmail.com', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `support_requests`
--

CREATE TABLE `support_requests` (
  `id` int(11) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `user_type` enum('customer','driver','transporter') NOT NULL,
  `issue_subject` varchar(255) DEFAULT 'General Inquiry',
  `message` text NOT NULL,
  `status` enum('open','in_progress','resolved') DEFAULT 'open',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transporters`
--

CREATE TABLE `transporters` (
  `id` int(11) NOT NULL,
  `business_name` varchar(100) NOT NULL,
  `owner_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `vehicle_type` varchar(50) NOT NULL,
  `license_no` varchar(50) NOT NULL,
  `reg_no` varchar(20) NOT NULL,
  `otp` varchar(6) DEFAULT NULL,
  `verified` int(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `fcm_token` text DEFAULT NULL,
  `is_online` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transporters`
--

INSERT INTO `transporters` (`id`, `business_name`, `owner_name`, `email`, `phone`, `vehicle_type`, `license_no`, `reg_no`, `otp`, `verified`, `created_at`, `fcm_token`, `is_online`) VALUES
(1, 'chakri', 'cha', 'kommumahesh275@gmail.com', '918978275375', 'Mini Truck', '987654321', 'KA-01-AB-1234', '312255', 1, '2026-01-02 08:11:10', NULL, 0),
(5, 'ABC Logistics', 'Mahesh', 'kommumaheshmahesh24@gmail.com', '9876543210', 'mini truck', 'LIC12345', 'KA01AB1234', NULL, 1, '2026-01-02 12:45:31', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `otp` varchar(6) DEFAULT NULL,
  `verified` int(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `otp`, `verified`, `created_at`) VALUES
(1, 'soodkcjc', 'kommumaheshmahesh24@gmail.com', NULL, '289426', 1, '2025-12-30 16:18:34'),
(2, 'mahesh', 'kommumahesh275@gmail.com', NULL, '103921', 1, '2025-12-30 17:15:43'),
(3, 'vinay', 'velpulavinay1@gmail.com', NULL, '236589', 1, '2026-01-06 15:12:38');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `b2b_catalog`
--
ALTER TABLE `b2b_catalog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `b2b_routes`
--
ALTER TABLE `b2b_routes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `drivers`
--
ALTER TABLE `drivers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rides`
--
ALTER TABLE `rides`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `support_requests`
--
ALTER TABLE `support_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transporters`
--
ALTER TABLE `transporters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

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
-- AUTO_INCREMENT for table `b2b_catalog`
--
ALTER TABLE `b2b_catalog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `b2b_routes`
--
ALTER TABLE `b2b_routes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `drivers`
--
ALTER TABLE `drivers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `rides`
--
ALTER TABLE `rides`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `support_requests`
--
ALTER TABLE `support_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transporters`
--
ALTER TABLE `transporters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
