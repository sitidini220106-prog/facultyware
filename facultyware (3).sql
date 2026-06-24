-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 24, 2026 at 01:03 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `facultyware`
--

-- --------------------------------------------------------

--
-- Table structure for table `asset_grants`
--

CREATE TABLE `asset_grants` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `grant_date` date NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `community_services`
--

CREATE TABLE `community_services` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `funding_source` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('proposed','ongoing','completed') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` bigint UNSIGNED NOT NULL,
  `employee_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `national_id_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_id_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `birth_place` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('male','female') COLLATE utf8mb4_unicode_ci NOT NULL,
  `religion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `marital_status` enum('single','married','divorced') COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL,
  `hire_date` date NOT NULL,
  `employment_status_id` bigint UNSIGNED NOT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `employee_number`, `national_id_number`, `tax_id_number`, `name`, `birth_place`, `birth_date`, `gender`, `religion`, `marital_status`, `address`, `phone_number`, `organization_unit_id`, `hire_date`, `employment_status_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'EMP-ADMIN-001', NULL, NULL, 'Admin Facultyware', 'Padang', '2000-01-01', 'male', 'Islam', 'single', 'Universitas Andalas', '081234567890', 1, '2026-01-01', 1, 'active', '2026-06-04 13:07:52', '2026-06-07 00:28:26');

-- --------------------------------------------------------

--
-- Table structure for table `employee_grades`
--

CREATE TABLE `employee_grades` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employment_statuses`
--

CREATE TABLE `employment_statuses` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employment_statuses`
--

INSERT INTO `employment_statuses` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Active Staff', 'Default employment status', '2026-06-04 13:07:52', '2026-06-04 13:07:52');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `objectives` text COLLATE utf8mb4_unicode_ci,
  `event_type` enum('seminar','workshop','training','conference','webinar','other') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'seminar',
  `delivery_mode` enum('offline','online','hybrid') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'offline',
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `venue` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `online_platform` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `online_link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quota` int DEFAULT NULL,
  `registration_deadline` datetime DEFAULT NULL,
  `cover_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `banner_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('draft','published','closed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published',
  `created_by` bigint UNSIGNED NOT NULL,
  `published_by` bigint UNSIGNED DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `published_by_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `slug`, `description`, `objectives`, `event_type`, `delivery_mode`, `start_date`, `end_date`, `start_time`, `end_time`, `venue`, `online_platform`, `online_link`, `quota`, `registration_deadline`, `cover_image`, `banner_image`, `status`, `created_by`, `published_by`, `published_at`, `created_by_id`, `published_by_id`, `created_at`, `updated_at`) VALUES
