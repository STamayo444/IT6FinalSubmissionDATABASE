-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 22, 2026 at 12:17 PM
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
-- Database: `tamayo_ecosystem`
--
CREATE DATABASE IF NOT EXISTS `tamayo_ecosystem` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tamayo_ecosystem`;

-- --------------------------------------------------------

--
-- Table structure for table `building_material`
--

DROP TABLE IF EXISTS `building_material`;
CREATE TABLE `building_material` (
  `MaterialID` int(11) NOT NULL,
  `SupplierID` int(11) DEFAULT NULL,
  `MaterialCategory` varchar(50) DEFAULT NULL,
  `Grade` varchar(50) DEFAULT NULL,
  `Size` varchar(50) DEFAULT NULL,
  `UnitOfMeasure` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `building_material`
--

INSERT INTO `building_material` (`MaterialID`, `SupplierID`, `MaterialCategory`, `Grade`, `Size`, `UnitOfMeasure`, `created_at`, `updated_at`) VALUES
(1, 1, 'Cement', 'Regular', '50kg Bag', 'Bag', '2026-05-04 10:24:45', '2026-05-04 10:24:45'),
(2, 2, 'Steel Bar', 'Grade 40', '12mm x 12m', 'Piece', '2026-05-04 10:24:45', '2026-05-04 10:24:45'),
(3, 3, 'Gravel', 'Coarse', '20mm', 'Cubic Meter', '2026-05-04 10:24:45', '2026-05-04 10:24:45'),
(4, 4, 'Sand', 'Fine', '1 Load', 'Cubic Meter', '2026-05-04 10:24:45', '2026-05-04 10:24:45'),
(5, 5, 'Plywood', 'Marine Grade', '4x8 ft', 'Sheet', '2026-05-04 10:24:45', '2026-05-04 10:24:45');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
CREATE TABLE `customer` (
  `CustomerID` int(11) NOT NULL,
  `CustomerName` varchar(100) NOT NULL,
  `ContactInfo` varchar(100) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`CustomerID`, `CustomerName`, `ContactInfo`, `Address`, `created_at`, `updated_at`) VALUES
(1, 'John Reyes', 'johnreyes@gmail.com', '42 Maple Street', '2026-05-04 10:24:25', '2026-05-04 10:24:25'),
(2, 'Maria Santos', 'maria.santos@yahoo.com', '18 Palm Avenue', '2026-05-04 10:24:25', '2026-05-04 10:24:25'),
(3, 'EcoBuild Corp', 'sales@ecobuild.com', '22 Greenway Admin Park', '2026-05-04 10:24:25', '2026-05-04 10:24:25'),
(4, 'Luz Martinez', 'luz.m@gmail.com', '89 Sunset Boulevard', '2026-05-04 10:24:25', '2026-05-04 10:24:25'),
(5, 'Harvey Cruz', 'harvey.cruz@project.com', '5B Cypress Lane', '2026-05-04 10:24:25', '2026-05-04 10:24:25'),
(6, 'Niki Zefanya', 'backburner@gmail.com', 'Jakarta', '2026-05-04 10:24:25', '2026-05-04 10:24:25'),
(7, 'Missy De Gracia', 'wiwi@gmail.com', 'Sta. Ana', '2026-05-04 10:24:25', '2026-05-04 10:24:25'),
(8, 'Than River Adolfoe', 'CrimStick@gmail.com', 'Out of School', '2026-05-04 10:24:25', '2026-05-04 10:24:25'),
(9, 'Selim Dot Com', 'waitingforscript@gmail.com', 'Germany', '2026-05-04 10:24:25', '2026-05-04 10:24:25');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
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
-- Table structure for table `interior_fixture`
--

DROP TABLE IF EXISTS `interior_fixture`;
CREATE TABLE `interior_fixture` (
  `FixtureID` int(11) NOT NULL,
  `SupplierID` int(11) DEFAULT NULL,
  `FixtureCategory` varchar(50) DEFAULT NULL,
  `Model` varchar(50) DEFAULT NULL,
  `ColorFinish` varchar(50) DEFAULT NULL,
  `WarrantyPeriod` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `interior_fixture`
--

INSERT INTO `interior_fixture` (`FixtureID`, `SupplierID`, `FixtureCategory`, `Model`, `ColorFinish`, `WarrantyPeriod`, `created_at`, `updated_at`) VALUES
(1, 1, 'Lighting', 'LX100', 'Matte White', 24, '2026-05-04 10:24:50', '2026-05-04 10:24:50'),
(2, 2, 'Faucet', 'FZ200', 'Chrome', 12, '2026-05-04 10:24:50', '2026-05-04 10:24:50'),
(3, 3, 'Sink', 'SK11', 'Glossy White', 36, '2026-05-04 10:24:50', '2026-05-04 10:24:50'),
(4, 4, 'Cabinet Handle', 'CH88', 'Brushed Nickel', 12, '2026-05-04 10:24:50', '2026-05-04 10:24:50'),
(5, 5, 'Doorknob', 'DN325', 'Matte Black', 18, '2026-05-04 10:24:50', '2026-05-04 10:24:50');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `low_stock_alert`
--

DROP TABLE IF EXISTS `low_stock_alert`;
CREATE TABLE `low_stock_alert` (
  `AlertID` int(11) NOT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `StockID` int(11) DEFAULT NULL,
  `AlertMessage` varchar(255) DEFAULT NULL,
  `AlertDate` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `low_stock_alert`
--

INSERT INTO `low_stock_alert` (`AlertID`, `ProductID`, `StockID`, `AlertMessage`, `AlertDate`) VALUES
(1, 1, 1, 'Stock below reorder level. Please restock soon.', '2026-04-28 17:14:26'),
(2, 1, 1, 'Stock below reorder level. Please restock soon.', '2026-04-28 09:14:26'),
(3, 1, 1, 'Stock below reorder level. Please restock soon.', '2026-04-29 12:11:31'),
(4, 1, 1, 'Stock below reorder level. Please restock soon.', '2026-04-29 04:11:31'),
(5, 2, 2, 'Stock below reorder level. Please restock soon.', '2026-05-06 18:02:29'),
(6, 2, 2, 'Stock below reorder level. Please restock soon.', '2026-05-06 18:16:24'),
(7, 2, 2, 'Stock below reorder level. Please restock soon.', '2026-05-06 10:16:24'),
(8, 2, 2, 'Stock below reorder level. Please restock soon.', '2026-05-18 17:53:36'),
(9, 2, 2, 'Stock below reorder level. Please restock soon.', '2026-05-18 09:53:36');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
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
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `OrderID` int(11) NOT NULL,
  `CustomerID` int(11) DEFAULT NULL,
  `OrderDate` date NOT NULL,
  `TotalAmount` decimal(10,2) DEFAULT 0.00,
  `status` enum('Pending','Confirmed','Completed','Cancelled') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`OrderID`, `CustomerID`, `OrderDate`, `TotalAmount`, `status`, `created_at`, `updated_at`) VALUES
(4, 4, '2024-09-23', 125.75, 'Completed', '2026-05-04 10:24:30', '2026-05-04 02:44:10'),
(7, 6, '2026-04-28', 1800.00, 'Completed', '2026-05-04 10:24:30', '2026-05-04 02:44:12'),
(10, 6, '2026-04-28', 89100.00, 'Completed', '2026-05-04 10:24:30', '2026-05-04 10:24:30'),
(11, 6, '2026-04-29', 153000.00, 'Completed', '2026-05-04 10:24:30', '2026-05-04 02:44:02'),
(12, 6, '2026-05-04', 3010.00, 'Completed', '2026-05-04 02:43:01', '2026-05-04 02:44:18'),
(14, 6, '2026-05-06', 3900.00, 'Pending', '2026-05-06 02:16:23', '2026-05-06 02:33:18'),
(15, 6, '2026-05-18', 75000.00, 'Completed', '2026-05-18 01:51:22', '2026-05-18 01:52:10'),
(16, 6, '2026-05-18', 10000.00, 'Pending', '2026-05-18 01:53:36', '2026-05-18 01:53:36');

-- --------------------------------------------------------

--
-- Table structure for table `order_detail`
--

DROP TABLE IF EXISTS `order_detail`;
CREATE TABLE `order_detail` (
  `OrderDetailID` int(11) NOT NULL,
  `OrderID` int(11) DEFAULT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `Quantity` int(11) DEFAULT NULL,
  `UnitPrice` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_detail`
