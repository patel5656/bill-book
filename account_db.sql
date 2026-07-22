-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 21, 2026 at 01:10 PM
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
-- Database: `account_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `date` datetime(3) NOT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'Present',
  `employeeId` int(11) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `date`, `status`, `employeeId`, `companyId`, `createdAt`, `updatedAt`) VALUES
(1, '2026-07-12 06:30:00.000', 'Present', 4, 1, '2026-07-07 06:54:13.699', '2026-07-07 06:54:13.699'),
(2, '2026-07-01 06:30:00.000', 'Present', 5, 1, '2026-07-07 06:54:25.467', '2026-07-07 06:54:25.467'),
(4, '2026-07-12 06:30:00.000', 'Present', 5, 1, '2026-07-07 06:54:58.106', '2026-07-07 06:54:58.106'),
(8, '2026-07-01 06:30:00.000', 'Present', 4, 1, '2026-07-07 06:55:15.757', '2026-07-07 06:55:15.757'),
(17, '2026-07-09 06:30:00.000', 'Half-Day', 4, 1, '2026-07-07 06:56:33.698', '2026-07-07 06:56:33.698'),
(18, '2026-07-09 06:30:00.000', 'Half-Day', 5, 1, '2026-07-07 06:56:36.802', '2026-07-07 06:56:36.802'),
(20, '2026-07-17 06:30:00.000', 'Present', 4, 1, '2026-07-07 06:59:16.150', '2026-07-07 06:59:16.150'),
(23, '2026-07-16 06:30:00.000', 'Present', 4, 1, '2026-07-07 07:22:13.521', '2026-07-07 07:22:13.521'),
(24, '2026-07-15 06:30:00.000', 'Present', 4, 1, '2026-07-07 07:22:14.109', '2026-07-07 07:22:14.109'),
(30, '2026-07-31 06:30:00.000', 'Present', 4, 1, '2026-07-07 07:24:48.945', '2026-07-07 07:24:48.945'),
(31, '2026-07-31 06:30:00.000', 'Present', 5, 1, '2026-07-07 07:24:50.882', '2026-07-07 07:24:50.882'),
(32, '2026-07-24 06:30:00.000', 'Present', 5, 1, '2026-07-07 07:24:52.306', '2026-07-07 07:24:52.306');

-- --------------------------------------------------------

--
-- Table structure for table `auditlog`
--

CREATE TABLE `auditlog` (
  `id` int(11) NOT NULL,
  `actionType` varchar(191) NOT NULL,
  `details` text DEFAULT NULL,
  `referenceId` varchar(191) DEFAULT NULL,
  `userName` varchar(191) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `billNumber` varchar(191) DEFAULT NULL,
  `ipAddress` varchar(191) DEFAULT NULL,
  `moduleName` varchar(191) DEFAULT NULL,
  `previousData` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`previousData`)),
  `updatedData` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`updatedData`)),
  `userRole` varchar(191) NOT NULL DEFAULT 'User'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auditlog`
--