(1, 'Seminar Teknologi Informasi Demo', 'seminar-teknologi-informasi-demo', 'Event demo untuk pengujian modul Akram.', 'Menguji reminder, check-in, dan attendance.', 'seminar', 'offline', '2026-06-15', '2026-06-15', '09:00:00', '12:00:00', 'Aula FTI Universitas Andalas', NULL, NULL, 100, '2026-06-14 23:59:00', NULL, NULL, 'published', 1, 1, '2026-06-04 13:07:52', 1, 1, '2026-06-04 13:07:52', '2026-06-07 00:28:26'),
(4, 'Campur', '', NULL, NULL, 'seminar', 'offline', '0000-00-00', '0000-00-00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'cancelled', 1, NULL, NULL, NULL, NULL, NULL, '2026-06-23 11:57:55'),
(6, 'Bomberman', 'bomberman-1782213440526', NULL, NULL, 'seminar', 'offline', '0000-00-00', '0000-00-00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'cancelled', 1, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'Tes', 'tes-1782213458691', NULL, NULL, 'seminar', 'offline', '0000-00-00', '0000-00-00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'cancelled', 1, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'FTI', 'fti-1782223476516-4313', '', NULL, 'seminar', 'offline', '2026-06-23', '2026-06-23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'cancelled', 1, NULL, NULL, 1, 1, '2026-06-23 14:04:36', '2026-06-23 14:04:39'),
(9, 'Bomb', 'bomb-1782223523606-9331', '', NULL, 'seminar', 'offline', '2026-06-23', '2026-06-23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'cancelled', 1, NULL, NULL, 1, 1, '2026-06-23 14:05:23', '2026-06-23 14:05:41'),
(10, 'FTI Smart Technology', 'fti-smart-technology-1782223578474-5093', '', NULL, 'seminar', 'offline', '2026-06-23', '2026-06-23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'cancelled', 1, 1, '2026-06-23 14:06:23', 1, 1, '2026-06-23 14:06:18', '2026-06-23 14:35:30'),
(11, 'TESTING', 'testing-1782225420450-2244', '', NULL, 'seminar', 'offline', '2026-06-23', '2026-06-23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'published', 1, 1, '2026-06-23 15:59:42', 1, 1, '2026-06-23 14:37:00', '2026-06-23 15:59:42'),
(12, 'FTI festval', 'fti-festval-1782230604034-4064', '', NULL, 'seminar', 'offline', '2026-06-23', '2026-06-23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'published', 1, 1, '2026-06-23 16:04:16', 1, 1, '2026-06-23 16:03:24', '2026-06-23 16:04:16');

-- --------------------------------------------------------

--
-- Table structure for table `event_attendances`
--

CREATE TABLE `event_attendances` (
  `id` bigint UNSIGNED NOT NULL,
  `event_registration_id` bigint UNSIGNED NOT NULL,
  `checked_in_at` timestamp NULL DEFAULT NULL,
  `checked_out_at` timestamp NULL DEFAULT NULL,
  `checked_by` bigint UNSIGNED DEFAULT NULL,
  `attendance_method` enum('manual','qr_scan','system') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'manual',
  `status` enum('present','absent','partial') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'present',
  `checked_by_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_attendances`
--

INSERT INTO `event_attendances` (`id`, `event_registration_id`, `checked_in_at`, `checked_out_at`, `checked_by`, `attendance_method`, `status`, `checked_by_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-06-04 13:24:29', NULL, 1, 'manual', 'present', 1, '2026-06-04 13:24:29', '2026-06-04 13:24:29'),
(2, 7, '2026-06-23 14:42:21', NULL, 1, 'manual', 'present', 1, '2026-06-23 14:42:21', '2026-06-23 14:42:21');

-- --------------------------------------------------------

--
-- Table structure for table `event_committee_members`
--

CREATE TABLE `event_committee_members` (
  `id` bigint UNSIGNED NOT NULL,
  `event_id` bigint UNSIGNED NOT NULL,
  `employee_id` bigint UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL,
  `is_leader` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `event_committee_members`
--

INSERT INTO `event_committee_members` (`id`, `event_id`, `employee_id`, `role`, `is_leader`, `created_at`, `updated_at`) VALUES
(1, 12, 1, 'panitia media dan informasi', 0, '2026-06-24 00:12:49', '2026-06-24 00:12:49'),
(2, 11, 1, 'panitia media dan informasi', 0, '2026-06-24 00:37:18', '2026-06-24 00:37:18');

-- --------------------------------------------------------

--
-- Table structure for table `event_documents`
--

CREATE TABLE `event_documents` (
  `id` int NOT NULL,
  `event_id` int DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `document_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `document_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `document_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT 'report',
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_path` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mime_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_size` int DEFAULT NULL,
  `uploaded_by` int DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_documents`
--

INSERT INTO `event_documents` (`id`, `event_id`, `title`, `document_title`, `document_name`, `description`, `document_type`, `file_name`, `original_name`, `file_path`, `mime_type`, `file_size`, `uploaded_by`, `uploaded_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'Laporan Kegiatan Seminar', NULL, NULL, 'Ini contoh saja', 'report', NULL, NULL, '/uploads/reports/1782225234735-Ticket-TIX-52DE5BBD.pdf', NULL, NULL, 1, '2026-06-23 14:33:54', '2026-06-23 14:33:54', '2026-06-23 14:33:54');

-- --------------------------------------------------------

--
-- Table structure for table `event_registrations`
--

CREATE TABLE `event_registrations` (
  `id` bigint UNSIGNED NOT NULL,
  `event_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `registration_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `registered_at` timestamp NULL DEFAULT NULL,
  `attendance_status` enum('registered','attended','no_show','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'registered',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `ticket_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qr_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `issued_at` timestamp NULL DEFAULT NULL,
  `certificate_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `generated_by` bigint UNSIGNED DEFAULT NULL,
  `generated_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_registrations`
--

INSERT INTO `event_registrations` (`id`, `event_id`, `user_id`, `registration_number`, `registered_at`, `attendance_status`, `notes`, `ticket_number`, `qr_code`, `issued_at`, `certificate_number`, `file_path`, `generated_by`, `generated_at`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'REG-AKRAM-001', '2026-06-04 13:07:52', 'attended', NULL, 'TICKET-AKRAM-001', 'QR-TICKET-AKRAM-001', '2026-06-04 13:07:52', 'CERT-AKRAM-001', NULL, NULL, NULL, '2026-06-04 13:07:52', '2026-06-23 14:25:53'),
(2, 10, 1, 'REG-1782223918659-1-10', '2026-06-23 14:11:58', 'registered', '', 'TIX-52DE5BBD', NULL, '2026-06-23 14:11:58', '', NULL, NULL, NULL, NULL, NULL),
(7, 11, 1, 'REG-1782225682309-1-11', '2026-06-23 14:41:22', 'attended', '', 'TIX-A3C5A3C4', NULL, '2026-06-23 14:41:22', NULL, NULL, NULL, NULL, NULL, '2026-06-23 14:42:21');

-- --------------------------------------------------------

--
-- Table structure for table `event_reminders`
--

CREATE TABLE `event_reminders` (
  `id` bigint UNSIGNED NOT NULL,
  `event_id` bigint UNSIGNED NOT NULL,
  `sent_by` bigint UNSIGNED NOT NULL,
  `channel` enum('email','whatsapp','sms','system') COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `sent_by_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_reminders`
--

INSERT INTO `event_reminders` (`id`, `event_id`, `sent_by`, `channel`, `message`, `sent_at`, `sent_by_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'email', 'assalamualaikum, jangan lupa hadir di event seru ini ya', '2026-06-04 13:18:43', 1, '2026-06-04 13:18:43', '2026-06-04 13:18:43'),
(2, 1, 1, 'email', 'Haaiii, jangan upa hadir ya', '2026-06-23 14:17:36', 1, '2026-06-23 14:17:36', '2026-06-23 14:17:36'),
(3, 10, 1, 'whatsapp', 'Kami mau ngingatin nih. Jangan sampai kamu lupa event kita yang seru banget', '2026-06-23 14:18:08', 1, '2026-06-23 14:18:08', '2026-06-23 14:18:08'),
(4, 10, 1, 'email', 'halo', '2026-06-23 14:18:24', 1, '2026-06-23 14:18:24', '2026-06-23 14:18:24');

-- --------------------------------------------------------

--
-- Table structure for table `lecturers`
--

CREATE TABLE `lecturers` (
  `id` bigint UNSIGNED NOT NULL,
  `academic_rank` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `functional_position` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expertise` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organization_units`
--

CREATE TABLE `organization_units` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `type` enum('university','faculty','department','lab','unit') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'faculty',
  `description` text COLLATE utf8mb4_unicode_ci,
  `organization_unit_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organization_units`
--

INSERT INTO `organization_units` (`id`, `name`, `code`, `parent_id`, `type`, `description`, `organization_unit_id`, `created_at`, `updated_at`) VALUES
(1, 'Fakultas Teknologi Informasi', 'FTI', NULL, 'faculty', 'Default faculty', 1, '2026-06-04 13:07:52', '2026-06-04 13:07:52');

-- --------------------------------------------------------

--
-- Table structure for table `research`
--

CREATE TABLE `research` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `funding_source` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `budget` decimal(12,2) DEFAULT NULL,
  `status` enum('proposed','ongoing','completed') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `session_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `expires` int UNSIGNED NOT NULL,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`session_id`, `expires`, `data`) VALUES
('8cUXQPmNUha7PtGS8PZnxOpyA_p6YAYV', 1782312148, '{\"cookie\":{\"originalMaxAge\":86400000,\"expires\":\"2026-06-24T14:00:18.169Z\",\"httpOnly\":true,\"path\":\"/\"},\"userId\":1,\"user_id\":1,\"username\":\"Admin Facultyware\",\"name\":\"Admin Facultyware\",\"email\":\"admin@facultyware.test\",\"employeeId\":1,\"employee_id\":1,\"user\":{\"id\":1,\"userId\":1,\"user_id\":1,\"name\":\"Admin Facultyware\",\"username\":\"Admin Facultyware\",\"email\":\"admin@facultyware.test\",\"employeeId\":1,\"employee_id\":1,\"role\":\"admin\",\"permissions\":[\"manage_events\",\"manage_users\",\"manage_committee\",\"manage_certificates\",\"manage_reports\",\"manage_attendance\"]}}'),
('mQdzr7CXetEQ2L4FOo3E-rm4G9CWfPhS', 1782348774, '{\"cookie\":{\"originalMaxAge\":86400000,\"expires\":\"2026-06-24T15:58:47.947Z\",\"httpOnly\":true,\"path\":\"/\"},\"userId\":1,\"user_id\":1,\"username\":\"Admin Facultyware\",\"name\":\"Admin Facultyware\",\"email\":\"admin@facultyware.test\",\"employeeId\":1,\"employee_id\":1,\"user\":{\"id\":1,\"userId\":1,\"user_id\":1,\"name\":\"Admin Facultyware\",\"username\":\"Admin Facultyware\",\"email\":\"admin@facultyware.test\",\"employeeId\":1,\"employee_id\":1,\"role\":\"admin\",\"permissions\":[\"manage_events\",\"manage_users\",\"manage_committee\",\"manage_certificates\",\"manage_reports\",\"manage_attendance\"]}}');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `name`, `email`, `password`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Admin Facultyware', 'admin@facultyware.test', '$2b$10$k2Urd9na0ogplhOy6Nn4Y.vEE1arEbuuBNdGJ9y8Oe6EIRgIHyaEm', '2026-06-04 13:07:52', '2026-06-23 02:32:33'),
(2, 'peserta', 'Peserta Demo', 'peserta@facultyware.test', '$2b$10$QWayutc45ztWgyE.9dAu.esIMRMWOa2Xy6iJaOcshn//pNrKQtZFi', '2026-06-04 13:07:52', '2026-06-07 00:28:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `asset_grants`
--
ALTER TABLE `asset_grants`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `community_services`
--
ALTER TABLE `community_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employees_employee_number_unique` (`employee_number`),
  ADD KEY `employees_organization_unit_id_foreign` (`organization_unit_id`),
  ADD KEY `employees_employment_status_id_foreign` (`employment_status_id`);

--
-- Indexes for table `employee_grades`
--
ALTER TABLE `employee_grades`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employment_statuses`
--
ALTER TABLE `employment_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `events_slug_unique` (`slug`),
  ADD KEY `events_created_by_foreign` (`created_by`);

--
-- Indexes for table `event_attendances`
--
ALTER TABLE `event_attendances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_attendances_event_registration_id_foreign` (`event_registration_id`),
  ADD KEY `event_attendances_checked_by_foreign` (`checked_by`);

--
-- Indexes for table `event_committee_members`
--
ALTER TABLE `event_committee_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `event_documents`
--
ALTER TABLE `event_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_event_documents_event_id` (`event_id`),
  ADD KEY `idx_event_documents_uploaded_by` (`uploaded_by`);

--
-- Indexes for table `event_registrations`
--
ALTER TABLE `event_registrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `event_registrations_registration_number_unique` (`registration_number`),
  ADD UNIQUE KEY `event_registrations_ticket_number_unique` (`ticket_number`),
  ADD UNIQUE KEY `event_registrations_certificate_number_unique` (`certificate_number`),
  ADD KEY `event_registrations_event_id_foreign` (`event_id`),
  ADD KEY `event_registrations_user_id_foreign` (`user_id`),
  ADD KEY `event_registrations_generated_by_foreign` (`generated_by`);

--
-- Indexes for table `event_reminders`
--
ALTER TABLE `event_reminders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_reminders_event_id_foreign` (`event_id`),
  ADD KEY `event_reminders_sent_by_foreign` (`sent_by`);

--
-- Indexes for table `lecturers`
--
ALTER TABLE `lecturers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organization_units`
--
ALTER TABLE `organization_units`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `research`
--
ALTER TABLE `research`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`session_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `asset_grants`
--
ALTER TABLE `asset_grants`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `community_services`
--
ALTER TABLE `community_services`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_grades`
--
ALTER TABLE `employee_grades`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employment_statuses`
--
ALTER TABLE `employment_statuses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `event_attendances`
--
ALTER TABLE `event_attendances`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `event_committee_members`
--
ALTER TABLE `event_committee_members`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `event_documents`
--
ALTER TABLE `event_documents`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `event_registrations`
--
ALTER TABLE `event_registrations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `event_reminders`
--
ALTER TABLE `event_reminders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `lecturers`
--
ALTER TABLE `lecturers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `organization_units`
--
ALTER TABLE `organization_units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `research`
--
ALTER TABLE `research`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_employment_status_id_foreign` FOREIGN KEY (`employment_status_id`) REFERENCES `employment_statuses` (`id`),
  ADD CONSTRAINT `employees_organization_unit_id_foreign` FOREIGN KEY (`organization_unit_id`) REFERENCES `organization_units` (`id`),
  ADD CONSTRAINT `employees_user_id_foreign` FOREIGN KEY (`id`) REFERENCES `users` (`id`);

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `employees` (`id`);

--
-- Constraints for table `event_attendances`
--
ALTER TABLE `event_attendances`
  ADD CONSTRAINT `event_attendances_checked_by_foreign` FOREIGN KEY (`checked_by`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `event_attendances_event_registration_id_foreign` FOREIGN KEY (`event_registration_id`) REFERENCES `event_registrations` (`id`);

--
-- Constraints for table `event_committee_members`
--
ALTER TABLE `event_committee_members`
  ADD CONSTRAINT `event_committee_members_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `event_committee_members_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`);

--
-- Constraints for table `event_registrations`
--
ALTER TABLE `event_registrations`
  ADD CONSTRAINT `event_registrations_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`),
  ADD CONSTRAINT `event_registrations_generated_by_foreign` FOREIGN KEY (`generated_by`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `event_registrations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `event_reminders`
--
ALTER TABLE `event_reminders`
  ADD CONSTRAINT `event_reminders_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`),
  ADD CONSTRAINT `event_reminders_sent_by_foreign` FOREIGN KEY (`sent_by`) REFERENCES `employees` (`id`);

--
-- Constraints for table `lecturers`
--
ALTER TABLE `lecturers`
  ADD CONSTRAINT `lecturers_employee_id_foreign` FOREIGN KEY (`id`) REFERENCES `employees` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