--

INSERT INTO `order_detail` (`OrderDetailID`, `OrderID`, `ProductID`, `Quantity`, `UnitPrice`, `created_at`, `updated_at`) VALUES
(4, 4, 4, 15, 8.40, '2026-05-04 10:24:35', '2026-05-04 10:24:35'),
(7, 7, 3, 3, 600.00, '2026-05-04 10:24:35', '2026-05-04 10:24:35'),
(10, 10, 1, 99, 900.00, '2026-05-04 10:24:35', '2026-05-04 10:24:35'),
(11, 11, 1, 170, 900.00, '2026-05-04 10:24:35', '2026-05-04 10:24:35'),
(12, 12, 3, 1, 600.00, '2026-05-04 02:43:01', '2026-05-04 02:43:01'),
(13, 12, 5, 2, 15.00, '2026-05-04 02:43:01', '2026-05-04 02:43:01'),
(14, 12, 1, 1, 900.00, '2026-05-04 02:43:01', '2026-05-04 02:43:01'),
(15, 12, 2, 1, 500.00, '2026-05-04 02:43:01', '2026-05-04 02:43:01'),
(16, 12, 4, 1, 980.00, '2026-05-04 02:43:01', '2026-05-04 02:43:01'),
(17, 14, 1, 2, 900.00, '2026-05-06 02:16:23', '2026-05-06 02:16:23'),
(18, 14, 5, 1, 15.00, '2026-05-06 02:16:23', '2026-05-06 02:16:23'),
(19, 14, 4, 1, 980.00, '2026-05-06 02:16:24', '2026-05-06 02:16:24'),
(20, 14, 3, 1, 600.00, '2026-05-06 02:16:24', '2026-05-06 02:16:24'),
(21, 14, 2, 1, 500.00, '2026-05-06 02:16:24', '2026-05-06 02:16:24'),
(22, 15, 2, 150, 500.00, '2026-05-18 01:51:22', '2026-05-18 01:51:22'),
(23, 16, 2, 20, 500.00, '2026-05-18 01:53:36', '2026-05-18 01:53:36');