INSERT INTO `auditlog` (`id`, `actionType`, `details`, `referenceId`, `userName`, `companyId`, `createdAt`, `billNumber`, `ipAddress`, `moduleName`, `previousData`, `updatedData`, `userRole`) VALUES
(1, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260703-1783068881324\",\"totalAmount\":1895.4441}', NULL, 'POS_USER', 1, '2026-07-03 08:54:41.350', NULL, NULL, NULL, NULL, NULL, 'User'),
(2, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260704-1783158158366\",\"totalAmount\":1941.4197}', NULL, 'POS_USER', 1, '2026-07-04 09:42:38.388', NULL, NULL, NULL, NULL, NULL, 'User'),
(3, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783316339253\",\"totalAmount\":2421.6687}', NULL, 'POS_USER', 1, '2026-07-06 05:38:59.273', NULL, NULL, NULL, NULL, NULL, 'User'),
(4, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783316524788\",\"totalAmount\":2650.3785000000003}', NULL, 'POS_USER', 1, '2026-07-06 05:42:04.814', NULL, NULL, NULL, NULL, NULL, 'User'),
(5, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783316960858\",\"totalAmount\":1256.85}', NULL, 'POS_USER', 1, '2026-07-06 05:49:20.865', NULL, NULL, NULL, NULL, NULL, 'User'),
(6, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783317193566\",\"totalAmount\":1029.924}', NULL, 'POS_USER', 1, '2026-07-06 05:53:13.572', NULL, NULL, NULL, NULL, NULL, 'User'),
(7, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783317221831\",\"totalAmount\":755.9369999999999}', NULL, 'POS_USER', 1, '2026-07-06 05:53:41.856', NULL, NULL, NULL, NULL, NULL, 'User'),
(8, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783317292947\",\"totalAmount\":718.137}', NULL, 'POS_USER', 1, '2026-07-06 05:54:52.954', NULL, NULL, NULL, NULL, NULL, 'User'),
(9, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783317340901\",\"totalAmount\":1121.648}', NULL, 'POS_USER', 1, '2026-07-06 05:55:40.918', NULL, NULL, NULL, NULL, NULL, 'User'),
(10, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783317370446\",\"totalAmount\":687.368}', NULL, 'POS_USER', 1, '2026-07-06 05:56:10.451', NULL, NULL, NULL, NULL, NULL, 'User'),
(11, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783317990022\",\"totalAmount\":781.9713999999999}', NULL, 'POS_USER', 1, '2026-07-06 06:06:30.039', NULL, NULL, NULL, NULL, NULL, 'User'),
(12, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783320788591\",\"totalAmount\":1207.9479999999999}', NULL, 'POS_USER', 1, '2026-07-06 06:53:08.598', NULL, NULL, NULL, NULL, NULL, 'User'),
(13, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783320846500\",\"totalAmount\":775.67}', NULL, 'POS_USER', 1, '2026-07-06 06:54:06.508', NULL, NULL, NULL, NULL, NULL, 'User'),
(14, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783320900579\",\"totalAmount\":656.208}', NULL, 'POS_USER', 1, '2026-07-06 06:55:00.595', NULL, NULL, NULL, NULL, NULL, 'User'),
(15, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260706-1783320961275\",\"totalAmount\":765.4780000000001}', NULL, 'POS_USER', 1, '2026-07-06 06:56:01.281', NULL, NULL, NULL, NULL, NULL, 'User'),
(16, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260707-1783405216875\",\"totalAmount\":365.69}', NULL, 'POS_USER', 1, '2026-07-07 06:20:16.886', NULL, NULL, NULL, NULL, NULL, 'User'),
(17, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783489395786\",\"totalAmount\":1712.158}', NULL, 'POS_USER', 1, '2026-07-08 05:43:16.045', NULL, NULL, NULL, NULL, NULL, 'User'),
(18, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783490163492\",\"totalAmount\":1712.158}', NULL, 'POS_USER', 1, '2026-07-08 05:56:03.513', NULL, NULL, NULL, NULL, NULL, 'User'),
(19, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783490228776\",\"totalAmount\":816.83}', NULL, 'POS_USER', 1, '2026-07-08 05:57:08.781', NULL, NULL, NULL, NULL, NULL, 'User'),
(20, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783490253174\",\"totalAmount\":372.4294}', NULL, 'POS_USER', 1, '2026-07-08 05:57:33.179', NULL, NULL, NULL, NULL, NULL, 'User'),
(21, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783490373172\",\"totalAmount\":343.588}', NULL, 'POS_USER', 1, '2026-07-08 05:59:33.179', NULL, NULL, NULL, NULL, NULL, 'User'),
(22, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783490405753\",\"totalAmount\":357.11199999999997}', NULL, 'POS_USER', 1, '2026-07-08 06:00:05.773', NULL, NULL, NULL, NULL, NULL, 'User'),
(23, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783490536061\",\"totalAmount\":816.83}', NULL, 'POS_USER', 1, '2026-07-08 06:02:16.077', NULL, NULL, NULL, NULL, NULL, 'User'),
(24, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783490626635\",\"totalAmount\":816.83}', NULL, 'POS_USER', 1, '2026-07-08 06:03:46.640', NULL, NULL, NULL, NULL, NULL, 'User'),
(25, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783491558925\",\"totalAmount\":669.732}', NULL, 'POS_USER', 1, '2026-07-08 06:19:18.932', NULL, NULL, NULL, NULL, NULL, 'User'),
(26, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783491596779\",\"totalAmount\":669.732}', NULL, 'POS_USER', 1, '2026-07-08 06:19:56.785', NULL, NULL, NULL, NULL, NULL, 'User'),
(27, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783491618075\",\"totalAmount\":669.732}', NULL, 'POS_USER', 1, '2026-07-08 06:20:18.079', NULL, NULL, NULL, NULL, NULL, 'User'),
(28, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783500688522\",\"totalAmount\":836.9}', NULL, 'POS_USER', 1, '2026-07-08 08:51:28.532', NULL, NULL, NULL, NULL, NULL, 'User'),
(29, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783500703403\",\"totalAmount\":363.2}', NULL, 'POS_USER', 1, '2026-07-08 08:51:43.410', NULL, NULL, NULL, NULL, NULL, 'User'),
(30, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260708-1783500712246\",\"totalAmount\":361}', NULL, 'POS_USER', 1, '2026-07-08 08:51:52.250', NULL, NULL, NULL, NULL, NULL, 'User'),
(31, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260709-1783576739831\",\"totalAmount\":2438.1019180000003}', NULL, 'POS_USER', 1, '2026-07-09 05:58:59.881', NULL, NULL, NULL, NULL, NULL, 'User'),
(32, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260709-1783576758643\",\"totalAmount\":259.89599999999996}', NULL, 'POS_USER', 1, '2026-07-09 05:59:18.649', NULL, NULL, NULL, NULL, NULL, 'User'),
(33, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260709-1783577054509\",\"totalAmount\":509.028}', NULL, 'POS_USER', 1, '2026-07-09 06:04:14.515', NULL, NULL, NULL, NULL, NULL, 'User'),
(34, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260709-1783588478556\",\"totalAmount\":2999.802}', NULL, 'POS_USER', 1, '2026-07-09 09:14:38.568', NULL, NULL, NULL, NULL, NULL, 'User'),
(35, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260709-1783589021936\",\"totalAmount\":5704.451999999999}', NULL, 'POS_USER', 1, '2026-07-09 09:23:41.944', NULL, NULL, NULL, NULL, NULL, 'User'),
(36, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260709-1783595205237\",\"totalAmount\":9615.606}', NULL, 'POS_USER', 1, '2026-07-09 11:06:45.259', NULL, NULL, NULL, NULL, NULL, 'User'),
(37, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-11 06:29:20.393', 'INV-1783751360367', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1783751360367\",\"customerId\":\"test4\",\"date\":\"2026-07-11\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":40,\"totalDiscount\":2230,\"freightCharges\":24,\"totalAmount\":34.56,\"totalGstAmount\":4.8,\"totalCgst\":2.4,\"totalSgst\":2.4,\"totalIgst\":0,\"tcsAmount\":5.76,\"items\":[{\"productId\":26,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":340,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":40,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":40,\"gstRate\":12,\"gstAmount\":4.8,\"cgst\":2.4,\"sgst\":2.4,\"igst\":0}]}', 'COMPANY_ADMIN'),
(38, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260711-1783756876472\",\"totalAmount\":1085.6664}', NULL, 'POS_USER', 1, '2026-07-11 08:01:16.534', NULL, NULL, NULL, NULL, NULL, 'User'),
(39, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-13 07:36:45.921', 'INV-1783928205817', '127.0.0.1', 'Sales Order', 'null', '{\"invoiceNo\":\"INV-1783928205817\",\"customerId\":6,\"date\":\"2026-07-13\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":343,\"totalDiscount\":0,\"freightCharges\":726,\"totalAmount\":1175.9,\"totalGstAmount\":3.396039603960389,\"totalCgst\":1.698019801980195,\"totalSgst\":1.698019801980195,\"totalIgst\":0,\"tcsAmount\":106.9,\"items\":[{\"productId\":1,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":344,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":343,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":343,\"gstRate\":1,\"gstAmount\":3.396039603960389,\"cgst\":1.698019801980195,\"sgst\":1.698019801980195,\"igst\":0}]}', 'COMPANY_ADMIN'),
(40, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-13 07:54:17.664', 'INV-1783929257637', '127.0.0.1', 'Customer Challan', 'null', '{\"invoiceNo\":\"INV-1783929257637\",\"customerId\":8,\"date\":\"2026-07-13\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":470,\"totalDiscount\":2320,\"freightCharges\":476,\"totalAmount\":476,\"totalGstAmount\":22.38095238095241,\"totalCgst\":11.1904761904762,\"totalSgst\":11.1904761904762,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":4,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":360,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":470,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":470,\"gstRate\":5,\"gstAmount\":22.38095238095241,\"cgst\":11.1904761904762,\"sgst\":11.1904761904762,\"igst\":0}]}', 'COMPANY_ADMIN'),
(41, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-13 07:55:06.826', 'INV-1783929306804', '127.0.0.1', 'Customer Challan', 'null', '{\"invoiceNo\":\"INV-1783929306804\",\"customerId\":8,\"date\":\"2026-07-13\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":340,\"totalDiscount\":340,\"freightCharges\":39,\"totalAmount\":39,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":3,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":340,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":340,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":340,\"gstRate\":0,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN'),
(42, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-13 10:37:19.065', 'INV-1783939038350', '127.0.0.1', 'Sales Order', 'null', '{\"invoiceNo\":\"INV-1783939038350\",\"customerId\":6,\"date\":\"2026-07-13\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":340,\"totalDiscount\":40.8,\"freightCharges\":98.7,\"totalAmount\":477.48,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":79.58,\"items\":[{\"productId\":3,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":340,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":340,\"discount1\":40.8,\"discount2\":0,\"imei\":\"\",\"amount\":299.2,\"gstRate\":0,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN'),
(43, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-13 11:22:16.148', 'INV-1783941736116', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1783941736116\",\"customerId\":2,\"date\":\"2026-07-13\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":0,\"totalDiscount\":0,\"freightCharges\":24,\"totalAmount\":28.8,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":4.8,\"items\":[{\"productId\":30,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":213,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":0,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":0,\"gstRate\":5,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN'),
(44, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260713-1783948433812\",\"totalAmount\":308}', NULL, 'POS_USER', 1, '2026-07-13 13:13:53.820', NULL, NULL, NULL, NULL, NULL, 'User'),
(45, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260713-1783948958971\",\"totalAmount\":308}', NULL, 'POS_USER', 1, '2026-07-13 13:22:38.977', NULL, NULL, NULL, NULL, NULL, 'User'),
(46, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260713-1783948977981\",\"totalAmount\":604.0584}', NULL, 'POS_USER', 1, '2026-07-13 13:22:57.987', NULL, NULL, NULL, NULL, NULL, 'User'),
(47, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-14 06:54:24.269', 'INV-1784012064110', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1784012064110\",\"customerId\":2,\"date\":\"2026-07-14\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":340,\"totalDiscount\":17,\"freightCharges\":0,\"totalAmount\":323,\"totalGstAmount\":15.38095238095241,\"totalCgst\":7.690476190476204,\"totalSgst\":7.690476190476204,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":3,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":340,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":340,\"discount1\":17,\"discount2\":0,\"imei\":\"\",\"amount\":323,\"gstRate\":5,\"gstAmount\":15.38095238095241,\"cgst\":7.690476190476204,\"sgst\":7.690476190476204,\"igst\":0}]}', 'COMPANY_ADMIN'),
(48, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-14 07:51:28.285', 'INV-1784015488220', '127.0.0.1', 'Sales Order', 'null', '{\"invoiceNo\":\"INV-1784015488220\",\"customerId\":8,\"date\":\"2026-07-14\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":35,\"totalDiscount\":9.744,\"freightCharges\":483,\"totalAmount\":4711.556,\"totalGstAmount\":0.4952156862745092,\"totalCgst\":0.2476078431372546,\"totalSgst\":0.2476078431372546,\"totalIgst\":0,\"tcsAmount\":4203.3,\"items\":[{\"productId\":31,\"productCode\":\"\",\"unit\":\"bag \",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":233,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":35,\"discount1\":4.2,\"discount2\":5.544,\"imei\":\"\",\"amount\":25.256,\"gstRate\":2,\"gstAmount\":0.4952156862745092,\"cgst\":0.2476078431372546,\"sgst\":0.2476078431372546,\"igst\":0}]}', 'COMPANY_ADMIN'),
(49, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260714-1784020760266\",\"totalAmount\":719.6}', NULL, 'POS_USER', 1, '2026-07-14 09:19:20.282', NULL, NULL, NULL, NULL, NULL, 'User'),
(50, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-14 10:34:34.485', 'INV-1784025274416', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1784025274416\",\"customerId\":4,\"date\":\"2026-07-14\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":343,\"totalDiscount\":0,\"freightCharges\":0,\"totalAmount\":343,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":1,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":344,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":343,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":343,\"gstRate\":0,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN'),
(51, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-14 10:43:22.949', 'INV-1784025802918', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1784025802918\",\"customerId\":2,\"date\":\"2026-07-14\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":343,\"totalDiscount\":0,\"freightCharges\":0,\"totalAmount\":343,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":1,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":344,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":343,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":343,\"gstRate\":0,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN'),
(52, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-14 10:50:57.582', 'INV-1784026257517', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1784026257517\",\"customerId\":5,\"date\":\"2026-07-14\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":320,\"totalDiscount\":0,\"freightCharges\":0,\"totalAmount\":320,\"totalGstAmount\":9.320388349514587,\"totalCgst\":4.660194174757294,\"totalSgst\":4.660194174757294,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":2,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":230,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":320,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":320,\"gstRate\":3,\"gstAmount\":9.320388349514587,\"cgst\":4.660194174757294,\"sgst\":4.660194174757294,\"igst\":0}]}', 'COMPANY_ADMIN'),
(53, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-14 10:52:36.857', 'INV-1784026356829', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1784026356829\",\"customerId\":4,\"date\":\"2026-07-14\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":343,\"totalDiscount\":0,\"freightCharges\":0,\"totalAmount\":343,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":1,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":344,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":343,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":343,\"gstRate\":0,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN'),
(54, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-14 11:00:27.782', 'INV-1784026827699', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1784026827699\",\"customerId\":12,\"date\":\"2026-07-14\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":343,\"totalDiscount\":0,\"freightCharges\":0,\"totalAmount\":343,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":1,\"productCode\":\"\",\"unit\":\"\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"listPrice\":0,\"mrp\":344,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":343,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":343,\"gstRate\":0,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN'),
(55, 'MARK_INVOICE_PAID', '{\"invoiceNo\":\"PUR-1784013849288\"}', NULL, '2', 1, '2026-07-15 06:11:33.872', NULL, NULL, NULL, NULL, NULL, 'User'),
(56, 'MARK_INVOICE_PAID', '{\"invoiceNo\":\"PUR-1783941886275\"}', NULL, '2', 1, '2026-07-15 06:11:40.279', NULL, NULL, NULL, NULL, NULL, 'User'),
(57, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260715-1784120712703\",\"totalAmount\":1146.123}', NULL, 'POS_USER', 1, '2026-07-15 13:05:12.731', NULL, NULL, NULL, NULL, NULL, 'User'),
(58, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260715-1784121592842\",\"totalAmount\":829.7783999999999}', NULL, 'POS_USER', 1, '2026-07-15 13:19:52.851', NULL, NULL, NULL, NULL, NULL, 'User'),
(59, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260715-1784122215862\",\"totalAmount\":1359.468}', NULL, 'POS_USER', 1, '2026-07-15 13:30:15.896', NULL, NULL, NULL, NULL, NULL, 'User'),
(60, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260715-1784123253102\",\"totalAmount\":2406.4524}', NULL, 'POS_USER', 1, '2026-07-15 13:47:33.136', NULL, NULL, NULL, NULL, NULL, 'User'),
(61, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260715-1784123516860\",\"totalAmount\":936.7974}', NULL, 'POS_USER', 1, '2026-07-15 13:51:56.867', NULL, NULL, NULL, NULL, NULL, 'User'),
(62, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260716-1784208301412\",\"totalAmount\":805.6224}', NULL, 'POS_USER', 1, '2026-07-16 13:25:01.424', NULL, NULL, NULL, NULL, NULL, 'User'),
(63, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260717-1784270585684\",\"totalAmount\":1452.4289999999999}', NULL, 'POS_USER', 1, '2026-07-17 06:43:05.776', NULL, NULL, NULL, NULL, NULL, 'User'),
(64, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260718-1784369273166\",\"totalAmount\":1947.86}', NULL, 'POS_USER', 1, '2026-07-18 10:07:53.218', NULL, NULL, NULL, NULL, NULL, 'User'),
(65, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260718-1784370095793\",\"totalAmount\":2092.02}', NULL, 'POS_USER', 1, '2026-07-18 10:21:35.854', NULL, NULL, NULL, NULL, NULL, 'User'),
(66, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260720-1784547086558\",\"totalAmount\":679.6}', NULL, 'POS_USER', 1, '2026-07-20 11:31:26.597', NULL, NULL, NULL, NULL, NULL, 'User'),
(67, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260720-1784547336506\",\"totalAmount\":693}', NULL, 'POS_USER', 1, '2026-07-20 11:35:36.528', NULL, NULL, NULL, NULL, NULL, 'User'),
(68, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260720-1784547556055\",\"totalAmount\":672.804}', NULL, 'POS_USER', 1, '2026-07-20 11:39:16.084', NULL, NULL, NULL, NULL, NULL, 'User'),
(69, 'POS_CHECKOUT', '{\"invoiceNo\":\"POS-20260720-1784547969258\",\"totalAmount\":379.26}', NULL, 'POS_USER', 1, '2026-07-20 11:46:09.281', NULL, NULL, NULL, NULL, NULL, 'User'),
(70, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-21 05:52:21.443', 'INV-1784613141334', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1784613141334\",\"customerId\":13,\"date\":\"2026-07-21\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":343,\"totalDiscount\":0,\"freightCharges\":0,\"totalAmount\":343,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":1,\"productCode\":\"\",\"unit\":\"PCS\",\"batchNo\":\"wait\",\"mfgDate\":\"2026-07-21\",\"expDate\":\"2026-07-25\",\"quantity\":1,\"freeQty\":0,\"primaryOpeningQty\":-29,\"secOpeningQty\":0,\"listPrice\":0,\"mrp\":344,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":343,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":343,\"gstRate\":0,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN'),
(71, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-21 06:28:45.924', 'INV-1784615325866', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1784615325866\",\"customerId\":\"\",\"date\":\"2026-07-21\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":343,\"totalDiscount\":0,\"freightCharges\":0,\"totalAmount\":343,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":1,\"productCode\":\"\",\"unit\":\"PCS\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"primaryOpeningQty\":-30,\"secOpeningQty\":0,\"listPrice\":0,\"mrp\":344,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":343,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":343,\"gstRate\":0,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN'),
(72, 'Create', NULL, NULL, 'Unknown User', 1, '2026-07-21 06:29:18.603', 'INV-1784615358561', '127.0.0.1', 'Sales Invoice', 'null', '{\"invoiceNo\":\"INV-1784615358561\",\"customerId\":\"\",\"date\":\"2026-07-21\",\"paymentMode\":\"Cash\",\"remark\":\"\",\"subTotal\":343,\"totalDiscount\":540,\"freightCharges\":0,\"totalAmount\":0,\"totalGstAmount\":0,\"totalCgst\":0,\"totalSgst\":0,\"totalIgst\":0,\"tcsAmount\":0,\"items\":[{\"productId\":1,\"productCode\":\"\",\"unit\":\"PCS\",\"batchNo\":\"\",\"mfgDate\":\"\",\"expDate\":\"\",\"quantity\":1,\"freeQty\":0,\"primaryOpeningQty\":-31,\"secOpeningQty\":0,\"listPrice\":0,\"mrp\":344,\"purchasePrice\":0,\"salePrice\":0,\"wholeSalePrice\":0,\"price\":343,\"discount1\":0,\"discount2\":0,\"imei\":\"\",\"amount\":343,\"gstRate\":0,\"gstAmount\":0,\"cgst\":0,\"sgst\":0,\"igst\":0}]}', 'COMPANY_ADMIN');

-- --------------------------------------------------------

--
-- Table structure for table `bank`
--

CREATE TABLE `bank` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `balance` double NOT NULL DEFAULT 0,
  `address` varchar(191) DEFAULT NULL,
  `branch` varchar(191) DEFAULT NULL,
  `ifsc` varchar(191) DEFAULT NULL,
  `accountNo` varchar(191) DEFAULT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bankstatement`
--

CREATE TABLE `bankstatement` (
  `id` int(11) NOT NULL,
  `bankId` int(11) NOT NULL,
  `uploadDate` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `fileName` varchar(191) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `deletedAt` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bankstatementrecord`
--

CREATE TABLE `bankstatementrecord` (
  `id` int(11) NOT NULL,
  `statementId` int(11) NOT NULL,
  `date` datetime(3) NOT NULL,
  `description` text NOT NULL,
  `refNo` varchar(191) DEFAULT NULL,
  `debit` double NOT NULL DEFAULT 0,
  `credit` double NOT NULL DEFAULT 0,
  `balance` double NOT NULL DEFAULT 0,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banktransaction`
--

CREATE TABLE `banktransaction` (
  `id` int(11) NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `amount` double NOT NULL DEFAULT 0,
  `bankCharges` double NOT NULL DEFAULT 0,
  `remark` varchar(191) DEFAULT NULL,
  `fromBankId` int(11) DEFAULT NULL,
  `toBankId` int(11) DEFAULT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bom`
--

CREATE TABLE `bom` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bomitem`
--

CREATE TABLE `bomitem` (
  `id` int(11) NOT NULL,
  `bomId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `quantity` double NOT NULL DEFAULT 1,
  `unit` varchar(191) NOT NULL DEFAULT 'Units',
  `salePrice` double NOT NULL DEFAULT 0,
  `mrp` double NOT NULL DEFAULT 0,
  `wholesale` double NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branch`
--

CREATE TABLE `branch` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `code` varchar(191) DEFAULT NULL,
  `contact` varchar(191) DEFAULT NULL,
  `gstin` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `branch`
--

INSERT INTO `branch` (`id`, `name`, `code`, `contact`, `gstin`, `address`, `isActive`, `companyId`, `createdAt`, `updatedAt`) VALUES
(1, 'delhi', '234', '12345112345', 'e.G 1234312342', 'DELHI ', 1, 1, '2026-07-03 05:10:33.586', '2026-07-03 05:10:33.586');

-- --------------------------------------------------------

--
-- Table structure for table `cashbook`
--

CREATE TABLE `cashbook` (
  `id` int(11) NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `voucherNo` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `particular` varchar(191) NOT NULL,
  `accountName` varchar(191) NOT NULL,
  `paymentType` varchar(191) NOT NULL DEFAULT 'Cash',
  `cashIn` double NOT NULL DEFAULT 0,
  `cashOut` double NOT NULL DEFAULT 0,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `purchaseDiscount` double NOT NULL DEFAULT 0,
  `saleDiscount` double NOT NULL DEFAULT 0,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`, `purchaseDiscount`, `saleDiscount`, `isActive`, `companyId`, `createdAt`, `updatedAt`) VALUES
(5, 'Food', 110, 40, 1, 1, '2026-07-06 13:01:40.789', '2026-07-10 07:32:49.865'),
(6, 'Fashion', 0, 0, 1, 1, '2026-07-06 13:13:01.555', '2026-07-06 13:13:01.555'),
(7, 'Footwear', 0, 0, 1, 1, '2026-07-06 13:13:01.639', '2026-07-06 13:13:01.639'),
(8, 'Mobile', 0, 0, 1, 1, '2026-07-06 13:13:01.677', '2026-07-06 13:13:01.677'),
(9, 'Electronics', 0, 0, 1, 1, '2026-07-06 13:13:01.713', '2026-07-06 13:13:01.713'),
(10, 'Grocery', 0, 0, 1, 1, '2026-07-06 13:13:01.741', '2026-07-15 09:51:47.784'),
(11, 'Medical', 0, 0, 1, 1, '2026-07-06 13:13:01.761', '2026-07-06 13:13:01.761'),
(12, 'Cosmetics', 0, 0, 1, 1, '2026-07-06 13:13:01.788', '2026-07-15 09:51:44.103'),
(13, 'Furniture', 0, 0, 1, 1, '2026-07-06 13:13:01.812', '2026-07-06 13:13:01.812'),
(15, 'Clothes', 0, 0, 1, 1, '2026-07-06 13:27:32.395', '2026-07-06 13:27:32.395'),
(17, 'Boys', 0, 0, 1, 1, '2026-07-15 09:27:12.497', '2026-07-15 09:51:42.132'),
(18, 'Books', 0, 0, 1, 1, '2026-07-15 09:51:43.723', '2026-07-15 09:51:43.723'),
(19, 'Datsun', 0, 0, 1, 1, '2026-07-15 09:51:44.987', '2026-07-15 09:51:44.987'),
(20, 'Spares', 0, 0, 1, 1, '2026-07-15 09:51:45.520', '2026-07-15 09:51:45.520'),
(21, 'Hardware', 0, 0, 1, 1, '2026-07-15 09:51:46.905', '2026-07-15 09:51:46.905'),
(22, 'Pens', 0, 0, 1, 1, '2026-07-15 09:51:47.365', '2026-07-15 09:51:47.365'),
(23, 'Pestiside', 0, 0, 1, 1, '2026-07-15 09:51:48.790', '2026-07-15 09:51:48.790'),
(24, 'Womens', 0, 0, 1, 1, '2026-07-15 09:51:50.411', '2026-07-15 09:51:50.411'),
(25, 'Seeds', 0, 0, 1, 1, '2026-07-15 09:51:50.833', '2026-07-15 09:51:50.833'),
(26, 'Tab', 0, 0, 1, 1, '2026-07-15 09:51:51.275', '2026-07-15 09:51:51.275'),
(41, 'Boys', 0, 0, 1, 3, '2026-07-15 09:51:56.789', '2026-07-15 09:51:56.789'),
(42, 'Books', 0, 0, 1, 3, '2026-07-15 09:51:57.030', '2026-07-15 09:51:57.030'),
(43, 'Cosmetics', 0, 0, 1, 3, '2026-07-15 09:51:57.081', '2026-07-15 09:51:57.081'),
(44, 'Datsun', 0, 0, 1, 3, '2026-07-15 09:51:57.264', '2026-07-15 09:51:57.264'),
(45, 'Spares', 0, 0, 1, 3, '2026-07-15 09:51:57.314', '2026-07-15 09:51:57.314'),
(46, 'Hardware', 0, 0, 1, 3, '2026-07-15 09:51:57.594', '2026-07-15 09:51:57.594'),
(47, 'Pens', 0, 0, 1, 3, '2026-07-15 09:51:57.702', '2026-07-15 09:51:57.702'),
(48, 'Grocery', 0, 0, 1, 3, '2026-07-15 09:51:57.760', '2026-07-15 09:51:57.760'),
(49, 'Pestiside', 0, 0, 1, 3, '2026-07-15 09:51:57.903', '2026-07-15 09:51:57.903'),
(50, 'Womens', 0, 0, 1, 3, '2026-07-15 09:51:58.225', '2026-07-15 09:51:58.225'),
(51, 'Seeds', 0, 0, 1, 3, '2026-07-15 09:51:58.365', '2026-07-15 09:51:58.365'),
(52, 'Tab', 0, 0, 1, 3, '2026-07-15 09:51:58.732', '2026-07-15 09:51:58.732'),
(53, 'New', 10, 10, 1, 3, '2026-07-15 09:51:59.401', '2026-07-15 09:51:59.401');

-- --------------------------------------------------------

--
-- Table structure for table `categoryattribute`
--

CREATE TABLE `categoryattribute` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `isRequired` tinyint(1) NOT NULL DEFAULT 0,
  `order` int(11) NOT NULL DEFAULT 0,
  `categoryId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`options`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categoryattribute`
--

INSERT INTO `categoryattribute` (`id`, `name`, `type`, `isRequired`, `order`, `categoryId`, `createdAt`, `updatedAt`, `options`) VALUES
(3, 'Size', 'Multi Select', 0, 1, 6, '2026-07-06 13:13:01.595', '2026-07-06 13:13:01.595', '[\"XS\",\"S\",\"M\",\"L\",\"XL\",\"XXL\"]'),
(4, 'Color', 'Multi Select', 0, 2, 6, '2026-07-06 13:13:01.603', '2026-07-06 13:13:01.603', '[\"Black\",\"White\",\"Blue\",\"Red\",\"Green\",\"Yellow\"]'),
(5, 'Fabric', 'Dropdown', 0, 3, 6, '2026-07-06 13:13:01.622', '2026-07-06 13:13:01.622', '[\"Cotton\",\"Linen\",\"Denim\",\"Silk\",\"Polyester\"]'),
(6, 'Brand', 'Text', 0, 4, 6, '2026-07-06 13:13:01.632', '2026-07-06 13:13:01.632', 'null'),
(7, 'Size', 'Multi Select', 0, 1, 7, '2026-07-06 13:13:01.655', '2026-07-06 13:13:01.655', '[\"5\",\"6\",\"7\",\"8\",\"9\",\"10\",\"11\"]'),
(8, 'Color', 'Multi Select', 0, 2, 7, '2026-07-06 13:13:01.663', '2026-07-06 13:13:01.663', '[\"Black\",\"Brown\",\"White\",\"Blue\"]'),
(9, 'Material', 'Dropdown', 0, 3, 7, '2026-07-06 13:13:01.670', '2026-07-06 13:13:01.670', '[\"Leather\",\"Canvas\",\"Rubber\",\"Mesh\"]'),
(10, 'RAM', 'Dropdown', 0, 1, 8, '2026-07-06 13:13:01.685', '2026-07-06 13:13:01.685', '[\"4GB\",\"6GB\",\"8GB\",\"12GB\",\"16GB\"]'),
(11, 'Storage', 'Dropdown', 0, 2, 8, '2026-07-06 13:13:01.693', '2026-07-06 13:13:01.693', '[\"64GB\",\"128GB\",\"256GB\",\"512GB\",\"1TB\"]'),
(12, 'Color', 'Multi Select', 0, 3, 8, '2026-07-06 13:13:01.700', '2026-07-06 13:13:01.700', '[\"Black\",\"Blue\",\"Silver\",\"Gold\",\"Green\"]'),
(13, 'IMEI', 'Text', 0, 4, 8, '2026-07-06 13:13:01.707', '2026-07-06 13:13:01.707', 'null'),
(14, 'Voltage', 'Dropdown', 0, 1, 9, '2026-07-06 13:13:01.720', '2026-07-06 13:13:01.720', '[\"110V\",\"220V\"]'),
(15, 'Warranty', 'Dropdown', 0, 2, 9, '2026-07-06 13:13:01.726', '2026-07-06 13:13:01.726', '[\"6 Months\",\"1 Year\",\"2 Years\",\"3 Years\"]'),
(16, 'Brand', 'Text', 0, 3, 9, '2026-07-06 13:13:01.734', '2026-07-06 13:13:01.734', 'null'),
(17, 'Unit', 'Dropdown', 0, 1, 10, '2026-07-06 13:13:01.748', '2026-07-06 13:13:01.748', '[\"Kg\",\"Gram\",\"Litre\",\"ml\",\"Packet\",\"Piece\"]'),
(18, 'Weight', 'Text', 0, 2, 10, '2026-07-06 13:13:01.754', '2026-07-06 13:13:01.754', 'null'),
(19, 'Batch No', 'Text', 0, 1, 11, '2026-07-06 13:13:01.767', '2026-07-06 13:13:01.767', 'null'),
(20, 'Expiry Date', 'Text', 0, 2, 11, '2026-07-06 13:13:01.775', '2026-07-06 13:13:01.775', 'null'),
(21, 'Manufacturer', 'Text', 0, 3, 11, '2026-07-06 13:13:01.782', '2026-07-06 13:13:01.782', 'null'),
(22, 'Shade', 'Multi Select', 0, 1, 12, '2026-07-06 13:13:01.795', '2026-07-06 13:13:01.795', '[\"Light\",\"Medium\",\"Dark\"]'),
(23, 'Size', 'Dropdown', 0, 2, 12, '2026-07-06 13:13:01.802', '2026-07-06 13:13:01.802', '[\"50ml\",\"100ml\",\"200ml\"]'),
(24, 'Material', 'Dropdown', 0, 1, 13, '2026-07-06 13:13:01.822', '2026-07-06 13:13:01.822', '[\"Wood\",\"Steel\",\"Plastic\",\"Glass\"]'),
(25, 'Color', 'Multi Select', 0, 2, 13, '2026-07-06 13:13:01.830', '2026-07-06 13:13:01.830', '[\"Brown\",\"Black\",\"White\"]'),
(26, 'Size', 'Multi Select', 1, 1, 15, '2026-07-06 13:27:32.463', '2026-07-06 13:27:32.463', '[\"XS\",\"S\",\"M\",\"L\",\"XL\",\"XXL\",\"3XL\"]'),
(27, 'Color', 'Multi Select', 1, 2, 15, '2026-07-06 13:27:32.503', '2026-07-06 13:27:32.503', '[\"Black\",\"White\",\"Blue\",\"Red\",\"Green\",\"Yellow\",\"Pink\"]'),
(28, 'Composition / Salts (Generic Name)', 'Text', 0, 4, 11, '2026-07-15 09:00:26.442', '2026-07-15 09:00:26.442', 'null'),
(29, 'Potency / Strength (Dose)', 'Text', 0, 5, 11, '2026-07-15 09:00:26.456', '2026-07-15 09:00:26.456', 'null'),
(30, 'Drug Schedule Type', 'Dropdown', 0, 6, 11, '2026-07-15 09:00:26.466', '2026-07-15 09:00:26.466', '[\"Schedule H\",\"Schedule H1\",\"Schedule X\",\"OTC\",\"None\"]'),
(31, 'Size', 'Multi Select', 0, 1, 17, '2026-07-15 09:51:42.693', '2026-07-15 09:51:42.693', '[\"XS\",\"S\",\"M\",\"L\",\"XL\",\"XXL\",\"3XL\"]'),
(32, 'Color', 'Multi Select', 0, 2, 17, '2026-07-15 09:51:43.284', '2026-07-15 09:51:43.284', '[\"Black\",\"White\",\"Blue\",\"Red\",\"Green\",\"Yellow\",\"Pink\"]'),
(33, 'Part No', 'Text', 0, 1, 20, '2026-07-15 09:51:46.101', '2026-07-15 09:51:46.101', 'null'),
(34, 'Model/Vehicle', 'Text', 0, 2, 20, '2026-07-15 09:51:46.628', '2026-07-15 09:51:46.628', 'null'),
(35, 'Batch No', 'Text', 0, 1, 23, '2026-07-15 09:51:49.230', '2026-07-15 09:51:49.230', 'null'),
(36, 'Expiry Date', 'Text', 0, 2, 23, '2026-07-15 09:51:49.821', '2026-07-15 09:51:49.821', 'null'),
(37, 'Manufacturer', 'Text', 0, 3, 23, '2026-07-15 09:51:50.195', '2026-07-15 09:51:50.195', 'null'),
(38, 'Size', 'Multi Select', 0, 1, 24, '2026-07-15 09:51:50.639', '2026-07-15 09:51:50.639', '[\"XS\",\"S\",\"M\",\"L\",\"XL\",\"XXL\",\"3XL\"]'),
(39, 'Color', 'Multi Select', 0, 2, 24, '2026-07-15 09:51:50.754', '2026-07-15 09:51:50.754', '[\"Black\",\"White\",\"Blue\",\"Red\",\"Green\",\"Yellow\",\"Pink\"]'),
(40, 'Batch No', 'Text', 0, 1, 25, '2026-07-15 09:51:50.928', '2026-07-15 09:51:50.928', 'null'),
(41, 'Expiry Date', 'Text', 0, 2, 25, '2026-07-15 09:51:51.027', '2026-07-15 09:51:51.027', 'null'),
(42, 'Manufacturer', 'Text', 0, 3, 25, '2026-07-15 09:51:51.138', '2026-07-15 09:51:51.138', 'null'),
(43, 'Batch No', 'Text', 0, 1, 26, '2026-07-15 09:51:51.524', '2026-07-15 09:51:51.524', 'null'),
(44, 'Expiry Date', 'Text', 0, 2, 26, '2026-07-15 09:51:51.827', '2026-07-15 09:51:51.827', 'null'),
(45, 'Manufacturer', 'Text', 0, 3, 26, '2026-07-15 09:51:52.109', '2026-07-15 09:51:52.109', 'null'),
(46, 'Composition / Salts (Generic Name)', 'Text', 0, 4, 26, '2026-07-15 09:51:52.273', '2026-07-15 09:51:52.273', 'null'),
(47, 'Potency / Strength (Dose)', 'Text', 0, 5, 26, '2026-07-15 09:51:52.487', '2026-07-15 09:51:52.487', 'null'),
(48, 'Drug Schedule Type', 'Dropdown', 0, 6, 26, '2026-07-15 09:51:52.721', '2026-07-15 09:51:52.721', '[\"Schedule H\",\"Schedule H1\",\"Schedule X\",\"OTC\",\"None\"]'),
(71, 'Size', 'Multi Select', 0, 1, 41, '2026-07-15 09:51:56.843', '2026-07-15 09:51:56.843', '[\"XS\",\"S\",\"M\",\"L\",\"XL\",\"XXL\",\"3XL\"]'),
(72, 'Color', 'Multi Select', 0, 2, 41, '2026-07-15 09:51:56.938', '2026-07-15 09:51:56.938', '[\"Black\",\"White\",\"Blue\",\"Red\",\"Green\",\"Yellow\",\"Pink\"]'),
(73, 'Shade', 'Multi Select', 0, 1, 43, '2026-07-15 09:51:57.134', '2026-07-15 09:51:57.134', '[\"Light\",\"Medium\",\"Dark\"]'),
(74, 'Size', 'Dropdown', 0, 2, 43, '2026-07-15 09:51:57.205', '2026-07-15 09:51:57.205', '[\"50ml\",\"100ml\",\"200ml\"]'),
(75, 'Part No', 'Text', 0, 1, 45, '2026-07-15 09:51:57.365', '2026-07-15 09:51:57.365', 'null'),
(76, 'Model/Vehicle', 'Text', 0, 2, 45, '2026-07-15 09:51:57.427', '2026-07-15 09:51:57.427', 'null'),
(77, 'Unit', 'Dropdown', 0, 1, 48, '2026-07-15 09:51:57.809', '2026-07-15 09:51:57.809', '[\"Kg\",\"Gram\",\"Litre\",\"ml\",\"Packet\",\"Piece\"]'),
(78, 'Weight', 'Text', 0, 2, 48, '2026-07-15 09:51:57.856', '2026-07-15 09:51:57.856', 'null'),
(79, 'Batch No', 'Text', 0, 1, 49, '2026-07-15 09:51:58.028', '2026-07-15 09:51:58.028', 'null'),
(80, 'Expiry Date', 'Text', 0, 2, 49, '2026-07-15 09:51:58.125', '2026-07-15 09:51:58.125', 'null'),
(81, 'Manufacturer', 'Text', 0, 3, 49, '2026-07-15 09:51:58.174', '2026-07-15 09:51:58.174', 'null'),
(82, 'Size', 'Multi Select', 0, 1, 50, '2026-07-15 09:51:58.273', '2026-07-15 09:51:58.273', '[\"XS\",\"S\",\"M\",\"L\",\"XL\",\"XXL\",\"3XL\"]'),
(83, 'Color', 'Multi Select', 0, 2, 50, '2026-07-15 09:51:58.320', '2026-07-15 09:51:58.320', '[\"Black\",\"White\",\"Blue\",\"Red\",\"Green\",\"Yellow\",\"Pink\"]'),
(84, 'Batch No', 'Text', 0, 1, 51, '2026-07-15 09:51:58.426', '2026-07-15 09:51:58.426', 'null'),
(85, 'Expiry Date', 'Text', 0, 2, 51, '2026-07-15 09:51:58.551', '2026-07-15 09:51:58.551', 'null'),
(86, 'Manufacturer', 'Text', 0, 3, 51, '2026-07-15 09:51:58.673', '2026-07-15 09:51:58.673', 'null'),
(87, 'Batch No', 'Text', 0, 1, 52, '2026-07-15 09:51:58.780', '2026-07-15 09:51:58.780', 'null'),
(88, 'Expiry Date', 'Text', 0, 2, 52, '2026-07-15 09:51:58.830', '2026-07-15 09:51:58.830', 'null'),
(89, 'Manufacturer', 'Text', 0, 3, 52, '2026-07-15 09:51:58.876', '2026-07-15 09:51:58.876', 'null'),
(90, 'Composition / Salts (Generic Name)', 'Text', 0, 4, 52, '2026-07-15 09:51:58.926', '2026-07-15 09:51:58.926', 'null'),
(91, 'Potency / Strength (Dose)', 'Text', 0, 5, 52, '2026-07-15 09:51:58.985', '2026-07-15 09:51:58.985', 'null'),
(92, 'Drug Schedule Type', 'Dropdown', 0, 6, 52, '2026-07-15 09:51:59.268', '2026-07-15 09:51:59.268', '[\"Schedule H\",\"Schedule H1\",\"Schedule X\",\"OTC\",\"None\"]');

-- --------------------------------------------------------

--
-- Table structure for table `categoryunit`
--

CREATE TABLE `categoryunit` (
  `id` int(11) NOT NULL,
  `categoryId` int(11) NOT NULL,
  `unitId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `commissiontype`
--

CREATE TABLE `commissiontype` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `commissiontype`
--

INSERT INTO `commissiontype` (`id`, `name`, `isActive`, `companyId`, `createdAt`, `updatedAt`) VALUES
(1, '2', 1, 1, '2026-07-04 09:44:16.853', '2026-07-04 09:44:16.853'),
(2, '5', 1, 1, '2026-07-11 06:13:45.226', '2026-07-11 06:13:45.226');

-- --------------------------------------------------------

--
-- Table structure for table `company`
--

CREATE TABLE `company` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `ownerName` varchar(191) NOT NULL,
  `ownerEmail` varchar(191) NOT NULL,
  `status` enum('ACTIVE','TRIAL','EXPIRED','SUSPENDED') NOT NULL DEFAULT 'ACTIVE',
  `planId` int(11) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `address` varchar(191) DEFAULT NULL,
  `expireDate` datetime(3) DEFAULT NULL,
  `logo` longtext DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `planType` varchar(191) DEFAULT NULL,
  `startDate` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `company`
--

INSERT INTO `company` (`id`, `name`, `ownerName`, `ownerEmail`, `status`, `planId`, `createdAt`, `updatedAt`, `address`, `expireDate`, `logo`, `phone`, `planType`, `startDate`) VALUES
(1, 'kiaan ', 'Admin', 'admin@gmail.com', 'ACTIVE', 2, '2026-07-02 11:12:05.934', '2026-07-21 10:59:40.636', 'jabalpur', NULL, NULL, '12345678978', NULL, NULL),
(3, 'Demo', 'Demo', 'demo@gmail.com', 'ACTIVE', 1, '2026-07-08 07:01:44.564', '2026-07-17 07:32:04.891', 'Address', '2026-08-08 00:00:00.000', 'data:image/jpeg;base64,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', '9876553321', 'Monthly', '2026-07-08 00:00:00.000'),
(4, 'kiaan', 'lalit', 'lalit@gmail.com', 'SUSPENDED', 2, '2026-07-17 07:27:42.461', '2026-07-17 07:39:47.109', '', '2026-09-17 00:00:00.000', '', '234567898', 'Monthly', '2026-07-17 00:00:00.000'),
(5, 'kiann', 'demo ', 'demo1@gmail.com', 'SUSPENDED', 1, '2026-07-17 07:41:21.069', '2026-07-17 11:54:44.992', '', NULL, '', '', '', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `companysetting`
--

CREATE TABLE `companysetting` (
  `id` int(11) NOT NULL,
  `quickProduct` tinyint(1) NOT NULL DEFAULT 0,
  `partyFirst` tinyint(1) NOT NULL DEFAULT 0,
  `showShippingParty` tinyint(1) NOT NULL DEFAULT 0,
  `showCompany` tinyint(1) NOT NULL DEFAULT 0,
  `showProductCode` tinyint(1) NOT NULL DEFAULT 0,
  `showBatchNo` tinyint(1) NOT NULL DEFAULT 0,
  `compulsoryBatchNo` tinyint(1) NOT NULL DEFAULT 0,
  `showGST` tinyint(1) NOT NULL DEFAULT 0,
  `showHSN` tinyint(1) NOT NULL DEFAULT 0,
  `showMRP` tinyint(1) NOT NULL DEFAULT 0,
  `showListPrice` tinyint(1) NOT NULL DEFAULT 0,
  `showPurchasePrice` tinyint(1) NOT NULL DEFAULT 0,
  `showDiscount` tinyint(1) NOT NULL DEFAULT 0,
  `hideTotalDiscount` tinyint(1) NOT NULL DEFAULT 0,
  `hideFreightCharge` tinyint(1) NOT NULL DEFAULT 0,
  `showPriceFirst` tinyint(1) NOT NULL DEFAULT 0,
  `showUnit` tinyint(1) NOT NULL DEFAULT 0,
  `showWarning` tinyint(1) NOT NULL DEFAULT 0,
  `negativeStockLock` tinyint(1) NOT NULL DEFAULT 0,
  `useProductCode` tinyint(1) NOT NULL DEFAULT 0,
  `useBarcode` tinyint(1) NOT NULL DEFAULT 0,
  `usePoints` tinyint(1) NOT NULL DEFAULT 0,
  `whatsapp` tinyint(1) NOT NULL DEFAULT 0,
  `sendWhatsapp` tinyint(1) NOT NULL DEFAULT 0,
  `sendSms` tinyint(1) NOT NULL DEFAULT 0,
  `mergePartyLedger` tinyint(1) NOT NULL DEFAULT 0,
  `partyTypeBoth` tinyint(1) NOT NULL DEFAULT 0,
  `interestOnInvoices` tinyint(1) NOT NULL DEFAULT 0,
  `voucherHead` varchar(191) DEFAULT NULL,
  `showCustomerChallan` tinyint(1) NOT NULL DEFAULT 1,
  `showCustomerInvoice` tinyint(1) NOT NULL DEFAULT 0,
  `showPurchaseOrder` tinyint(1) NOT NULL DEFAULT 1,
  `showSalesOrder` tinyint(1) NOT NULL DEFAULT 0,
  `currency` varchar(191) DEFAULT NULL,
  `whatsappHost` varchar(191) DEFAULT NULL,
  `lowStockQty` int(11) NOT NULL DEFAULT 5,
  `languagePreference` varchar(191) NOT NULL DEFAULT 'en',
  `invoiceLayout` varchar(191) NOT NULL DEFAULT 'default',
  `taxDisplayOption` varchar(191) NOT NULL DEFAULT 'EXCLUSIVE',
  `barcodeMode` varchar(191) NOT NULL DEFAULT 'MANUAL',
  `defaultQuantity` int(11) NOT NULL DEFAULT 1,
  `defaultWarehouseId` int(11) DEFAULT NULL,
  `defaultTerms` text DEFAULT NULL,
  `remarkSettings` text DEFAULT NULL,
  `extraColumnsName` varchar(191) DEFAULT '',
  `extraColumnsDefault` varchar(191) DEFAULT '',
  `defaultCommission` varchar(191) DEFAULT 'Normal',
  `barcodeHeads` varchar(191) DEFAULT '* M',
  `showSubInventory` tinyint(1) NOT NULL DEFAULT 0,
  `showProductCodeField` tinyint(1) NOT NULL DEFAULT 0,
  `showBrandField` tinyint(1) NOT NULL DEFAULT 0,
  `showCategoryField` tinyint(1) NOT NULL DEFAULT 1,
  `showGstApplicableField` tinyint(1) NOT NULL DEFAULT 1,
  `showHsnField` tinyint(1) NOT NULL DEFAULT 1,
  `showCreditSalePrice` tinyint(1) NOT NULL DEFAULT 0,
  `showWholesalePrice` tinyint(1) NOT NULL DEFAULT 0,
  `showSpecialPrice` tinyint(1) NOT NULL DEFAULT 0,
  `showSuperSpecialPrice` tinyint(1) NOT NULL DEFAULT 0,
  `showOpeningStock` tinyint(1) NOT NULL DEFAULT 0,
  `showMinimumQuantity` tinyint(1) NOT NULL DEFAULT 0,
  `showReorderQuantity` tinyint(1) NOT NULL DEFAULT 0,
  `showAutoQuantity` tinyint(1) NOT NULL DEFAULT 0,
  `showMultiLocation` tinyint(1) NOT NULL DEFAULT 0,
  `showUnitSection` tinyint(1) NOT NULL DEFAULT 1,
  `showBarcodeField` tinyint(1) NOT NULL DEFAULT 1,
  `showPurchasePriceCode` tinyint(1) NOT NULL DEFAULT 1,
  `purchasePriceMarkup` double NOT NULL DEFAULT 0,
  `purchasePriceCodeMap` varchar(191) DEFAULT 'OABCDEFGHI',
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `accountingFormat` tinyint(1) NOT NULL DEFAULT 0,
  `autoCreditInvoice` tinyint(1) NOT NULL DEFAULT 0,
  `batchDateInputType` varchar(191) DEFAULT 'Month',
  `billWisePayment` tinyint(1) NOT NULL DEFAULT 0,
  `categoryWiseDiscount` tinyint(1) NOT NULL DEFAULT 0,
  `customerWiseRate` tinyint(1) NOT NULL DEFAULT 0,
  `customerWiseRateType` varchar(191) DEFAULT 'Both',
  `defaultCashPayment` tinyint(1) NOT NULL DEFAULT 0,
  `defaultProductType` varchar(191) DEFAULT 'Product',
  `defaultUnit` varchar(191) DEFAULT 'pcs',
  `discountType` varchar(191) DEFAULT 'Both',
  `filterMethod` varchar(191) DEFAULT 'Default',
  `gstUqc` varchar(191) DEFAULT 'PCS-PIECES',
  `hideExpiryDate` tinyint(1) NOT NULL DEFAULT 0,
  `hideManufactureDate` tinyint(1) NOT NULL DEFAULT 0,
  `invoiceRoundUp` double NOT NULL DEFAULT 0,
  `manualQty` tinyint(1) NOT NULL DEFAULT 0,
  `manufacture` tinyint(1) NOT NULL DEFAULT 0,
  `pointsValue` double NOT NULL DEFAULT 0,
  `qtyWiseRate` tinyint(1) NOT NULL DEFAULT 0,
  `roundUpTo` int(11) NOT NULL DEFAULT 2,
  `saleByCommission` tinyint(1) NOT NULL DEFAULT 0,
  `salePrice` tinyint(1) NOT NULL DEFAULT 0,
  `saleProfit` double NOT NULL DEFAULT 0,
  `setReminderDate` tinyint(1) NOT NULL DEFAULT 0,
  `showBankDetails` tinyint(1) NOT NULL DEFAULT 0,
  `showBranches` tinyint(1) NOT NULL DEFAULT 0,
  `showBrandName` tinyint(1) NOT NULL DEFAULT 0,
  `showCashSalePrice` tinyint(1) NOT NULL DEFAULT 0,
  `showCategory` tinyint(1) NOT NULL DEFAULT 0,
  `showDueDays` tinyint(1) NOT NULL DEFAULT 0,
  `showStockQty` tinyint(1) NOT NULL DEFAULT 0,
  `singlePaymentMode` tinyint(1) NOT NULL DEFAULT 0,
  `tcs` double NOT NULL DEFAULT 0,
  `useStore` tinyint(1) NOT NULL DEFAULT 0,
  `voucherHeads` varchar(191) DEFAULT NULL,
  `wholeSalePrice` tinyint(1) NOT NULL DEFAULT 0,
  `wholeSaleProfit` double NOT NULL DEFAULT 0,
  `paymentReminderEnabled` tinyint(1) NOT NULL DEFAULT 0,
  `complainExtraColumn` text DEFAULT NULL,
  `showTechnician` tinyint(1) NOT NULL DEFAULT 1,
  `printSettings` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`printSettings`)),
  `showDiscount2` tinyint(1) NOT NULL DEFAULT 0,
  `primaryOpeningQty` tinyint(1) NOT NULL DEFAULT 0,
  `secOpeningQty` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `companysetting`
--

INSERT INTO `companysetting` (`id`, `quickProduct`, `partyFirst`, `showShippingParty`, `showCompany`, `showProductCode`, `showBatchNo`, `compulsoryBatchNo`, `showGST`, `showHSN`, `showMRP`, `showListPrice`, `showPurchasePrice`, `showDiscount`, `hideTotalDiscount`, `hideFreightCharge`, `showPriceFirst`, `showUnit`, `showWarning`, `negativeStockLock`, `useProductCode`, `useBarcode`, `usePoints`, `whatsapp`, `sendWhatsapp`, `sendSms`, `mergePartyLedger`, `partyTypeBoth`, `interestOnInvoices`, `voucherHead`, `showCustomerChallan`, `showCustomerInvoice`, `showPurchaseOrder`, `showSalesOrder`, `currency`, `whatsappHost`, `lowStockQty`, `languagePreference`, `invoiceLayout`, `taxDisplayOption`, `barcodeMode`, `defaultQuantity`, `defaultWarehouseId`, `defaultTerms`, `remarkSettings`, `extraColumnsName`, `extraColumnsDefault`, `defaultCommission`, `barcodeHeads`, `showSubInventory`, `showProductCodeField`, `showBrandField`, `showCategoryField`, `showGstApplicableField`, `showHsnField`, `showCreditSalePrice`, `showWholesalePrice`, `showSpecialPrice`, `showSuperSpecialPrice`, `showOpeningStock`, `showMinimumQuantity`, `showReorderQuantity`, `showAutoQuantity`, `showMultiLocation`, `showUnitSection`, `showBarcodeField`, `showPurchasePriceCode`, `purchasePriceMarkup`, `purchasePriceCodeMap`, `companyId`, `createdAt`, `updatedAt`, `accountingFormat`, `autoCreditInvoice`, `batchDateInputType`, `billWisePayment`, `categoryWiseDiscount`, `customerWiseRate`, `customerWiseRateType`, `defaultCashPayment`, `defaultProductType`, `defaultUnit`, `discountType`, `filterMethod`, `gstUqc`, `hideExpiryDate`, `hideManufactureDate`, `invoiceRoundUp`, `manualQty`, `manufacture`, `pointsValue`, `qtyWiseRate`, `roundUpTo`, `saleByCommission`, `salePrice`, `saleProfit`, `setReminderDate`, `showBankDetails`, `showBranches`, `showBrandName`, `showCashSalePrice`, `showCategory`, `showDueDays`, `showStockQty`, `singlePaymentMode`, `tcs`, `useStore`, `voucherHeads`, `wholeSalePrice`, `wholeSaleProfit`, `paymentReminderEnabled`, `complainExtraColumn`, `showTechnician`, `printSettings`, `showDiscount2`, `primaryOpeningQty`, `secOpeningQty`) VALUES
(15, 0, 0, 1, 1, 0, 1, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 1, 1, 1, 'INR', NULL, 5, 'en', 'default', 'EXCLUSIVE', 'MANUAL', 1, NULL, NULL, NULL, '', '', 'Normal', '* M', 0, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 3, 'OABCDEFGHI', 1, '2026-07-02 11:12:05.945', '2026-07-21 10:59:40.670', 0, 0, 'Month', 0, 0, 0, 'Percentage', 0, 'Product', 'pcs', 'Both', 'Default', 'PCS-PIECES', 0, 0, 0, 0, 0, 0, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 1, NULL, 1, '{\"Income Transaction\":{\"pageSize\":\"2inch\",\"transactionType\":\"General Template\",\"pdfFormat\":\"Thermal Print\",\"footerSettings\":{\"showQrCode\":true,\"showHsnSummary\":false,\"showCurrentOutstanding\":false,\"outstandingPosition\":\"After this Transaction\",\"showPaymentDetails\":true,\"labelTermsAndConditions\":\"Terms And Conditions\",\"labelThankYouNote\":\"Thank You Note\"},\"tableSettings\":{\"thItemName\":\"\",\"thHsnSac\":\"\",\"showThHsnSac\":true,\"thGst\":\"\",\"showThGst\":true,\"thQty\":\"\",\"showThQty\":true,\"thRate\":\"\",\"showThRate\":true,\"thDiscount\":\"\",\"showThDiscount\":true,\"thTaxableValue\":\"\",\"showThTaxableValue\":true,\"thTotalAmount\":\"\",\"showThTotalAmount\":true,\"tlIgst\":\"\",\"showTlIgst\":true,\"tlCgst\":\"\",\"showTlCgst\":true,\"tlSgst\":\"\",\"showTlSgst\":true,\"tlCess\":\"\",\"showTlCess\":true,\"tlTcs\":\"\",\"showTlTcs\":true,\"tlRoundOff\":\"\",\"showTlRoundOff\":true},\"headerSettings\":{\"showLogo\":false,\"showMobileNumber\":true,\"showEmail\":true,\"labelGstin\":\"GSTIN\",\"labelInvoiceNumber\":\"Invoice Number\",\"labelDate\":\"Date\",\"labelCustomer\":\"Customer\",\"labelAddress\":\"Address\",\"labelPartyContact\":\"Contact Number\",\"labelPartyPan\":\"Pan Number\",\"labelPartyGstin\":\"GSTIN\",\"partyContactNumber\":true,\"partyPanNumber\":true,\"partyGstin\":true,\"customFields\":[{\"name\":\"pass BILL3\",\"value\":\"1\"}],\"showMrp\":false,\"showPrimaryQty\":false,\"showSecondaryQty\":false,\"showDiscount1\":false,\"showDiscount2\":false,\"showDiscount\":false,\"showUnit\":false,\"showCompanyProductCode\":false,\"showBatchNo\":false,\"showHsn\":true,\"showPurchasePrice\":true},\"customization\":{\"thermalMarginRight\":\"0\",\"thermalNumPrint\":\"1\",\"thermalFontWeight\":\"400\",\"headerCompanyNameB\":true,\"headerCompanyNameU\":true,\"headerCompanyNameFontSize\":\"24\",\"headerCompanyAddressFontSize\":\"13\",\"headerLabelsFontSize\":\"11\",\"headerContentsFontSize\":\"11\",\"tableHeadingsFontSize\":\"11\",\"tableContentsFontSize\":\"11\",\"tableDescriptionFontSize\":\"9\",\"tableTotalFontSize\":\"13\",\"footerHeadingsFontSize\":\"11\",\"footerContentsFontSize\":\"11\",\"footerTermsFontSize\":\"12\",\"footerNoteFontSize\":\"12\"}},\"bankDetails\":{\"bankName\":\"sbi bank of india\",\"bankAccountName\":\"1213243543454\",\"bankBranch\":\"karanatak\",\"bankIfsc\":\"acb4657574232\",\"bankAccountNo\":\"5346757\",\"upiId\":\"4254\"}}', 0, 1, 0),
(16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 1, 0, 1, 0, NULL, NULL, 5, 'en', 'default', 'EXCLUSIVE', 'MANUAL', 1, NULL, NULL, NULL, '', '', 'Normal', '* M', 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 'OABCDEFGHI', 5, '2026-07-17 07:41:21.083', '2026-07-17 07:41:21.083', 0, 0, 'Month', 0, 0, 0, 'Both', 0, 'Product', 'pcs', 'Both', 'Default', 'PCS-PIECES', 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, 0, 0, 0, NULL, 1, NULL, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `complaint`
--

CREATE TABLE `complaint` (
  `id` int(11) NOT NULL,
  `complainDate` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `partyName` varchar(191) DEFAULT NULL,
  `productName` varchar(191) DEFAULT NULL,
  `technicianName` varchar(191) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `serviceAmount` double NOT NULL DEFAULT 0,
  `remark` text DEFAULT NULL,
  `location` varchar(191) DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'Pending',
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `deletedAt` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `complaint`
--

INSERT INTO `complaint` (`id`, `complainDate`, `partyName`, `productName`, `technicianName`, `details`, `serviceAmount`, `remark`, `location`, `status`, `companyId`, `createdAt`, `updatedAt`, `deletedAt`) VALUES
(1, '2026-07-11 00:00:00.000', 'Rahul Traders1', 'amul milk', 'demo ', 'fdsdf', 320, 'fsd', 'indore', 'Pending', 1, '2026-07-10 10:34:02.332', '2026-07-10 10:34:02.332', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `currency`
--

CREATE TABLE `currency` (
  `id` int(11) NOT NULL,
  `code` varchar(191) NOT NULL,
  `symbol` varchar(191) DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `city` varchar(191) DEFAULT NULL,
  `gstin` varchar(191) DEFAULT NULL,
  `mobile` varchar(191) DEFAULT NULL,
  `partyTags` varchar(191) DEFAULT NULL,
  `balance` double NOT NULL DEFAULT 0,
  `status` varchar(191) NOT NULL DEFAULT 'Active',
  `type` varchar(191) NOT NULL DEFAULT 'CUSTOMER',
  `dueDays` int(11) DEFAULT 7,
  `drugLicense` varchar(191) DEFAULT NULL,
  `pinCode` varchar(191) DEFAULT NULL,
  `gstApplicable` varchar(191) DEFAULT NULL,
  `state` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `partyType` varchar(191) DEFAULT NULL,
  `otherMobileNo` varchar(191) DEFAULT NULL,
  `partyLimit` double DEFAULT 0,
  `interestRate` double DEFAULT 0,
  `loyaltyPoints` int(11) DEFAULT 0,
  `joiningDate` varchar(191) DEFAULT NULL,
  `wholeParty` tinyint(1) DEFAULT 0,
  `sezParty` tinyint(1) DEFAULT 0,
  `focParty` tinyint(1) DEFAULT 0,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `deletedAt` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`id`, `name`, `phone`, `address`, `city`, `gstin`, `mobile`, `partyTags`, `balance`, `status`, `type`, `dueDays`, `drugLicense`, `pinCode`, `gstApplicable`, `state`, `email`, `partyType`, `otherMobileNo`, `partyLimit`, `interestRate`, `loyaltyPoints`, `joiningDate`, `wholeParty`, `sezParty`, `focParty`, `companyId`, `createdAt`, `updatedAt`, `deletedAt`) VALUES
(4, 'abc', '12345612345', '', 'jabalpur', '', '12345612345', 'abc traders', 0, 'Active', 'CUSTOMER', 7, '', '', 'GST', 'Karnataka', '', 'company', '', 0, 0, 10, '2026-06-04', 0, 0, 0, 1, '2026-07-02 13:18:56.155', '2026-07-20 11:16:54.490', NULL),
(13, 'demo ', '1234567898', 'pune demo ', 'pune', '455', '1234567898', 'ok', -45747, 'Active', 'CUSTOMER', 2, '', '452990', 'GST', 'Karnataka', 'demo@gmail.com', 'company', '456786980978', 10, 110, 30, '2026-06-04', 0, 0, 0, 1, '2026-07-20 08:42:28.726', '2026-07-21 05:52:21.421', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `customerpayment`
--

CREATE TABLE `customerpayment` (
  `id` int(11) NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `amount` double NOT NULL DEFAULT 0,
  `discount` double NOT NULL DEFAULT 0,
  `paymentType` varchar(191) NOT NULL DEFAULT 'IN',
  `paymentMode` varchar(191) NOT NULL DEFAULT 'Cash',
  `remark` varchar(191) DEFAULT NULL,
  `customerId` int(11) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customerpayment`
--

INSERT INTO `customerpayment` (`id`, `date`, `amount`, `discount`, `paymentType`, `paymentMode`, `remark`, `customerId`, `companyId`, `createdAt`, `updatedAt`) VALUES
(4, '2026-07-20 00:00:00.000', 545, 45545, 'IN', 'Cash', '435', 13, 1, '2026-07-20 11:03:32.892', '2026-07-20 11:03:32.892');

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `mobile` varchar(191) DEFAULT NULL,
  `city` varchar(191) DEFAULT NULL,
  `joiningDate` varchar(191) DEFAULT NULL,
  `designation` varchar(191) DEFAULT NULL,
  `salary` double NOT NULL DEFAULT 0,
  `paidHoliday` int(11) NOT NULL DEFAULT 0,
  `commission` double NOT NULL DEFAULT 0,
  `specialCommission` double NOT NULL DEFAULT 0,
  `totalSaleCommission` double NOT NULL DEFAULT 0,
  `commissionOnManufacturing` double NOT NULL DEFAULT 0,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `balance` double NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`id`, `name`, `mobile`, `city`, `joiningDate`, `designation`, `salary`, `paidHoliday`, `commission`, `specialCommission`, `totalSaleCommission`, `commissionOnManufacturing`, `companyId`, `createdAt`, `updatedAt`, `balance`) VALUES
(4, 'demo ', '1234567890', NULL, '2026-07-02', 'or', 2300, 20, 230, 2340, 1, 3, 1, '2026-07-02 12:47:06.056', '2026-07-02 12:47:06.056', 0),
(5, 'abz', '123456783', 'indore', '2026-07-02', 'okay', 12000, 1, 30, 40, 10, 1, 1, '2026-07-02 12:53:22.847', '2026-07-02 12:53:22.847', 0);

-- --------------------------------------------------------

--
-- Table structure for table `employeetransaction`
--

CREATE TABLE `employeetransaction` (
  `id` int(11) NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `amount` double NOT NULL DEFAULT 0,
  `type` varchar(191) NOT NULL,
  `discount` double NOT NULL DEFAULT 0,
  `remark` varchar(191) DEFAULT NULL,
  `balance` double NOT NULL DEFAULT 0,
  `employeeId` int(11) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense`
--

CREATE TABLE `expense` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `head` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `balance` double NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expense`
--

INSERT INTO `expense` (`id`, `name`, `head`, `type`, `isActive`, `companyId`, `createdAt`, `updatedAt`, `balance`) VALUES
(4, 'Office Rent', 'Rent Expenses', 'Operating Expenses', 1, 1, '2026-07-02 13:22:23.546', '2026-07-03 11:18:49.948', 0);

-- --------------------------------------------------------

--
-- Table structure for table `expensetransaction`
--

CREATE TABLE `expensetransaction` (
  `id` int(11) NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `expenseAmount` double NOT NULL DEFAULT 0,
  `paidAmount` double NOT NULL DEFAULT 0,
  `discount` double NOT NULL DEFAULT 0,
  `remark` varchar(191) DEFAULT NULL,
  `expenseId` int(11) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `followup`
--

CREATE TABLE `followup` (
  `id` int(11) NOT NULL,
  `reason` text NOT NULL,
  `reminderDate` varchar(191) NOT NULL,
  `customerId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `income`
--

CREATE TABLE `income` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `head` varchar(191) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `balance` double NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `income`
--

INSERT INTO `income` (`id`, `name`, `head`, `isActive`, `companyId`, `createdAt`, `updatedAt`, `balance`) VALUES
(1, 'Service Income', 'Service Revenue', 1, 1, '2026-07-02 13:23:55.952', '2026-07-02 13:23:55.952', 0);

-- --------------------------------------------------------

--
-- Table structure for table `incometransaction`
--

CREATE TABLE `incometransaction` (
  `id` int(11) NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `incomeAmount` double NOT NULL DEFAULT 0,
  `paidAmount` double NOT NULL DEFAULT 0,
  `discount` double NOT NULL DEFAULT 0,
  `remark` varchar(191) DEFAULT NULL,
  `incomeId` int(11) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `id` int(11) NOT NULL,
  `invoiceNo` varchar(191) NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `type` enum('PURCHASE_ORDER','PURCHASE','PURCHASE_RETURN','SALES','SALES_RETURN','CHALLAN','STOCK_TRANSFER','QUOTATION','ADJUSTMENT') NOT NULL DEFAULT 'SALES',
  `subTotal` double NOT NULL DEFAULT 0,
  `totalDiscount` double NOT NULL DEFAULT 0,
  `freightCharges` double NOT NULL DEFAULT 0,
  `totalAmount` double NOT NULL DEFAULT 0,
  `paymentMode` varchar(191) NOT NULL DEFAULT 'Cash',
  `remark` varchar(191) DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'PAID',
  `companyId` int(11) NOT NULL,
  `customerId` int(11) DEFAULT NULL,
  `warehouseId` int(11) DEFAULT NULL,
  `toWarehouseId` int(11) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `totalCgst` double NOT NULL DEFAULT 0,
  `totalIgst` double NOT NULL DEFAULT 0,
  `totalSgst` double NOT NULL DEFAULT 0,
  `totalGstAmount` double NOT NULL DEFAULT 0,
  `tcsAmount` double NOT NULL DEFAULT 0,
  `deletedAt` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoice`
--

INSERT INTO `invoice` (`id`, `invoiceNo`, `date`, `type`, `subTotal`, `totalDiscount`, `freightCharges`, `totalAmount`, `paymentMode`, `remark`, `status`, `companyId`, `customerId`, `warehouseId`, `toWarehouseId`, `createdAt`, `updatedAt`, `totalCgst`, `totalIgst`, `totalSgst`, `totalGstAmount`, `tcsAmount`, `deletedAt`) VALUES
(106, 'POS-20260716-1784208301412', '2026-07-16 13:25:01.412', 'SALES', 0, 8.1376, 0, 805.6224, 'Cash:805.6224', NULL, 'PAID', 1, NULL, NULL, NULL, '2026-07-16 13:25:01.414', '2026-07-16 13:25:01.414', 0, 0, 0, 0, 0, NULL),
(107, 'POS-20260717-1784270585684', '2026-07-17 06:43:05.684', 'SALES', 0, 14.671, 0, 1452.429, 'Cash:1452.4289999999999', NULL, 'PAID', 1, NULL, NULL, NULL, '2026-07-17 06:43:05.687', '2026-07-17 06:43:05.687', 0, 0, 0, 0, 0, NULL),
(108, 'POS-20260718-1784369273166', '2026-07-18 10:07:53.166', 'SALES', 0, 0, 0, 1947.86, 'Cash:1947.86', NULL, 'PAID', 1, NULL, NULL, NULL, '2026-07-18 10:07:53.170', '2026-07-18 10:07:53.170', 0, 0, 0, 0, 0, NULL),
(109, 'POS-20260718-1784370095793', '2026-07-18 10:21:35.793', 'SALES', 0, 0, 0, 2092.02, 'Cash:2092.02', NULL, 'PAID', 1, NULL, NULL, NULL, '2026-07-18 10:21:35.812', '2026-07-18 10:21:35.812', 0, 0, 0, 0, 0, NULL),
(116, 'POS-20260720-1784547086558', '2026-07-20 11:31:26.558', 'SALES', 0, 0, 0, 679.6, 'Cash:679.6', NULL, 'PAID', 1, NULL, NULL, NULL, '2026-07-20 11:31:26.580', '2026-07-20 11:31:26.580', 0, 0, 0, 0, 0, NULL),
(117, 'POS-20260720-1784547336506', '2026-07-20 11:35:36.506', 'SALES', 0, 7, 0, 693, 'Cash:693', NULL, 'PAID', 1, NULL, NULL, NULL, '2026-07-20 11:35:36.508', '2026-07-20 11:35:36.508', 0, 0, 0, 0, 0, NULL),
(118, 'POS-20260720-1784547556055', '2026-07-20 11:39:16.055', 'SALES', 0, 6.796, 0, 672.804, 'Cash:672.804', NULL, 'PAID', 1, NULL, NULL, NULL, '2026-07-20 11:39:16.075', '2026-07-20 11:39:16.075', 0, 0, 0, 0, 0, NULL),
(119, 'POS-20260720-1784547969258', '2026-07-20 11:46:09.258', 'SALES', 0, 72.24, 0, 379.26, 'Cash:379.26', NULL, 'PAID', 1, NULL, NULL, NULL, '2026-07-20 11:46:09.260', '2026-07-20 11:46:09.260', 0, 0, 0, 0, 0, NULL),
(120, 'INV-1784613141334', '2026-07-21 00:00:00.000', 'SALES', 343, 0, 0, 343, 'Cash', '', 'PAID', 1, 13, NULL, NULL, '2026-07-21 05:52:21.368', '2026-07-21 05:52:21.368', 0, 0, 0, 0, 0, NULL),
(121, 'INV-1784615325866', '2026-07-21 00:00:00.000', 'SALES', 343, 0, 0, 343, 'Cash', '', 'PAID', 1, NULL, NULL, NULL, '2026-07-21 06:28:45.887', '2026-07-21 06:28:45.887', 0, 0, 0, 0, 0, NULL),
(122, 'INV-1784615358561', '2026-07-21 00:00:00.000', 'SALES', 343, 540, 0, 0, 'Cash', '', 'PAID', 1, NULL, NULL, NULL, '2026-07-21 06:29:18.572', '2026-07-21 06:29:18.572', 0, 0, 0, 0, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `invoiceitem`
--

CREATE TABLE `invoiceitem` (
  `id` int(11) NOT NULL,
  `invoiceId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `freeQty` int(11) NOT NULL DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `discount1` double NOT NULL DEFAULT 0,
  `discount2` double NOT NULL DEFAULT 0,
  `imei` varchar(191) DEFAULT NULL,
  `amount` double NOT NULL DEFAULT 0,
  `gstRate` double NOT NULL DEFAULT 0,
  `cgst` double NOT NULL DEFAULT 0,
  `gstAmount` double NOT NULL DEFAULT 0,
  `igst` double NOT NULL DEFAULT 0,
  `sgst` double NOT NULL DEFAULT 0,
  `batchNo` varchar(191) DEFAULT NULL,
  `expDate` varchar(191) DEFAULT NULL,
  `mfgDate` varchar(191) DEFAULT NULL,
  `primaryOpeningQty` double DEFAULT 0,
  `secOpeningQty` double DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoiceitem`
--

INSERT INTO `invoiceitem` (`id`, `invoiceId`, `productId`, `quantity`, `freeQty`, `price`, `discount1`, `discount2`, `imei`, `amount`, `gstRate`, `cgst`, `gstAmount`, `igst`, `sgst`, `batchNo`, `expDate`, `mfgDate`, `primaryOpeningQty`, `secOpeningQty`) VALUES
(186, 106, 35, 1, 0, 340, 0, 0, NULL, 340, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(187, 106, 21, 1, 0, 423, 0, 0, NULL, 423, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(188, 107, 1, 2, 0, 343, 0, 0, NULL, 686, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(189, 107, 2, 1, 0, 320, 0, 0, NULL, 320, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(190, 107, 6, 1, 0, 430, 0, 0, NULL, 430, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(191, 108, 6, 1, 0, 430, 0, 0, NULL, 430, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(192, 108, 18, 1, 0, 350, 0, 0, NULL, 350, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(193, 108, 1, 1, 0, 343, 0, 0, NULL, 343, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(194, 108, 2, 1, 0, 320, 0, 0, NULL, 320, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(195, 108, 21, 1, 0, 423, 0, 0, NULL, 423, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(196, 109, 21, 2, 0, 423, 0, 0, NULL, 846, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(197, 109, 1, 1, 0, 343, 0, 0, NULL, 343, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(198, 109, 6, 1, 0, 430, 0, 0, NULL, 430, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(199, 109, 18, 1, 0, 350, 0, 0, NULL, 350, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(200, 116, 18, 1, 0, 350, 0, 0, NULL, 350, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(201, 116, 2, 1, 0, 320, 0, 0, NULL, 320, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(202, 117, 18, 2, 0, 350, 0, 0, NULL, 700, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(203, 118, 18, 1, 0, 350, 0, 0, NULL, 350, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(204, 118, 2, 1, 0, 320, 0, 0, NULL, 320, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(205, 119, 6, 1, 0, 430, 0, 0, NULL, 430, 0, 0, 0, 0, 0, NULL, NULL, NULL, 0, 0),
(206, 120, 1, 1, 0, 343, 0, 0, '', 343, 0, 0, 0, 0, 0, 'wait', '2026-07-25', '2026-07-21', 0, 0),
(207, 121, 1, 1, 0, 343, 0, 0, '', 343, 0, 0, 0, 0, 0, '', '', '', 0, 0),
(208, 122, 1, 1, 0, 343, 0, 0, '', 343, 0, 0, 0, 0, 0, '', '', '', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `loadingsheet`
--

CREATE TABLE `loadingsheet` (
  `id` int(11) NOT NULL,
  `sheetNo` varchar(191) NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `status` varchar(191) NOT NULL DEFAULT 'GENERATED',
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loadingsheetitem`
--

CREATE TABLE `loadingsheetitem` (
  `id` int(11) NOT NULL,
  `loadingSheetId` int(11) NOT NULL,
  `invoiceId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `location`
--

CREATE TABLE `location` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `code` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `branchId` int(11) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `location`
--

INSERT INTO `location` (`id`, `name`, `code`, `address`, `isActive`, `branchId`, `companyId`, `createdAt`, `updatedAt`) VALUES
(1, 'New Delhi', '12345', 'Address 123 Delhi', 1, 1, 1, '2026-07-07 11:04:00.413', '2026-07-07 11:04:15.011');

-- --------------------------------------------------------

--
-- Table structure for table `messagetemplate`
--

CREATE TABLE `messagetemplate` (
  `id` int(11) NOT NULL,
  `type` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `content` text NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `deletedAt` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `offer`
--

CREATE TABLE `offer` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `offerType` varchar(191) NOT NULL,
  `productSelection` varchar(191) NOT NULL,
  `discountType` varchar(191) DEFAULT NULL,
  `discountValue` varchar(191) DEFAULT NULL,
  `buyQty` int(11) DEFAULT NULL,
  `getQty` int(11) DEFAULT NULL,
  `startDate` varchar(191) DEFAULT NULL,
  `endDate` varchar(191) DEFAULT NULL,
  `schedule` varchar(191) DEFAULT NULL,
  `offerDescription` text DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'ACTIVE',
  `minCart` varchar(191) DEFAULT '-',
  `target` varchar(191) DEFAULT NULL,
  `type` varchar(191) DEFAULT NULL,
  `offerValue` varchar(191) DEFAULT NULL,
  `scheduleIcon` varchar(191) DEFAULT NULL,
  `usage` int(11) NOT NULL DEFAULT 0,
  `priority` varchar(191) DEFAULT 'P3',
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `offer`
--

INSERT INTO `offer` (`id`, `name`, `offerType`, `productSelection`, `discountType`, `discountValue`, `buyQty`, `getQty`, `startDate`, `endDate`, `schedule`, `offerDescription`, `status`, `minCart`, `target`, `type`, `offerValue`, `scheduleIcon`, `usage`, `priority`, `companyId`, `createdAt`, `updatedAt`) VALUES
(3, 'diwali', 'Flat Discount', 'Select Specific Category', 'Flat', '234', NULL, NULL, '2026-07-06', '2026-07-15', '2026-07-06 to 2026-07-15', 'e', 'ACTIVE', '-', 'CATEGORY: Mobile', 'FLAT', '₹234 OFF', 'CalendarClock', 0, 'P3', 1, '2026-07-07 09:02:54.359', '2026-07-07 09:02:54.359');

-- --------------------------------------------------------

--
-- Table structure for table `partysetting`
--

CREATE TABLE `partysetting` (
  `id` int(11) NOT NULL,
  `defaultDueDays` int(11) NOT NULL DEFAULT 7,
  `showPartyTags` tinyint(1) NOT NULL DEFAULT 1,
  `showDueDate` tinyint(1) NOT NULL DEFAULT 1,
  `extraColumns` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`extraColumns`)),
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `partysetting`
--

INSERT INTO `partysetting` (`id`, `defaultDueDays`, `showPartyTags`, `showDueDate`, `extraColumns`, `companyId`, `createdAt`, `updatedAt`) VALUES
(1, 2, 1, 0, '[{\"name\":\"ok\",\"defaultValue\":\"\"},{\"name\":\"tyr\",\"defaultValue\":\"\"}]', 1, '2026-07-02 13:17:30.859', '2026-07-15 05:50:27.878');

-- --------------------------------------------------------

--
-- Table structure for table `partytag`
--

CREATE TABLE `partytag` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `paymentbook`
--

CREATE TABLE `paymentbook` (
  `id` int(11) NOT NULL,
  `partyName` varchar(191) NOT NULL,
  `mobileNumber` varchar(191) DEFAULT NULL,
  `city` varchar(191) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `paymentbook`
--

INSERT INTO `paymentbook` (`id`, `partyName`, `mobileNumber`, `city`, `isActive`, `companyId`, `createdAt`, `updatedAt`) VALUES
(1, 'krish  Traders', '1234512345', 'rajesthan', 1, 1, '2026-07-02 13:25:37.144', '2026-07-02 13:25:37.144');

-- --------------------------------------------------------

--
-- Table structure for table `paymentbooktransaction`
--

CREATE TABLE `paymentbooktransaction` (
  `id` int(11) NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `paymentIn` double NOT NULL DEFAULT 0,
  `paymentOut` double NOT NULL DEFAULT 0,
  `discount` double NOT NULL DEFAULT 0,
  `remark` varchar(191) DEFAULT NULL,
  `paymentBookId` int(11) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `sku` varchar(191) NOT NULL,
  `barcode` varchar(191) DEFAULT NULL,
  `mrp` double NOT NULL DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `category` varchar(191) DEFAULT NULL,
  `brand` varchar(191) DEFAULT NULL,
  `colorVariant` varchar(191) DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'Active',
  `stock` int(11) NOT NULL DEFAULT 0,
  `tax` double NOT NULL DEFAULT 0,
  `hsnCode` varchar(191) DEFAULT NULL,
  `purchasePrice` double NOT NULL DEFAULT 0,
  `wholesalePrice` double NOT NULL DEFAULT 0,
  `creditSalePrice` double NOT NULL DEFAULT 0,
  `baseUnit` varchar(191) DEFAULT NULL,
  `purchaseUnit` varchar(191) DEFAULT NULL,
  `salesUnit` varchar(191) DEFAULT NULL,
  `lowStockAlert` int(11) NOT NULL DEFAULT 0,
  `reorderLevel` int(11) NOT NULL DEFAULT 0,
  `enableBatch` tinyint(1) NOT NULL DEFAULT 0,
  `enableExpiry` tinyint(1) NOT NULL DEFAULT 0,
  `enableImei` tinyint(1) DEFAULT 0,
  `hasBom` tinyint(1) DEFAULT 0,
  `qtySlabs` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`qtySlabs`)),
  `openingStockRate` double DEFAULT 0,
  `warehouse` varchar(191) DEFAULT NULL,
  `bomName` varchar(191) DEFAULT NULL,
  `isMultiLevel` tinyint(1) DEFAULT 0,
  `bomRecipe` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`bomRecipe`)),
  `syncOnline` tinyint(1) DEFAULT 0,
  `onlineProductName` varchar(191) DEFAULT NULL,
  `onlineProductDesc` text DEFAULT NULL,
  `onlineSalePrice` double DEFAULT 0,
  `ecommerceCategory` varchar(191) DEFAULT NULL,
  `productImage` longtext DEFAULT NULL,
  `commissionType` varchar(191) DEFAULT NULL,
  `size` varchar(191) DEFAULT NULL,
  `colour` varchar(191) DEFAULT NULL,
  `expiryMonth` varchar(191) DEFAULT NULL,
  `location` varchar(191) DEFAULT NULL,
  `hindiName` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `termsCondition` text DEFAULT NULL,
  `productTags` varchar(191) DEFAULT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `extraCharges` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`extraCharges`)),
  `rawMaterials` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`rawMaterials`)),
  `subInventory` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`subInventory`)),
  `subItems` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`subItems`)),
  `deletedAt` datetime(3) DEFAULT NULL,
  `asOfDate` varchar(191) DEFAULT NULL,
  `secOpeningQty` double DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`id`, `name`, `sku`, `barcode`, `mrp`, `price`, `category`, `brand`, `colorVariant`, `status`, `stock`, `tax`, `hsnCode`, `purchasePrice`, `wholesalePrice`, `creditSalePrice`, `baseUnit`, `purchaseUnit`, `salesUnit`, `lowStockAlert`, `reorderLevel`, `enableBatch`, `enableExpiry`, `enableImei`, `hasBom`, `qtySlabs`, `openingStockRate`, `warehouse`, `bomName`, `isMultiLevel`, `bomRecipe`, `syncOnline`, `onlineProductName`, `onlineProductDesc`, `onlineSalePrice`, `ecommerceCategory`, `productImage`, `commissionType`, `size`, `colour`, `expiryMonth`, `location`, `hindiName`, `description`, `termsCondition`, `productTags`, `companyId`, `createdAt`, `updatedAt`, `extraCharges`, `rawMaterials`, `subInventory`, `subItems`, `deletedAt`, `asOfDate`, `secOpeningQty`) VALUES
(1, 'amul butter', 'SKU-1784013572465-2890', '298172617', 344, 343, '', 'samasumang', 'orange', 'Deleted', -32, 0, '3343', 43, 0, 10, 'PCS - Pieces', 'PCS', 'PCS', 6, 3, 0, 0, 0, 0, '[]', 6, 'Main Warehouse', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, '', NULL, 'Product Testing', NULL, NULL, 1, '2026-07-02 11:36:26.770', '2026-07-21 06:43:23.190', '[]', '[]', '{}', '[]', '2026-07-21 06:43:23.189', NULL, 0),
(2, 'galaxy ', 'SKU1782999212322', '227139949', 230, 320, 'butter', 'samasumang', 'blue', 'Active', -12, 3, '231', 230, 120, 120, 'box', 'box', 'PCS', 0, 0, 0, 0, 0, 1, '[]', 0, 'Main Warehouse', 'pizza', 1, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-07-02 13:33:32.334', '2026-07-20 11:39:16.053', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(3, 'magi masala', 'SKU-077839', '234224', 340, 340, 'mobile', NULL, NULL, 'Deleted', -23, 0, '4227', 0, 0, 0, 'PCS', NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, 0, NULL, NULL, 0, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-07-02 13:47:57.853', '2026-07-17 05:59:14.456', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(4, 'amul milk', 'SKU-075633', '23154', 360, 470, 'mobile', 'samasumang', '', 'Deleted', -15, 5, '4321', 0, 0, 0, 'box', 'box', 'PCS', 0, 0, 0, 0, 0, 0, '[]', 0, 'Main Warehouse', '', 0, '[]', 0, '', '', 0, '', NULL, '10%', '34', 'blue', '05/07/2026', 'indore ', 'milk', 'gon', 'fe', 'supplier traders', 1, '2026-07-03 05:04:35.648', '2026-07-17 05:59:14.456', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(6, 'pizza', 'SKU-1784013087283-2113', '234225', 200, 430, 'Clothes', '', '', 'Active', -31, 5, '4223', 10, 0, 0, 'box', 'PCS', 'PCS', 0, 0, 0, 0, 0, 0, '[]', 0, 'Main Warehouse', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-07-04 09:37:32.495', '2026-07-20 11:46:09.252', '[]', '[]', '{}', '[]', '2026-07-17 05:59:14.428', NULL, 0),
(7, 'magi masala', 'SKU-272989', '23154', 230, 30, 'Clothes', 'nokia', 'red', 'Deleted', -5, 12, '', 340, 40, 18, 'box', 'box', 'PCS', 0, 0, 0, 0, 0, 0, '[]', 0, 'Main Warehouse', '', 0, '[]', 0, '', '', 0, '', NULL, '2', '34', 'blue', '05/07/2026', 'indore ', 'milk', 'gonewr', '', '', 1, '2026-07-04 09:44:33.003', '2026-07-17 05:59:14.456', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(8, 'froti', 'SKU-825169', '23154', 3540, 20, 'Clothes', NULL, NULL, 'Deleted', -9, 5, '', 0, 0, 0, 'box', NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, 0, NULL, NULL, 0, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-07-06 11:03:45.183', '2026-07-17 05:59:14.456', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(15, 'iphone', 'MOB001-1783405168660-1123', '164848115', 34350, 340, 'Mobile', 'apple', '', 'Deleted', -18, 1, '435', 340, 3430, 50, 'PCS - Pieces', 'BOX', 'PCS', 0, 0, 0, 0, 0, 0, '[{\"minQty\":\"1\",\"maxQty\":\"3\",\"price\":\"434\"}]', 0, 'Main Godown', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-07-07 06:19:28.665', '2026-07-17 05:59:14.456', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(18, 'shirt', 'SKU1783665115530-3949', '123099166', 500, 350, '', '', '', 'Active', -9, 0, '', 243, 340, 360, 'PCS - Pieces', 'BOX', 'PCS', 0, 0, 0, 0, 0, 0, '[]', 0, '', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, '2026-07-10 06:31:55.572', '2026-07-20 11:39:16.041', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(21, 'iphonepro', 'MOB001-1783665409651-4080', '628193135', 343, 423, 'Fashion', 'samasumang', '', 'Active', -8, 12, '35', 4324, 322, 312, 'packet', 'BOX', 'PCS', 0, 0, 0, 0, 0, 0, '[]', 0, '', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, '2026-07-10 06:36:49.656', '2026-07-18 10:21:35.760', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(23, 'test invoice ', 'SKU-1783750462786-2376', '234224', 20, 30, 'Fashion', NULL, NULL, 'Deleted', -1, 5, '4223', 0, 0, 0, 'Pack', NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, 0, NULL, NULL, 0, NULL, 0, NULL, NULL, 0, NULL, NULL, '2', '34', 'blue', '15/07/2026', NULL, 'milk', '', 'weqe', '', 1, '2026-07-11 06:14:22.807', '2026-07-17 05:59:14.456', '[]', '[]', '{}', '[]', '2026-07-17 05:59:14.428', NULL, 0),
(24, 'test 2 invoice', 'SKU-1783750802182-9359', '3533', 30, 30, 'Footwear', NULL, NULL, 'Deleted', -1, 12, 'ewe', 0, 0, 0, 'Pack', NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, 0, NULL, NULL, 0, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-07-11 06:20:02.227', '2026-07-17 05:59:14.456', '[]', '[]', '{}', '[]', '2026-07-17 05:59:14.428', NULL, 0),
(25, 'test 3 purchase', 'SKU-1783751058619-7627', '43345', 330, 30, 'Electronics', NULL, NULL, 'Deleted', 0, 12, '3242', 0, 0, 0, 'Pack', NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, 0, NULL, NULL, 0, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-07-11 06:24:18.634', '2026-07-17 05:59:14.456', '[]', '[]', '{}', '[]', '2026-07-17 05:59:14.428', NULL, 0),
(26, 'trst incoice4', 'SKU-1783751333695-3846', '234224', 340, 40, 'Fashion', NULL, NULL, 'Deleted', -1, 12, '4223', 0, 0, 0, 'packet', NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, 0, NULL, NULL, 0, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-07-11 06:28:53.711', '2026-07-17 05:59:14.456', '[]', '[]', '{}', '[]', '2026-07-17 05:59:14.428', NULL, 0),
(28, 'samosh', 'SKU-1783764786555-9695', '414949404', 230, 30, '', '', '', 'Deleted', 2, 5, '4223', 0, 0, 0, 'PKT', 'Pack', 'Pack', 0, 0, 0, 0, 0, 0, '[]', 0, '', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, '2026-07-11 10:06:26.805', '2026-07-17 05:59:14.456', '[]', '[]', '{}', '[]', '2026-07-17 05:59:14.428', NULL, 0),
(30, 'test', '3424', '588134044', 213, 32, 'Grocery', 'ASHIRVAD', '', 'Deleted', 0, 5, '345345', 23, 323, 2323, 'bottle ', 'PKT', 'PKT', 0, 0, 0, 0, 0, 0, '[]', 0, '', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, '2026-07-13 11:21:18.868', '2026-07-17 05:59:14.456', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(31, 'bed', 'MOB001', '607999686', 233, 35, 'Footwear', 'amazon', '', 'Deleted', -1, 2, '4546', 33, 47, 50, 'Pack', 'box', 'box', 0, 0, 0, 0, 0, 0, '[]', 0, '', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, 1, '2026-07-14 07:33:56.926', '2026-07-17 05:59:14.456', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', NULL, 0),
(35, 'samosh', 'mo1234', '106146374', 450, 340, '', '', '', 'Deleted', 0, 0, '', 340, 340, 340, 'Pack', 'PCS', 'PCS', 0, 0, 0, 0, 0, 0, '[]', 450, '', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, '', NULL, '', NULL, NULL, 1, '2026-07-16 11:07:45.742', '2026-07-17 05:59:14.456', NULL, NULL, NULL, NULL, '2026-07-17 05:59:14.428', '2026-07-16', 6),
(38, 'parleg', 'MOB001-1784615041338-1288', '602520450', 3434, 343, 'Food', 'parleg20', '', 'Active', 0, 23, '4535', 3434, 343, 10, 'PKT', 'box', 'box', 0, 0, 0, 0, 0, 0, '[]', 0, '', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, '', NULL, 'good', NULL, NULL, 1, '2026-07-21 06:24:01.345', '2026-07-21 06:24:01.345', NULL, NULL, NULL, NULL, NULL, '2026-07-21', 0),
(39, 'pizza', 'SKU-272', '377111966', 5435, 34, '', 'amazon', '', 'Active', 0, 34, '546', 435, 353, 10, 'box', 'PCS', 'PCS', 0, 0, 0, 0, 0, 0, '[]', 0, '', '', 0, '[]', 0, '', '', 0, '', NULL, NULL, NULL, NULL, NULL, '', NULL, 'frted', NULL, NULL, 1, '2026-07-21 07:35:42.066', '2026-07-21 07:35:42.066', NULL, NULL, NULL, NULL, NULL, '2026-07-21', 0);

-- --------------------------------------------------------

--
-- Table structure for table `productattributevalue`
--

CREATE TABLE `productattributevalue` (
  `id` int(11) NOT NULL,
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`value`)),
  `productId` int(11) NOT NULL,
  `attributeId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `productattributevalue`
--

INSERT INTO `productattributevalue` (`id`, `value`, `productId`, `attributeId`) VALUES
(5, '\"12GB\"', 15, 10),
(6, '\"512GB\"', 15, 11),
(7, '\"23423\"', 15, 13),
(19, '\"Gram\"', 30, 17),
(20, '\"545\"', 30, 18),
(21, '[\"6\"]', 31, 7),
(22, '[\"White\"]', 31, 8),
(23, '\"Canvas\"', 31, 9);

-- --------------------------------------------------------

--
-- Table structure for table `producttag`
--

CREATE TABLE `producttag` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `servicereminder`
--

CREATE TABLE `servicereminder` (
  `id` int(11) NOT NULL,
  `partyName` varchar(191) NOT NULL,
  `productName` varchar(191) DEFAULT NULL,
  `contactPerson` varchar(191) DEFAULT NULL,
  `mobileNo` varchar(191) DEFAULT NULL,
  `serviceDate` datetime(3) NOT NULL,
  `note` text DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'Pending',
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `deletedAt` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `servicereminder`
--

INSERT INTO `servicereminder` (`id`, `partyName`, `productName`, `contactPerson`, `mobileNo`, `serviceDate`, `note`, `status`, `companyId`, `createdAt`, `updatedAt`, `deletedAt`) VALUES
(1, 'Customer Name', 'Service Type', NULL, NULL, '2026-07-10 10:53:08.235', 'New reminder added', 'Pending', 1, '2026-07-10 10:53:08.286', '2026-07-10 11:02:38.484', '2026-07-10 11:02:38.482'),
(2, 'eqw3', '1q1', NULL, NULL, '2026-07-19 00:00:00.000', '12324', 'Pending', 1, '2026-07-10 11:07:58.069', '2026-07-10 11:07:58.069', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `stockadjustmentlog`
--

CREATE TABLE `stockadjustmentlog` (
  `id` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `oldStock` int(11) NOT NULL,
  `newStock` int(11) NOT NULL,
  `reason` text DEFAULT NULL,
  `date` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscriptionplan`
--

CREATE TABLE `subscriptionplan` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `price` double NOT NULL,
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`features`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscriptionplan`
--

INSERT INTO `subscriptionplan` (`id`, `name`, `price`, `features`) VALUES
(1, 'Basic', 499, '{\"invoices\":100,\"users\":2,\"storage\":\"1GB\",\"userLimit\":\"10\",\"storageCapacity\":\"5GB\",\"planType\":\"Monthly\"}'),
(2, 'Pro', 1499, '{\"invoices\":1000,\"users\":10,\"storage\":\"10GB\",\"userLimit\":\"20\",\"planType\":\"Yearly\"}'),
(3, 'Enterprise', 4999, '{\"invoices\":\"Unlimited\",\"users\":\"Unlimited\",\"storage\":\"100GB\",\"planType\":\"Lifetime\"}');

-- --------------------------------------------------------

--
-- Table structure for table `unit`
--

CREATE TABLE `unit` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `uqc` varchar(191) NOT NULL,
  `value` varchar(191) DEFAULT NULL,
  `compareTo` varchar(191) DEFAULT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `unit`
--

INSERT INTO `unit` (`id`, `name`, `uqc`, `value`, `compareTo`, `companyId`, `createdAt`, `updatedAt`) VALUES
(1, 'PCS', 'PCS-PIECES', '1', '—', 1, '2026-07-02 13:28:32.171', '2026-07-02 13:28:32.171'),
(2, 'box', 'KGS-KILOGRAMS', '5', '5', 1, '2026-07-02 13:29:43.234', '2026-07-02 13:29:43.234'),
(3, 'packet', 'PCS-PIECES', '1', '—', 1, '2026-07-07 09:04:31.064', '2026-07-07 09:04:31.064'),
(4, 'Pack', 'PCS-PIECES', '1', '—', 1, '2026-07-07 09:04:50.631', '2026-07-07 09:04:50.631'),
(5, 'box1', 'kg', '1', '—', 1, '2026-07-11 09:57:16.362', '2026-07-11 09:57:16.362'),
(6, 'bag ', 'ba', '1', '—', 1, '2026-07-11 10:04:14.996', '2026-07-11 10:04:14.996'),
(7, 'PKT', 'pk', '1', '—', 1, '2026-07-11 10:06:14.002', '2026-07-11 10:06:14.002'),
(8, 'bottle ', 'litre', '1', '—', 1, '2026-07-11 10:34:11.151', '2026-07-11 10:34:11.151'),
(9, 'Millilitre', 'mill', '1', '—', 1, '2026-07-11 11:12:37.624', '2026-07-11 11:12:37.624');

-- --------------------------------------------------------

--
-- Table structure for table `unitconversion`
--

CREATE TABLE `unitconversion` (
  `id` int(11) NOT NULL,
  `baseUnit` varchar(191) NOT NULL,
  `baseQty` double NOT NULL,
  `targetUnit` varchar(191) NOT NULL,
  `targetQty` double NOT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `unitconversion`
--

INSERT INTO `unitconversion` (`id`, `baseUnit`, `baseQty`, `targetUnit`, `targetQty`, `isActive`, `companyId`, `createdAt`, `updatedAt`) VALUES
(1, 'PCS', 1, 'PCS', 4, 1, 1, '2026-07-07 05:30:59.189', '2026-07-07 05:30:59.189'),
(2, 'bag ', 1, 'Pack', 20, 1, 1, '2026-07-11 10:04:39.437', '2026-07-11 10:04:39.437'),
(3, 'PKT', 1, 'Pack', 12, 1, 1, '2026-07-11 10:06:23.004', '2026-07-11 10:06:23.004'),
(4, 'PKT', 1, 'Pack', 12, 1, 1, '2026-07-11 10:13:00.571', '2026-07-11 10:13:00.571'),
(5, 'bottle ', 1, 'bottle ', 10, 1, 1, '2026-07-11 10:34:24.981', '2026-07-11 10:34:24.981'),
(6, 'Millilitre', 1, 'box', 14, 1, 1, '2026-07-11 11:13:00.298', '2026-07-11 11:13:00.298'),
(7, 'bottle ', 1, 'PKT', 12, 1, 1, '2026-07-13 11:21:08.596', '2026-07-13 11:21:08.596'),
(8, 'packet', 1, 'box', 12, 1, 1, '2026-07-14 07:29:44.732', '2026-07-14 07:29:44.732'),
(9, 'Pack', 1, 'box', 12, 1, 1, '2026-07-14 07:33:01.305', '2026-07-14 07:33:01.305'),
(10, 'Pack', 1, 'box1', 10, 1, 1, '2026-07-16 10:11:13.972', '2026-07-16 10:11:13.972'),
(11, 'Pack', 1, 'box1', 10, 1, 1, '2026-07-16 10:11:45.801', '2026-07-16 10:11:45.801'),
(12, 'bottle ', 1, 'Millilitre', 13, 1, 1, '2026-07-16 10:24:48.587', '2026-07-16 10:24:48.587'),
(13, 'bottle ', 1, 'Millilitre', 12, 1, 1, '2026-07-16 10:29:03.488', '2026-07-16 10:29:03.488'),
(14, 'packet', 1, 'box', 12, 1, 1, '2026-07-16 10:33:32.555', '2026-07-16 10:33:32.555'),
(15, 'box', 1, 'PCS', 10, 1, 1, '2026-07-16 10:52:26.662', '2026-07-16 10:52:26.662'),
(16, 'Pack', 1, 'PCS', 10, 1, 1, '2026-07-16 11:07:31.440', '2026-07-16 11:07:31.440'),
(17, 'Pack', 1, 'PCS', 10, 1, 1, '2026-07-16 11:09:48.244', '2026-07-16 11:09:48.244'),
(18, 'Pack', 1, 'PCS', 12, 1, 1, '2026-07-16 12:01:00.099', '2026-07-16 12:01:00.099'),
(19, 'Pack', 1, 'PCS', 10, 1, 1, '2026-07-16 12:05:25.270', '2026-07-16 12:05:25.270'),
(20, 'Pack', 1, 'PCS', 23, 1, 1, '2026-07-16 12:08:09.395', '2026-07-16 12:08:09.395'),
(21, 'Pack', 1, 'packet', 10, 1, 1, '2026-07-16 12:23:32.650', '2026-07-16 12:23:32.650'),
(22, 'box', 1, 'PCS', 10, 1, 1, '2026-07-16 13:02:49.946', '2026-07-16 13:02:49.946'),
(23, 'box', 1, 'box', 10, 1, 1, '2026-07-16 13:16:46.405', '2026-07-16 13:16:46.405'),
(24, 'PKT', 1, 'box', 10, 1, 1, '2026-07-21 06:23:45.562', '2026-07-21 06:23:45.562'),
(25, 'box', 1, 'PCS', 10, 1, 1, '2026-07-21 07:35:25.461', '2026-07-21 07:35:25.461');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(191) NOT NULL,
  `role` enum('SUPERADMIN','COMPANY_ADMIN','STAFF') NOT NULL DEFAULT 'STAFF',
  `companyId` int(11) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `notificationPermissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`notificationPermissions`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `name`, `email`, `password`, `role`, `companyId`, `createdAt`, `updatedAt`, `notificationPermissions`) VALUES
(1, 'Super Admin', 'admin@osbooks.com', '$2b$10$LE2z4zP4DimyExp06h0NQ.4a41kU6paeavQAKv46OwaWEIb/n5d.y', 'SUPERADMIN', NULL, '2026-07-02 11:07:52.212', '2026-07-02 11:07:52.212', NULL),
(2, 'Admin', 'admin@gmail.com', '$2b$10$1E9e5G4rfD/hM2uWRE7THuMXCpl.adlhSl3k/VgVQcPUAMj/s5Yq2', 'COMPANY_ADMIN', 1, '2026-07-02 11:12:05.958', '2026-07-02 11:12:05.958', NULL),
(4, 'Company Admin', 'companyadmin@osbooks.com', '$2b$10$bRcWIes1ayusSuJC7b6It.pHxQ/fx7x6cEsBVGfM5lj4dzs.a8HvK', 'COMPANY_ADMIN', 1, '2026-07-07 11:59:46.158', '2026-07-20 11:08:06.292', NULL),
(5, 'Demo', 'demo@gmail.com', '$2b$10$qGeWK94wwlMCqKEZx4iF8u1M1KEyLkculFmtOpcncBa12MQcFCSU2', 'COMPANY_ADMIN', 3, '2026-07-08 07:01:44.576', '2026-07-08 07:01:44.576', NULL),
(6, 'lalit', 'lalit@gmail.com', '$2b$10$f9QuDkTZWPbe7u6aoJZ00e8HdU/HUalmwJwW.omBKp4FrOF/pZU/W', 'COMPANY_ADMIN', 4, '2026-07-17 07:27:42.483', '2026-07-17 07:29:00.635', NULL),
(7, 'demo ', 'demo1@gmail.com', '$2b$10$.i1icXujksggnlHMiZgASe2yc67q6f8LvWxLyMmSXGVyVibZfk3n.', 'COMPANY_ADMIN', 5, '2026-07-17 07:41:21.091', '2026-07-17 11:54:45.148', NULL),
(8, 'DEMO ', 'user_1784364117169@1.local', '$2b$10$fw6leumY5i9eYmEUP4EHLenZ2VVCCnRUXz7P26dvpXXpbU0Lhd/9G', 'COMPANY_ADMIN', 1, '2026-07-18 08:41:57.340', '2026-07-18 08:41:57.340', '{\"allowFirms\":[\"swayam billing software\"],\"stores\":[\"Branch 1\"],\"books\":[\"Cash Book\"]}'),
(9, 'DEMO ', 'user_1784364119244@1.local', '$2b$10$A0BGb//.DAEoc.fswZhHZ.y7Mg.cnrr6rX6xi2Vx8ULU.Wlop.JcO', 'COMPANY_ADMIN', 1, '2026-07-18 08:41:59.414', '2026-07-18 08:41:59.414', '{\"allowFirms\":[\"swayam billing software\"],\"stores\":[\"Branch 1\"],\"books\":[\"Cash Book\"]}');

-- --------------------------------------------------------

--
-- Table structure for table `voucher`
--

CREATE TABLE `voucher` (
  `id` int(11) NOT NULL,
  `voucherId` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `head` varchar(191) NOT NULL,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `warehouse`
--

CREATE TABLE `warehouse` (
  `id` int(11) NOT NULL,
  `name` varchar(191) NOT NULL,
  `location` varchar(191) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT 1,
  `companyId` int(11) NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updatedAt` datetime(3) NOT NULL,
  `branchId` int(11) DEFAULT NULL,
  `locationId` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `warehouse`
--

INSERT INTO `warehouse` (`id`, `name`, `location`, `isActive`, `companyId`, `createdAt`, `updatedAt`, `branchId`, `locationId`) VALUES
(1, 'Main Godown', 'amit kumnar', 1, 1, '2026-07-03 05:33:49.280', '2026-07-07 11:11:27.395', 1, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Attendance_employeeId_date_key` (`employeeId`,`date`),
  ADD KEY `attendance_companyId_fkey` (`companyId`);

--
-- Indexes for table `auditlog`
--
ALTER TABLE `auditlog`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auditlog_companyId_fkey` (`companyId`);

--
-- Indexes for table `bank`
--
ALTER TABLE `bank`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bank_companyId_fkey` (`companyId`);

--
-- Indexes for table `bankstatement`
--
ALTER TABLE `bankstatement`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bankstatement_bankId_fkey` (`bankId`),
  ADD KEY `bankstatement_companyId_fkey` (`companyId`);

--
-- Indexes for table `bankstatementrecord`
--
ALTER TABLE `bankstatementrecord`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bankstatementrecord_statementId_fkey` (`statementId`),
  ADD KEY `bankstatementrecord_companyId_fkey` (`companyId`);

--
-- Indexes for table `banktransaction`
--
ALTER TABLE `banktransaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `banktransaction_fromBankId_fkey` (`fromBankId`),
  ADD KEY `banktransaction_toBankId_fkey` (`toBankId`),
  ADD KEY `banktransaction_companyId_fkey` (`companyId`);

--
-- Indexes for table `bom`
--
ALTER TABLE `bom`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bom_companyId_fkey` (`companyId`);

--
-- Indexes for table `bomitem`
--
ALTER TABLE `bomitem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bomitem_bomId_fkey` (`bomId`),
  ADD KEY `bomitem_productId_fkey` (`productId`);

--
-- Indexes for table `branch`
--
ALTER TABLE `branch`
  ADD PRIMARY KEY (`id`),
  ADD KEY `branch_companyId_fkey` (`companyId`);

--
-- Indexes for table `cashbook`
--
ALTER TABLE `cashbook`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cashbook_companyId_fkey` (`companyId`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_companyId_fkey` (`companyId`);

--
-- Indexes for table `categoryattribute`
--
ALTER TABLE `categoryattribute`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoryattribute_categoryId_fkey` (`categoryId`);

--
-- Indexes for table `categoryunit`
--
ALTER TABLE `categoryunit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `CategoryUnit_categoryId_unitId_key` (`categoryId`,`unitId`),
  ADD KEY `categoryunit_unitId_fkey` (`unitId`);

--
-- Indexes for table `commissiontype`
--
ALTER TABLE `commissiontype`
  ADD PRIMARY KEY (`id`),
  ADD KEY `commissiontype_companyId_fkey` (`companyId`);

--
-- Indexes for table `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Company_ownerEmail_key` (`ownerEmail`),
  ADD KEY `company_planId_fkey` (`planId`);

--
-- Indexes for table `companysetting`
--
ALTER TABLE `companysetting`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `CompanySetting_companyId_key` (`companyId`);

--
-- Indexes for table `complaint`
--
ALTER TABLE `complaint`
  ADD PRIMARY KEY (`id`),
  ADD KEY `complaint_companyId_fkey` (`companyId`);

--
-- Indexes for table `currency`
--
ALTER TABLE `currency`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Currency_code_key` (`code`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_companyId_fkey` (`companyId`);

--
-- Indexes for table `customerpayment`
--
ALTER TABLE `customerpayment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customerpayment_customerId_fkey` (`customerId`),
  ADD KEY `customerpayment_companyId_fkey` (`companyId`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_companyId_fkey` (`companyId`);

--
-- Indexes for table `employeetransaction`
--
ALTER TABLE `employeetransaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employeetransaction_employeeId_fkey` (`employeeId`),
  ADD KEY `employeetransaction_companyId_fkey` (`companyId`);

--
-- Indexes for table `expense`
--
ALTER TABLE `expense`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_companyId_fkey` (`companyId`);

--
-- Indexes for table `expensetransaction`
--
ALTER TABLE `expensetransaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expensetransaction_expenseId_fkey` (`expenseId`),
  ADD KEY `expensetransaction_companyId_fkey` (`companyId`);

--
-- Indexes for table `followup`
--
ALTER TABLE `followup`
  ADD PRIMARY KEY (`id`),
  ADD KEY `followup_customerId_fkey` (`customerId`);

--
-- Indexes for table `income`
--
ALTER TABLE `income`
  ADD PRIMARY KEY (`id`),
  ADD KEY `income_companyId_fkey` (`companyId`);

--
-- Indexes for table `incometransaction`
--
ALTER TABLE `incometransaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `incometransaction_incomeId_fkey` (`incomeId`),
  ADD KEY `incometransaction_companyId_fkey` (`companyId`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_customerId_fkey` (`customerId`),
  ADD KEY `invoice_companyId_fkey` (`companyId`);

--
-- Indexes for table `invoiceitem`
--
ALTER TABLE `invoiceitem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoiceitem_invoiceId_fkey` (`invoiceId`),
  ADD KEY `invoiceitem_productId_fkey` (`productId`);

--
-- Indexes for table `loadingsheet`
--
ALTER TABLE `loadingsheet`
  ADD PRIMARY KEY (`id`),
  ADD KEY `loadingsheet_companyId_fkey` (`companyId`);

--
-- Indexes for table `loadingsheetitem`
--
ALTER TABLE `loadingsheetitem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `loadingsheetitem_loadingSheetId_fkey` (`loadingSheetId`),
  ADD KEY `loadingsheetitem_invoiceId_fkey` (`invoiceId`);

--
-- Indexes for table `location`
--
ALTER TABLE `location`
  ADD PRIMARY KEY (`id`),
  ADD KEY `location_branchId_fkey` (`branchId`),
  ADD KEY `location_companyId_fkey` (`companyId`);

--
-- Indexes for table `messagetemplate`
--
ALTER TABLE `messagetemplate`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messagetemplate_companyId_fkey` (`companyId`);

--
-- Indexes for table `offer`
--
ALTER TABLE `offer`
  ADD PRIMARY KEY (`id`),
  ADD KEY `offer_companyId_fkey` (`companyId`);

--
-- Indexes for table `partysetting`
--
ALTER TABLE `partysetting`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `PartySetting_companyId_key` (`companyId`);

--
-- Indexes for table `partytag`
--
ALTER TABLE `partytag`
  ADD PRIMARY KEY (`id`),
  ADD KEY `partytag_companyId_fkey` (`companyId`);

--
-- Indexes for table `paymentbook`
--
ALTER TABLE `paymentbook`
  ADD PRIMARY KEY (`id`),
  ADD KEY `paymentbook_companyId_fkey` (`companyId`);

--
-- Indexes for table `paymentbooktransaction`
--
ALTER TABLE `paymentbooktransaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `paymentbooktransaction_paymentBookId_fkey` (`paymentBookId`),
  ADD KEY `paymentbooktransaction_companyId_fkey` (`companyId`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `Product_sku_companyId_key` (`sku`,`companyId`),
  ADD KEY `product_companyId_fkey` (`companyId`);

--
-- Indexes for table `productattributevalue`
--
ALTER TABLE `productattributevalue`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ProductAttributeValue_productId_attributeId_key` (`productId`,`attributeId`),
  ADD KEY `productattributevalue_attributeId_fkey` (`attributeId`);

--
-- Indexes for table `producttag`
--
ALTER TABLE `producttag`
  ADD PRIMARY KEY (`id`),
  ADD KEY `producttag_companyId_fkey` (`companyId`);

--
-- Indexes for table `servicereminder`
--
ALTER TABLE `servicereminder`
  ADD PRIMARY KEY (`id`),
  ADD KEY `servicereminder_companyId_fkey` (`companyId`);

--
-- Indexes for table `stockadjustmentlog`
--
ALTER TABLE `stockadjustmentlog`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stockadjustmentlog_productId_fkey` (`productId`),
  ADD KEY `stockadjustmentlog_companyId_fkey` (`companyId`);

--
-- Indexes for table `subscriptionplan`
--
ALTER TABLE `subscriptionplan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unit`
--
ALTER TABLE `unit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `unit_companyId_fkey` (`companyId`);

--
-- Indexes for table `unitconversion`
--
ALTER TABLE `unitconversion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `unitconversion_companyId_fkey` (`companyId`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `User_email_key` (`email`),
  ADD KEY `user_companyId_fkey` (`companyId`);

--
-- Indexes for table `voucher`
--
ALTER TABLE `voucher`
  ADD PRIMARY KEY (`id`),
  ADD KEY `voucher_companyId_fkey` (`companyId`);

--
-- Indexes for table `warehouse`
--
ALTER TABLE `warehouse`
  ADD PRIMARY KEY (`id`),
  ADD KEY `warehouse_branchId_fkey` (`branchId`),
  ADD KEY `warehouse_locationId_fkey` (`locationId`),
  ADD KEY `warehouse_companyId_fkey` (`companyId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `auditlog`
--
ALTER TABLE `auditlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `bank`
--
ALTER TABLE `bank`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `bankstatement`
--
ALTER TABLE `bankstatement`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bankstatementrecord`
--
ALTER TABLE `bankstatementrecord`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `banktransaction`
--
ALTER TABLE `banktransaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bom`
--
ALTER TABLE `bom`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bomitem`
--
ALTER TABLE `bomitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `branch`
--
ALTER TABLE `branch`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `cashbook`
--
ALTER TABLE `cashbook`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `categoryattribute`
--
ALTER TABLE `categoryattribute`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT for table `categoryunit`
--
ALTER TABLE `categoryunit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `commissiontype`
--
ALTER TABLE `commissiontype`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `company`
--
ALTER TABLE `company`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `companysetting`
--
ALTER TABLE `companysetting`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `complaint`
--
ALTER TABLE `complaint`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `currency`
--
ALTER TABLE `currency`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `customerpayment`
--
ALTER TABLE `customerpayment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `employee`
--
ALTER TABLE `employee`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `employeetransaction`
--
ALTER TABLE `employeetransaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `expense`
--
ALTER TABLE `expense`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `expensetransaction`
--
ALTER TABLE `expensetransaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `followup`
--
ALTER TABLE `followup`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `income`
--
ALTER TABLE `income`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `incometransaction`
--
ALTER TABLE `incometransaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice`
--
ALTER TABLE `invoice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `invoiceitem`
--
ALTER TABLE `invoiceitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=209;

--
-- AUTO_INCREMENT for table `loadingsheet`
--
ALTER TABLE `loadingsheet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loadingsheetitem`
--
ALTER TABLE `loadingsheetitem`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `location`
--
ALTER TABLE `location`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `messagetemplate`
--
ALTER TABLE `messagetemplate`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `offer`
--
ALTER TABLE `offer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `partysetting`
--
ALTER TABLE `partysetting`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `partytag`
--
ALTER TABLE `partytag`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `paymentbook`
--
ALTER TABLE `paymentbook`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `paymentbooktransaction`
--
ALTER TABLE `paymentbooktransaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `productattributevalue`
--
ALTER TABLE `productattributevalue`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `producttag`
--
ALTER TABLE `producttag`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `servicereminder`
--
ALTER TABLE `servicereminder`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `stockadjustmentlog`
--
ALTER TABLE `stockadjustmentlog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscriptionplan`
--
ALTER TABLE `subscriptionplan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `unit`
--
ALTER TABLE `unit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `unitconversion`
--
ALTER TABLE `unitconversion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `voucher`
--
ALTER TABLE `voucher`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `warehouse`
--
ALTER TABLE `warehouse`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `attendance_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employee` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `auditlog`
--
ALTER TABLE `auditlog`
  ADD CONSTRAINT `auditlog_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bank`
--
ALTER TABLE `bank`
  ADD CONSTRAINT `bank_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bankstatement`
--
ALTER TABLE `bankstatement`
  ADD CONSTRAINT `bankstatement_bankId_fkey` FOREIGN KEY (`bankId`) REFERENCES `bank` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bankstatement_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bankstatementrecord`
--
ALTER TABLE `bankstatementrecord`
  ADD CONSTRAINT `bankstatementrecord_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bankstatementrecord_statementId_fkey` FOREIGN KEY (`statementId`) REFERENCES `bankstatement` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `banktransaction`
--
ALTER TABLE `banktransaction`
  ADD CONSTRAINT `banktransaction_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `banktransaction_fromBankId_fkey` FOREIGN KEY (`fromBankId`) REFERENCES `bank` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `banktransaction_toBankId_fkey` FOREIGN KEY (`toBankId`) REFERENCES `bank` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bom`
--
ALTER TABLE `bom`
  ADD CONSTRAINT `bom_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bomitem`
--
ALTER TABLE `bomitem`
  ADD CONSTRAINT `bomitem_bomId_fkey` FOREIGN KEY (`bomId`) REFERENCES `bom` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bomitem_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `branch`
--
ALTER TABLE `branch`
  ADD CONSTRAINT `branch_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `cashbook`
--
ALTER TABLE `cashbook`
  ADD CONSTRAINT `cashbook_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `category`
--
ALTER TABLE `category`
  ADD CONSTRAINT `category_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `categoryattribute`
--
ALTER TABLE `categoryattribute`
  ADD CONSTRAINT `categoryattribute_categoryId_fkey` FOREIGN KEY (`categoryId`) REFERENCES `category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `categoryunit`
--
ALTER TABLE `categoryunit`
  ADD CONSTRAINT `categoryunit_categoryId_fkey` FOREIGN KEY (`categoryId`) REFERENCES `category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `categoryunit_unitId_fkey` FOREIGN KEY (`unitId`) REFERENCES `unit` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `commissiontype`
--
ALTER TABLE `commissiontype`
  ADD CONSTRAINT `commissiontype_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `company`
--
ALTER TABLE `company`
  ADD CONSTRAINT `company_planId_fkey` FOREIGN KEY (`planId`) REFERENCES `subscriptionplan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `companysetting`
--
ALTER TABLE `companysetting`
  ADD CONSTRAINT `companysetting_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `complaint`
--
ALTER TABLE `complaint`
  ADD CONSTRAINT `complaint_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `customer`
--
ALTER TABLE `customer`
  ADD CONSTRAINT `customer_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `customerpayment`
--
ALTER TABLE `customerpayment`
  ADD CONSTRAINT `customerpayment_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `customerpayment_customerId_fkey` FOREIGN KEY (`customerId`) REFERENCES `customer` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `employee_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employeetransaction`
--
ALTER TABLE `employeetransaction`
  ADD CONSTRAINT `employeetransaction_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employeetransaction_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employee` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `expense`
--
ALTER TABLE `expense`
  ADD CONSTRAINT `expense_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `expensetransaction`
--
ALTER TABLE `expensetransaction`
  ADD CONSTRAINT `expensetransaction_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expensetransaction_expenseId_fkey` FOREIGN KEY (`expenseId`) REFERENCES `expense` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `followup`
--
ALTER TABLE `followup`
  ADD CONSTRAINT `followup_customerId_fkey` FOREIGN KEY (`customerId`) REFERENCES `customer` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `income`
--
ALTER TABLE `income`
  ADD CONSTRAINT `income_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `incometransaction`
--
ALTER TABLE `incometransaction`
  ADD CONSTRAINT `incometransaction_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `incometransaction_incomeId_fkey` FOREIGN KEY (`incomeId`) REFERENCES `income` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `invoice_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_customerId_fkey` FOREIGN KEY (`customerId`) REFERENCES `customer` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `invoiceitem`
--
ALTER TABLE `invoiceitem`
  ADD CONSTRAINT `invoiceitem_invoiceId_fkey` FOREIGN KEY (`invoiceId`) REFERENCES `invoice` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoiceitem_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `loadingsheet`
--
ALTER TABLE `loadingsheet`
  ADD CONSTRAINT `loadingsheet_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `loadingsheetitem`
--
ALTER TABLE `loadingsheetitem`
  ADD CONSTRAINT `loadingsheetitem_invoiceId_fkey` FOREIGN KEY (`invoiceId`) REFERENCES `invoice` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `loadingsheetitem_loadingSheetId_fkey` FOREIGN KEY (`loadingSheetId`) REFERENCES `loadingsheet` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `location`
--
ALTER TABLE `location`
  ADD CONSTRAINT `location_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `location_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `messagetemplate`
--
ALTER TABLE `messagetemplate`
  ADD CONSTRAINT `messagetemplate_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `offer`
--
ALTER TABLE `offer`
  ADD CONSTRAINT `offer_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `partysetting`
--
ALTER TABLE `partysetting`
  ADD CONSTRAINT `partysetting_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `partytag`
--
ALTER TABLE `partytag`
  ADD CONSTRAINT `partytag_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `paymentbook`
--
ALTER TABLE `paymentbook`
  ADD CONSTRAINT `paymentbook_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `paymentbooktransaction`
--
ALTER TABLE `paymentbooktransaction`
  ADD CONSTRAINT `paymentbooktransaction_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `paymentbooktransaction_paymentBookId_fkey` FOREIGN KEY (`paymentBookId`) REFERENCES `paymentbook` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `productattributevalue`
--
ALTER TABLE `productattributevalue`
  ADD CONSTRAINT `productattributevalue_attributeId_fkey` FOREIGN KEY (`attributeId`) REFERENCES `categoryattribute` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `productattributevalue_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `producttag`
--
ALTER TABLE `producttag`
  ADD CONSTRAINT `producttag_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `servicereminder`
--
ALTER TABLE `servicereminder`
  ADD CONSTRAINT `servicereminder_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `stockadjustmentlog`
--
ALTER TABLE `stockadjustmentlog`
  ADD CONSTRAINT `stockadjustmentlog_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `stockadjustmentlog_productId_fkey` FOREIGN KEY (`productId`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `unit`
--
ALTER TABLE `unit`
  ADD CONSTRAINT `unit_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `unitconversion`
--
ALTER TABLE `unitconversion`
  ADD CONSTRAINT `unitconversion_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `user_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `voucher`
--
ALTER TABLE `voucher`
  ADD CONSTRAINT `voucher_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `warehouse`
--
ALTER TABLE `warehouse`
  ADD CONSTRAINT `warehouse_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `branch` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `warehouse_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `company` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `warehouse_locationId_fkey` FOREIGN KEY (`locationId`) REFERENCES `location` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