--
-- Triggers `order_detail`
--
DROP TRIGGER IF EXISTS `trg_update_order_total`;
DELIMITER $$
CREATE TRIGGER `trg_update_order_total` AFTER INSERT ON `order_detail` FOR EACH ROW BEGIN
    UPDATE Orders
    SET TotalAmount = (
        SELECT SUM(Quantity * UnitPrice)
        FROM Order_Detail
        WHERE OrderID = NEW.OrderID
    )
    WHERE OrderID = NEW.OrderID;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
CREATE TABLE `product` (
  `ProductID` int(11) NOT NULL,
  `SupplierID` int(11) DEFAULT NULL,
  `ProductName` varchar(100) NOT NULL,
  `Description` text DEFAULT NULL,
  `UnitPrice` decimal(10,2) NOT NULL,
  `category` enum('Building Material','Interior Fixture','General') DEFAULT 'General',
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`ProductID`, `SupplierID`, `ProductName`, `Description`, `UnitPrice`, `category`, `image`, `created_at`, `updated_at`) VALUES
(1, 1, 'Pull-Out Pantry 6-Layer', 'Adjustable Height:\r\nD 458 x W 350 x H 2000', 900.00, 'Interior Fixture', 'products/zt3bslMkzFYllXNFZ28pjHzTeUcjk4Juvh3yJwjb.jpg', '2026-05-04 10:24:07', '2026-05-04 10:24:07'),
(2, 2, 'Steel Deck', 'Made from high-quality standard steel sheets attached or fastened on both ends across joints.', 500.00, 'Building Material', 'products/UpoLhL4LUrOUIEuEiAHNnyRPWzDuZHIn0vXdqXt3.jpg', '2026-05-04 10:24:07', '2026-05-04 10:24:07'),
(3, 3, 'Ultra Tile', 'A design derived from concrete tiles.', 600.00, 'Building Material', 'products/nv88oihWbIfeBJGeyHTH4s2CLN7R4zSSfMerPr8N.png', '2026-05-04 10:24:07', '2026-05-04 10:24:07'),
(4, 4, 'Pull-Out Faucets for Kitchen Sink', 'Upgrade your kitchen with our Pull-Out Kitchen Faucets and enjoy the perfect blend of functionality and style.', 980.00, 'Interior Fixture', 'products/VTZBICFphl5gFOmuY7FTDUXbPOzydz7J62cJwrwQ.jpg', '2026-05-04 10:24:07', '2026-05-04 10:24:07'),
(5, 5, 'LED Striplights', 'Energy-efficient ceiling light', 15.00, 'Interior Fixture', 'products/rtDivhn6ylvOxUJMyLfgYUb6bMNoqgjpxL4zPt4u.jpg', '2026-05-04 10:24:07', '2026-05-04 10:24:07');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

DROP TABLE IF EXISTS `purchase_orders`;
CREATE TABLE `purchase_orders` (
  `id` int(11) NOT NULL,
  `SupplierID` int(11) DEFAULT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `Quantity` int(11) NOT NULL,
  `Status` enum('Pending','Approved','Received','Cancelled') DEFAULT 'Pending',
  `OrderDate` date NOT NULL,
  `Notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_orders`
--

INSERT INTO `purchase_orders` (`id`, `SupplierID`, `ProductID`, `Quantity`, `Status`, `OrderDate`, `Notes`, `created_at`, `updated_at`) VALUES
(1, 5, 1, 50, 'Received', '2026-04-29', NULL, '2026-04-28 20:07:45', '2026-04-28 20:07:51'),
(2, 1, 1, 39, 'Received', '2026-04-29', NULL, '2026-04-28 20:08:39', '2026-04-28 20:08:43'),
(3, 1, 1, 41, 'Received', '2026-04-29', NULL, '2026-04-28 20:12:37', '2026-04-28 21:04:51'),
(7, 2, 2, 50, 'Received', '2026-05-18', NULL, '2026-05-18 01:12:21', '2026-05-18 01:12:27');

-- --------------------------------------------------------

--
-- Table structure for table `restocking_record`
--

DROP TABLE IF EXISTS `restocking_record`;
CREATE TABLE `restocking_record` (
  `RestockingRecordID` int(11) NOT NULL,
  `SupplierID` int(11) DEFAULT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `Date` date NOT NULL,
  `InvoiceNo` varchar(50) DEFAULT NULL,
  `Quantity` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `restocking_record`
--

INSERT INTO `restocking_record` (`RestockingRecordID`, `SupplierID`, `ProductID`, `Date`, `InvoiceNo`, `Quantity`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2024-09-10', 'INV101', 50, '2026-05-04 10:24:40', '2026-05-04 10:24:40'),
(2, 2, 2, '2024-09-12', 'INV102', 100, '2026-05-04 10:24:40', '2026-05-04 10:24:40'),
(3, 3, 3, '2024-09-14', 'INV103', 40, '2026-05-04 10:24:40', '2026-05-04 10:24:40'),
(4, 4, 4, '2024-09-16', 'INV104', 80, '2026-05-04 10:24:40', '2026-05-04 10:24:40'),
(5, 5, 5, '2024-09-18', 'INV105', 25, '2026-05-04 10:24:40', '2026-05-04 10:24:40'),
(6, 5, 1, '2026-04-29', 'PO-0001', 50, '2026-05-04 10:24:40', '2026-05-04 10:24:40'),
(7, 1, 1, '2026-04-29', 'PO-0002', 39, '2026-05-04 10:24:40', '2026-05-04 10:24:40'),
(8, 1, 1, '2026-04-29', 'PO-0003', 41, '2026-05-04 10:24:40', '2026-05-04 10:24:40'),
(9, 2, 2, '2026-05-18', 'PO-0007', 50, '2026-05-18 01:12:27', '2026-05-18 01:12:27');

--
-- Triggers `restocking_record`
--
DROP TRIGGER IF EXISTS `trg_after_restock`;
DELIMITER $$
CREATE TRIGGER `trg_after_restock` AFTER INSERT ON `restocking_record` FOR EACH ROW BEGIN
    UPDATE Stock
    SET QuantityAvailable = QuantityAvailable + NEW.Quantity
    WHERE ProductID = NEW.ProductID;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('lsWYYq9680LalC9Vwp2m5BeHvlmFfgowkcsUYBrw', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.120.0 Chrome/142.0.7444.265 Electron/39.8.8 Safari/537.36', 'eyJfdG9rZW4iOiJ1R3FiZE0zZVpRbFhwSnBtQmZqZ3c2TE4zQnN2d2sxUTUybTVUSnVHIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDAifSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1779095227),
('Lz6SH4FY11Px2PvvXYXO33bN678AIW4EJh1v5eY6', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJyb3VrdmZ4RlJZeUM0b04wSVkwWkNrY2xvMW51OGhVaDdxa3AzYlpRIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDAiLCJyb3V0ZSI6bnVsbH0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxfQ==', 1779098047);

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

DROP TABLE IF EXISTS `stock`;
CREATE TABLE `stock` (
  `StockID` int(11) NOT NULL,
  `ProductID` int(11) DEFAULT NULL,
  `QuantityAvailable` int(11) DEFAULT 0,
  `ReorderLevel` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock`
--

INSERT INTO `stock` (`StockID`, `ProductID`, `QuantityAvailable`, `ReorderLevel`, `created_at`, `updated_at`) VALUES
(1, 1, 88, 40, '2026-05-04 10:24:19', '2026-05-06 02:16:23'),
(2, 2, 30, 50, '2026-05-04 10:24:19', '2026-05-18 01:53:36'),
(3, 3, 58, 30, '2026-05-04 10:24:19', '2026-05-06 02:16:24'),
(4, 4, 88, 40, '2026-05-04 10:24:19', '2026-05-06 02:16:24'),
(5, 5, 27, 15, '2026-05-04 10:24:19', '2026-05-06 02:16:23'),
(6, 2, 150, 100, '2026-05-18 01:10:58', '2026-05-18 09:12:27');

--
-- Triggers `stock`
--
DROP TRIGGER IF EXISTS `trg_low_stock_alert`;
DELIMITER $$
CREATE TRIGGER `trg_low_stock_alert` AFTER UPDATE ON `stock` FOR EACH ROW BEGIN
    IF NEW.QuantityAvailable < NEW.ReorderLevel THEN
        INSERT INTO Low_Stock_Alert(ProductID, StockID, AlertMessage)
        VALUES (NEW.ProductID, NEW.StockID, 'Stock below reorder level. Please restock soon.');
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

DROP TABLE IF EXISTS `supplier`;
CREATE TABLE `supplier` (
  `SupplierID` int(11) NOT NULL,
  `SupplierName` varchar(100) NOT NULL,
  `ContactInfo` varchar(100) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`SupplierID`, `SupplierName`, `ContactInfo`, `Address`, `created_at`, `updated_at`) VALUES
(1, 'ABC Supplies', 'abc@supplier.com', '123 Industrial Road', '2026-05-04 10:24:00', '2026-05-04 10:24:00'),
(2, 'MetroBuild Traders', 'metro@build.com', '45 Main Avenue', '2026-05-04 10:24:00', '2026-05-04 10:24:00'),
(3, 'GreenHaul Manufacturing', 'info@greenhaul.com', '18 Eco Street', '2026-05-04 10:24:00', '2026-05-04 10:24:00'),
(4, 'Prime Materials Co.', 'sales@primeco.com', '77 Steelworks Blvd', '2026-05-04 10:24:00', '2026-05-04 10:24:00'),
(5, 'EcoEdge Partners', 'contact@ecoedge.com', '5 Timberline Drive', '2026-05-04 10:24:00', '2026-05-04 10:24:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` enum('admin','customer') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`) VALUES
(1, 'Admin', 'admin@tamayo.com', NULL, '$2y$12$tl1wtxwig0UwxtINKQdJ..H4fU8phqqh/TKDZXKY8b5Gcr0G..07S', NULL, '2026-04-25 22:09:16', '2026-04-25 22:11:40', 'admin'),
(3, 'Niki Zefanya', 'backburner@gmail.com', NULL, '$2y$12$Up9f1fTtWUMbPjhlV.DVzeUYijDzYso.MfjLF93VA84tKpv4TV1VS', NULL, '2026-04-27 05:49:57', '2026-04-27 05:49:57', 'customer');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_low_stock`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_low_stock`;
CREATE TABLE `view_low_stock` (
`ProductName` varchar(100)
,`QuantityAvailable` int(11)
,`ReorderLevel` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_order_summary`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_order_summary`;
CREATE TABLE `view_order_summary` (
`OrderID` int(11)
,`CustomerName` varchar(100)
,`OrderDate` date
,`TotalAmount` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_product_stock`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_product_stock`;
CREATE TABLE `view_product_stock` (
`ProductID` int(11)
,`ProductName` varchar(100)
,`QuantityAvailable` int(11)
,`ReorderLevel` int(11)
,`StockStatus` varchar(16)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_supplier_product`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_supplier_product`;
CREATE TABLE `view_supplier_product` (
`SupplierName` varchar(100)
,`ProductName` varchar(100)
,`UnitPrice` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Structure for view `view_low_stock`
--
DROP TABLE IF EXISTS `view_low_stock`;

DROP VIEW IF EXISTS `view_low_stock`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_low_stock`  AS SELECT `p`.`ProductName` AS `ProductName`, `s`.`QuantityAvailable` AS `QuantityAvailable`, `s`.`ReorderLevel` AS `ReorderLevel` FROM (`product` `p` join `stock` `s` on(`p`.`ProductID` = `s`.`ProductID`)) WHERE `s`.`QuantityAvailable` < `s`.`ReorderLevel` ;

-- --------------------------------------------------------

--
-- Structure for view `view_order_summary`
--
DROP TABLE IF EXISTS `view_order_summary`;

DROP VIEW IF EXISTS `view_order_summary`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_order_summary`  AS SELECT `o`.`OrderID` AS `OrderID`, `c`.`CustomerName` AS `CustomerName`, `o`.`OrderDate` AS `OrderDate`, `o`.`TotalAmount` AS `TotalAmount` FROM (`orders` `o` join `customer` `c` on(`o`.`CustomerID` = `c`.`CustomerID`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_product_stock`
--
DROP TABLE IF EXISTS `view_product_stock`;

DROP VIEW IF EXISTS `view_product_stock`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_product_stock`  AS SELECT `p`.`ProductID` AS `ProductID`, `p`.`ProductName` AS `ProductName`, `s`.`QuantityAvailable` AS `QuantityAvailable`, `s`.`ReorderLevel` AS `ReorderLevel`, CASE WHEN `s`.`QuantityAvailable` < `s`.`ReorderLevel` THEN 'Low Stock' ELSE 'Sufficient Stock' END AS `StockStatus` FROM (`product` `p` join `stock` `s` on(`p`.`ProductID` = `s`.`ProductID`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_supplier_product`
--
DROP TABLE IF EXISTS `view_supplier_product`;

DROP VIEW IF EXISTS `view_supplier_product`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_supplier_product`  AS SELECT `s`.`SupplierName` AS `SupplierName`, `p`.`ProductName` AS `ProductName`, `p`.`UnitPrice` AS `UnitPrice` FROM (`supplier` `s` join `product` `p` on(`s`.`SupplierID` = `p`.`SupplierID`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `building_material`
--
ALTER TABLE `building_material`
  ADD PRIMARY KEY (`MaterialID`),
  ADD KEY `SupplierID` (`SupplierID`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `interior_fixture`
--
ALTER TABLE `interior_fixture`
  ADD PRIMARY KEY (`FixtureID`),
  ADD KEY `SupplierID` (`SupplierID`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `low_stock_alert`
--
ALTER TABLE `low_stock_alert`
  ADD PRIMARY KEY (`AlertID`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `CustomerID` (`CustomerID`);

--
-- Indexes for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD PRIMARY KEY (`OrderDetailID`),
  ADD KEY `OrderID` (`OrderID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`ProductID`),
  ADD KEY `SupplierID` (`SupplierID`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `SupplierID` (`SupplierID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `restocking_record`
--
ALTER TABLE `restocking_record`
  ADD PRIMARY KEY (`RestockingRecordID`),
  ADD KEY `SupplierID` (`SupplierID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`StockID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`SupplierID`);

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
-- AUTO_INCREMENT for table `building_material`
--
ALTER TABLE `building_material`
  MODIFY `MaterialID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `CustomerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `interior_fixture`
--
ALTER TABLE `interior_fixture`
  MODIFY `FixtureID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `low_stock_alert`
--
ALTER TABLE `low_stock_alert`
  MODIFY `AlertID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `OrderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `order_detail`
--
ALTER TABLE `order_detail`
  MODIFY `OrderDetailID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `ProductID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `restocking_record`
--
ALTER TABLE `restocking_record`
  MODIFY `RestockingRecordID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `stock`
--
ALTER TABLE `stock`
  MODIFY `StockID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `SupplierID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `building_material`
--
ALTER TABLE `building_material`
  ADD CONSTRAINT `building_material_ibfk_1` FOREIGN KEY (`SupplierID`) REFERENCES `supplier` (`SupplierID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `interior_fixture`
--
ALTER TABLE `interior_fixture`
  ADD CONSTRAINT `interior_fixture_ibfk_1` FOREIGN KEY (`SupplierID`) REFERENCES `supplier` (`SupplierID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `customer` (`CustomerID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD CONSTRAINT `order_detail_ibfk_1` FOREIGN KEY (`OrderID`) REFERENCES `orders` (`OrderID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `order_detail_ibfk_2` FOREIGN KEY (`ProductID`) REFERENCES `product` (`ProductID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`SupplierID`) REFERENCES `supplier` (`SupplierID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_ibfk_1` FOREIGN KEY (`SupplierID`) REFERENCES `supplier` (`SupplierID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_orders_ibfk_2` FOREIGN KEY (`ProductID`) REFERENCES `product` (`ProductID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `restocking_record`
--
ALTER TABLE `restocking_record`
  ADD CONSTRAINT `restocking_record_ibfk_1` FOREIGN KEY (`SupplierID`) REFERENCES `supplier` (`SupplierID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `restocking_record_ibfk_2` FOREIGN KEY (`ProductID`) REFERENCES `product` (`ProductID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `stock`
--
ALTER TABLE `stock`
  ADD CONSTRAINT `stock_ibfk_1` FOREIGN KEY (`ProductID`) REFERENCES `product` (`ProductID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
