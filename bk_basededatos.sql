-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         8.4.3 - MySQL Community Server - GPL
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para tvp_estetica_spa
CREATE DATABASE IF NOT EXISTS `tvp_estetica_spa` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `tvp_estetica_spa`;

-- Volcando estructura para tabla tvp_estetica_spa.bonos
CREATE TABLE IF NOT EXISTS `bonos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `codigo` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cliente_id` bigint unsigned NOT NULL,
  `plantilla_id` bigint unsigned DEFAULT NULL,
  `nombre` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sesiones_total` int NOT NULL,
  `sesiones_usadas` int NOT NULL DEFAULT '0',
  `fecha_compra` date NOT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `precio_pagado` decimal(10,2) NOT NULL,
  `estado` enum('activo','agotado','vencido','cancelado') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  `notas` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `bonos_codigo_unique` (`codigo`),
  KEY `bonos_cliente_id_foreign` (`cliente_id`),
  KEY `bonos_plantilla_id_foreign` (`plantilla_id`),
  CONSTRAINT `bonos_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bonos_plantilla_id_foreign` FOREIGN KEY (`plantilla_id`) REFERENCES `bonos_plantillas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.bonos: ~10 rows (aproximadamente)
DELETE FROM `bonos`;
INSERT INTO `bonos` (`id`, `codigo`, `cliente_id`, `plantilla_id`, `nombre`, `sesiones_total`, `sesiones_usadas`, `fecha_compra`, `fecha_vencimiento`, `precio_pagado`, `estado`, `notas`, `created_at`, `updated_at`) VALUES
	(1, 'BNO-YPHPEE', 7, 8, 'Pack Pestañas 3 sesiones', 3, 0, '2026-03-22', '2026-07-20', 900.00, 'activo', NULL, '2026-03-22 05:00:00', '2026-03-22 05:00:00'),
	(2, 'BNO-PUSN1D', 3, 2, 'Pack Antiedad 3 sesiones', 3, 1, '2026-04-14', '2026-08-12', 1800.00, 'activo', NULL, '2026-04-14 05:00:00', '2026-04-14 05:00:00'),
	(3, 'BNO-DL87Q1', 3, 6, 'Pack Pedicura 5 sesiones', 5, 1, '2026-03-22', '2026-09-18', 1300.00, 'activo', NULL, '2026-03-22 05:00:00', '2026-03-22 05:00:00'),
	(4, 'BNO-8URLLK', 5, 6, 'Pack Pedicura 5 sesiones', 5, 0, '2026-05-01', '2026-10-28', 1300.00, 'activo', NULL, '2026-05-01 05:00:00', '2026-05-01 05:00:00'),
	(5, 'BNO-YWAWGO', 6, 3, 'Pack Masajes 10 sesiones', 10, 3, '2026-04-27', '2027-04-27', 3500.00, 'activo', NULL, '2026-04-27 05:00:00', '2026-04-27 05:00:00'),
	(6, 'BNO-6T09VX', 5, 9, 'Pack VIP completo (10 servicios)', 10, 2, '2026-04-16', '2027-04-16', 8800.00, 'activo', NULL, '2026-04-16 05:00:00', '2026-04-16 05:00:00'),
	(7, 'BNO-U0UOGS', 8, 1, 'Pack Facial 5 sesiones', 5, 1, '2026-03-29', '2026-09-25', 1500.00, 'activo', NULL, '2026-03-29 05:00:00', '2026-03-29 05:00:00'),
	(8, 'BNO-9SHF3V', 10, 1, 'Pack Facial 5 sesiones', 5, 0, '2026-04-16', '2026-10-13', 1500.00, 'activo', NULL, '2026-04-16 05:00:00', '2026-04-16 05:00:00'),
	(9, 'BNO-UUQ9SG', 6, 10, 'Pack Corporales 6 sesiones', 6, 3, '2026-04-08', '2026-12-04', 3000.00, 'activo', NULL, '2026-04-08 05:00:00', '2026-04-08 05:00:00'),
	(10, 'BNO-KSBDSA', 6, 6, 'Pack Pedicura 5 sesiones', 5, 1, '2026-04-16', '2026-10-13', 1300.00, 'activo', NULL, '2026-04-16 05:00:00', '2026-04-16 05:00:00');

-- Volcando estructura para tabla tvp_estetica_spa.bonos_plantillas
CREATE TABLE IF NOT EXISTS `bonos_plantillas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `precio` decimal(10,2) NOT NULL DEFAULT '0.00',
  `sesiones_total` int NOT NULL DEFAULT '1',
  `validez_dias` int NOT NULL DEFAULT '180',
  `tratamiento_id` bigint unsigned DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bonos_plantillas_tratamiento_id_foreign` (`tratamiento_id`),
  CONSTRAINT `bonos_plantillas_tratamiento_id_foreign` FOREIGN KEY (`tratamiento_id`) REFERENCES `tratamientos` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.bonos_plantillas: ~10 rows (aproximadamente)
DELETE FROM `bonos_plantillas`;
INSERT INTO `bonos_plantillas` (`id`, `nombre`, `descripcion`, `precio`, `sesiones_total`, `validez_dias`, `tratamiento_id`, `activo`, `created_at`, `updated_at`) VALUES
	(1, 'Pack Facial 5 sesiones', 'Pack Facial 5 sesiones', 1500.00, 5, 180, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(2, 'Pack Antiedad 3 sesiones', 'Pack Antiedad 3 sesiones', 1800.00, 3, 120, 3, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(3, 'Pack Masajes 10 sesiones', 'Pack Masajes 10 sesiones', 3500.00, 10, 365, 6, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(4, 'Pack Depilación 8 sesiones', 'Pack Depilación 8 sesiones', 2200.00, 8, 240, 8, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(5, 'Pack Manicura 6 sesiones', 'Pack Manicura 6 sesiones', 1200.00, 6, 180, 9, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(6, 'Pack Pedicura 5 sesiones', 'Pack Pedicura 5 sesiones', 1300.00, 5, 180, 10, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(7, 'Pack Capilar 4 sesiones', 'Pack Capilar 4 sesiones', 1300.00, 4, 150, 11, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(8, 'Pack Pestañas 3 sesiones', 'Pack Pestañas 3 sesiones', 900.00, 3, 120, 13, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(9, 'Pack VIP completo (10 servicios)', 'Pack VIP completo (10 servicios)', 8800.00, 10, 365, 14, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(10, 'Pack Corporales 6 sesiones', 'Pack Corporales 6 sesiones', 3000.00, 6, 240, 5, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09');

-- Volcando estructura para tabla tvp_estetica_spa.bono_consumos
CREATE TABLE IF NOT EXISTS `bono_consumos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `bono_id` bigint unsigned NOT NULL,
  `cita_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `fecha` date NOT NULL,
  `descripcion` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bono_consumos_bono_id_foreign` (`bono_id`),
  KEY `bono_consumos_cita_id_foreign` (`cita_id`),
  KEY `bono_consumos_user_id_foreign` (`user_id`),
  CONSTRAINT `bono_consumos_bono_id_foreign` FOREIGN KEY (`bono_id`) REFERENCES `bonos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bono_consumos_cita_id_foreign` FOREIGN KEY (`cita_id`) REFERENCES `citas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `bono_consumos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.bono_consumos: ~0 rows (aproximadamente)
DELETE FROM `bono_consumos`;

-- Volcando estructura para tabla tvp_estetica_spa.cabinas
CREATE TABLE IF NOT EXISTS `cabinas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#d4a5c0',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.cabinas: ~10 rows (aproximadamente)
DELETE FROM `cabinas`;
INSERT INTO `cabinas` (`id`, `nombre`, `descripcion`, `color`, `activo`, `created_at`, `updated_at`) VALUES
	(1, 'Cabina Rosa', 'Cabina principal de tratamientos faciales', '#d4a5c0', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(2, 'Cabina Lavanda', 'Cabina de masajes relajantes', '#9b87a8', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(3, 'Cabina Dorada', 'Cabina premium con todos los servicios', '#c9a86a', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(4, 'Cabina Jade', 'Cabina de tratamientos corporales', '#7fb685', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(5, 'Cabina Coral', 'Cabina de depilación', '#e9a86a', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(6, 'Cabina Perla', 'Cabina de manicura y pedicura', '#c8b8c4', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(7, 'Cabina Aqua', 'Cabina de hidroterapia', '#7aa9c7', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(8, 'Cabina Esmeralda', 'Cabina de aromaterapia', '#5fa06b', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(9, 'Cabina Marfil', 'Cabina de tratamiento capilar', '#e8d9c4', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(10, 'Cabina Rubí', 'Suite VIP', '#b04848', 1, '2026-05-06 23:34:06', '2026-05-06 23:34:06');

-- Volcando estructura para tabla tvp_estetica_spa.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.cache: ~0 rows (aproximadamente)
DELETE FROM `cache`;

-- Volcando estructura para tabla tvp_estetica_spa.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.cache_locks: ~0 rows (aproximadamente)
DELETE FROM `cache_locks`;

-- Volcando estructura para tabla tvp_estetica_spa.categorias_productos
CREATE TABLE IF NOT EXISTS `categorias_productos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.categorias_productos: ~10 rows (aproximadamente)
DELETE FROM `categorias_productos`;
INSERT INTO `categorias_productos` (`id`, `nombre`, `activo`, `created_at`, `updated_at`) VALUES
	(1, 'Cremas', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(2, 'Serums', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(3, 'Mascarillas', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(4, 'Aceites', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(5, 'Shampoo', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(6, 'Esmaltes', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(7, 'Maquillaje', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(8, 'Aromaterapia', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(9, 'Accesorios', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(10, 'Otros', 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09');

-- Volcando estructura para tabla tvp_estetica_spa.categorias_tratamientos
CREATE TABLE IF NOT EXISTS `categorias_tratamientos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#d4a5c0',
  `icono` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'flower2',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.categorias_tratamientos: ~10 rows (aproximadamente)
DELETE FROM `categorias_tratamientos`;
INSERT INTO `categorias_tratamientos` (`id`, `nombre`, `descripcion`, `color`, `icono`, `activo`, `created_at`, `updated_at`) VALUES
	(1, 'Faciales', NULL, '#d4a5c0', 'flower2', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(2, 'Corporales', NULL, '#c9a86a', 'gem', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(3, 'Masajes', NULL, '#9b87a8', 'hand-thumbs-up', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(4, 'Depilación', NULL, '#e9a86a', 'scissors', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(5, 'Manicura', NULL, '#7fb685', 'hand-index-thumb', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(6, 'Pedicura', NULL, '#7aa9c7', 'water', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(7, 'Capilar', NULL, '#b89058', 'palette', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(8, 'Maquillaje', NULL, '#b04848', 'palette2', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(9, 'Pestañas y cejas', NULL, '#5d3f5e', 'eye', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(10, 'Spa premium', NULL, '#c9a86a', 'stars', 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08');

-- Volcando estructura para tabla tvp_estetica_spa.citas
CREATE TABLE IF NOT EXISTS `citas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `cliente_id` bigint unsigned NOT NULL,
  `profesional_id` bigint unsigned DEFAULT NULL,
  `cabina_id` bigint unsigned DEFAULT NULL,
  `fecha` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `estado` enum('pendiente','confirmada','realizada','cancelada','no_show') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pendiente',
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `notas` text COLLATE utf8mb4_unicode_ci,
  `creado_por` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `citas_cliente_id_foreign` (`cliente_id`),
  KEY `citas_creado_por_foreign` (`creado_por`),
  KEY `citas_fecha_hora_inicio_index` (`fecha`,`hora_inicio`),
  KEY `citas_profesional_id_fecha_index` (`profesional_id`,`fecha`),
  KEY `citas_cabina_id_fecha_index` (`cabina_id`,`fecha`),
  CONSTRAINT `citas_cabina_id_foreign` FOREIGN KEY (`cabina_id`) REFERENCES `cabinas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `citas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `citas_creado_por_foreign` FOREIGN KEY (`creado_por`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `citas_profesional_id_foreign` FOREIGN KEY (`profesional_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.citas: ~30 rows (aproximadamente)
DELETE FROM `citas`;
INSERT INTO `citas` (`id`, `cliente_id`, `profesional_id`, `cabina_id`, `fecha`, `hora_inicio`, `hora_fin`, `estado`, `total`, `notas`, `creado_por`, `created_at`, `updated_at`) VALUES
	(1, 6, 8, 10, '2026-04-08', '17:00:00', '17:45:00', 'realizada', 250.00, NULL, 1, '2026-04-08 13:00:00', '2026-04-08 13:00:00'),
	(2, 2, 7, 8, '2026-04-11', '09:00:00', '10:00:00', 'realizada', 320.00, NULL, 1, '2026-04-11 13:00:00', '2026-04-11 13:00:00'),
	(3, 6, 7, 2, '2026-04-14', '12:00:00', '13:15:00', 'realizada', 450.00, NULL, 1, '2026-04-14 13:00:00', '2026-04-14 13:00:00'),
	(4, 3, 3, 1, '2026-04-16', '18:00:00', '19:00:00', 'realizada', 280.00, NULL, 1, '2026-04-16 13:00:00', '2026-04-16 13:00:00'),
	(5, 10, 3, 2, '2026-04-18', '11:00:00', '11:45:00', 'realizada', 300.00, NULL, 1, '2026-04-18 13:00:00', '2026-04-18 13:00:00'),
	(6, 3, 4, 10, '2026-04-21', '15:00:00', '16:00:00', 'realizada', 320.00, NULL, 1, '2026-04-21 13:00:00', '2026-04-21 13:00:00'),
	(7, 4, 9, 5, '2026-04-23', '14:00:00', '15:30:00', 'realizada', 650.00, NULL, 1, '2026-04-23 13:00:00', '2026-04-23 13:00:00'),
	(8, 8, 6, 2, '2026-04-25', '11:00:00', '12:00:00', 'realizada', 400.00, NULL, 1, '2026-04-25 13:00:00', '2026-04-25 13:00:00'),
	(9, 5, 8, 2, '2026-04-27', '17:00:00', '19:30:00', 'realizada', 990.00, NULL, 1, '2026-04-27 13:00:00', '2026-04-27 13:00:00'),
	(10, 5, 6, 4, '2026-04-29', '11:00:00', '12:00:00', 'realizada', 380.00, NULL, 1, '2026-04-29 13:00:00', '2026-04-29 13:00:00'),
	(11, 2, 9, 9, '2026-04-30', '09:00:00', '10:00:00', 'realizada', 380.00, NULL, 1, '2026-04-30 13:00:00', '2026-04-30 13:00:00'),
	(12, 2, 5, 6, '2026-05-01', '14:00:00', '15:00:00', 'realizada', 350.00, NULL, 1, '2026-05-01 13:00:00', '2026-05-01 13:00:00'),
	(13, 5, 4, 1, '2026-05-02', '14:00:00', '14:45:00', 'realizada', 300.00, NULL, 1, '2026-05-02 13:00:00', '2026-05-02 13:00:00'),
	(14, 8, 5, 3, '2026-05-03', '09:00:00', '11:30:00', 'realizada', 990.00, NULL, 1, '2026-05-03 13:00:00', '2026-05-03 13:00:00'),
	(15, 9, 10, 1, '2026-05-04', '14:00:00', '15:15:00', 'realizada', 480.00, NULL, 1, '2026-05-04 13:00:00', '2026-05-04 13:00:00'),
	(16, 2, 4, 8, '2026-05-05', '14:00:00', '14:50:00', 'realizada', 220.00, NULL, 1, '2026-05-05 13:00:00', '2026-05-05 13:00:00'),
	(17, 1, 10, 4, '2026-05-05', '12:00:00', '12:45:00', 'no_show', 300.00, NULL, 1, '2026-05-05 13:00:00', '2026-05-05 13:00:00'),
	(18, 3, 7, 4, '2026-05-04', '15:00:00', '15:45:00', 'cancelada', 300.00, NULL, 1, '2026-05-04 13:00:00', '2026-05-04 13:00:00'),
	(19, 9, 4, 7, '2026-05-06', '18:00:00', '19:00:00', 'confirmada', 350.00, NULL, 1, '2026-05-06 13:00:00', '2026-05-06 13:00:00'),
	(20, 8, 4, 1, '2026-05-06', '14:00:00', '15:00:00', 'confirmada', 350.00, NULL, 1, '2026-05-06 13:00:00', '2026-05-06 13:00:00'),
	(21, 7, 5, 5, '2026-05-06', '14:00:00', '15:00:00', 'pendiente', 350.00, NULL, 1, '2026-05-06 13:00:00', '2026-05-06 13:00:00'),
	(22, 7, 10, 2, '2026-05-07', '11:00:00', '11:45:00', 'confirmada', 250.00, NULL, 1, '2026-05-07 13:00:00', '2026-05-07 13:00:00'),
	(23, 2, 3, 10, '2026-05-08', '11:00:00', '11:45:00', 'confirmada', 300.00, NULL, 1, '2026-05-08 13:00:00', '2026-05-08 13:00:00'),
	(24, 6, 5, 9, '2026-05-09', '16:00:00', '16:50:00', 'pendiente', 220.00, NULL, 1, '2026-05-09 13:00:00', '2026-05-09 13:00:00'),
	(25, 8, 6, 9, '2026-05-11', '18:00:00', '19:00:00', 'pendiente', 400.00, NULL, 1, '2026-05-11 13:00:00', '2026-05-11 13:00:00'),
	(26, 7, 9, 5, '2026-05-13', '18:00:00', '19:00:00', 'pendiente', 400.00, NULL, 1, '2026-05-13 13:00:00', '2026-05-13 13:00:00'),
	(27, 9, 3, 1, '2026-05-16', '16:00:00', '16:45:00', 'pendiente', 250.00, NULL, 1, '2026-05-16 13:00:00', '2026-05-16 13:00:00'),
	(28, 1, 6, 10, '2026-05-18', '14:00:00', '14:45:00', 'pendiente', 250.00, NULL, 1, '2026-05-18 13:00:00', '2026-05-18 13:00:00'),
	(29, 4, 5, 8, '2026-05-20', '14:00:00', '15:00:00', 'pendiente', 350.00, NULL, 1, '2026-05-20 13:00:00', '2026-05-20 13:00:00'),
	(30, 9, 10, 10, '2026-05-27', '10:00:00', '12:30:00', 'pendiente', 990.00, NULL, 1, '2026-05-27 13:00:00', '2026-05-27 13:00:00');

-- Volcando estructura para tabla tvp_estetica_spa.cita_servicios
CREATE TABLE IF NOT EXISTS `cita_servicios` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `cita_id` bigint unsigned NOT NULL,
  `tratamiento_id` bigint unsigned DEFAULT NULL,
  `descripcion` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duracion_min` int NOT NULL DEFAULT '30',
  `precio` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cita_servicios_cita_id_foreign` (`cita_id`),
  KEY `cita_servicios_tratamiento_id_foreign` (`tratamiento_id`),
  CONSTRAINT `cita_servicios_cita_id_foreign` FOREIGN KEY (`cita_id`) REFERENCES `citas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cita_servicios_tratamiento_id_foreign` FOREIGN KEY (`tratamiento_id`) REFERENCES `tratamientos` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.cita_servicios: ~30 rows (aproximadamente)
DELETE FROM `cita_servicios`;
INSERT INTO `cita_servicios` (`id`, `cita_id`, `tratamiento_id`, `descripcion`, `duracion_min`, `precio`, `created_at`, `updated_at`) VALUES
	(1, 1, 12, 'Maquillaje social', 45, 250.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(2, 2, 13, 'Lifting de pestañas', 60, 320.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(3, 3, 2, 'Hidratación facial premium', 75, 450.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(4, 4, 10, 'Pedicura SPA', 60, 280.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(5, 5, 8, 'Depilación piernas completas', 45, 300.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(6, 6, 13, 'Lifting de pestañas', 60, 320.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(7, 7, 3, 'Antiedad con colágeno', 90, 650.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(8, 8, 4, 'Exfoliación corporal completa', 60, 400.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(9, 9, 14, 'Ritual de bienvenida (3 servicios)', 150, 990.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(10, 10, 6, 'Masaje relajante 60 min', 60, 380.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(11, 11, 6, 'Masaje relajante 60 min', 60, 380.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(12, 12, 11, 'Tratamiento capilar nutritivo', 60, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(13, 13, 8, 'Depilación piernas completas', 45, 300.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(14, 14, 14, 'Ritual de bienvenida (3 servicios)', 150, 990.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(15, 15, 7, 'Masaje descontracturante', 75, 480.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(16, 16, 9, 'Manicura semipermanente', 50, 220.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(17, 17, 8, 'Depilación piernas completas', 45, 300.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(18, 18, 8, 'Depilación piernas completas', 45, 300.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(19, 19, 1, 'Limpieza facial profunda', 60, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(20, 20, 1, 'Limpieza facial profunda', 60, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(21, 21, 11, 'Tratamiento capilar nutritivo', 60, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(22, 22, 12, 'Maquillaje social', 45, 250.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(23, 23, 8, 'Depilación piernas completas', 45, 300.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(24, 24, 9, 'Manicura semipermanente', 50, 220.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(25, 25, 4, 'Exfoliación corporal completa', 60, 400.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(26, 26, 4, 'Exfoliación corporal completa', 60, 400.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(27, 27, 12, 'Maquillaje social', 45, 250.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(28, 28, 12, 'Maquillaje social', 45, 250.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(29, 29, 1, 'Limpieza facial profunda', 60, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(30, 30, 14, 'Ritual de bienvenida (3 servicios)', 150, 990.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09');

-- Volcando estructura para tabla tvp_estetica_spa.clientes
CREATE TABLE IF NOT EXISTS `clientes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellido` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `genero` enum('F','M','O') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ciudad` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `documento` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alergias` text COLLATE utf8mb4_unicode_ci,
  `notas` text COLLATE utf8mb4_unicode_ci,
  `como_nos_conocio` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `acepta_marketing` tinyint(1) NOT NULL DEFAULT '0',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `clientes_nombre_apellido_index` (`nombre`,`apellido`),
  KEY `clientes_telefono_index` (`telefono`),
  KEY `clientes_email_index` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.clientes: ~10 rows (aproximadamente)
DELETE FROM `clientes`;
INSERT INTO `clientes` (`id`, `nombre`, `apellido`, `email`, `telefono`, `fecha_nacimiento`, `genero`, `direccion`, `ciudad`, `documento`, `alergias`, `notas`, `como_nos_conocio`, `acepta_marketing`, `activo`, `created_at`, `updated_at`) VALUES
	(1, 'Ana', 'García López', 'ana.garcia@gmail.com', '+502 5511-2233', '1990-04-15', 'F', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 1, 1, '2026-05-05 22:55:00', '2026-05-05 22:55:00'),
	(2, 'Beatriz', 'Morales Cruz', 'beatriz.morales@gmail.com', '+502 5522-3344', '1988-11-22', 'F', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 0, 1, '2026-05-03 22:48:00', '2026-05-03 22:48:00'),
	(3, 'Carmen', 'Pérez Aguirre', 'carmen.perez@gmail.com', '+502 5533-4455', '1995-07-08', 'F', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 0, 1, '2026-05-01 19:07:00', '2026-05-01 19:07:00'),
	(4, 'Diana', 'Ramírez Soto', 'diana.ramirez@gmail.com', '+502 5544-5566', '1992-02-19', 'F', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 1, 1, '2026-04-17 14:11:00', '2026-04-17 14:11:00'),
	(5, 'Elena', 'Torres Velázquez', 'elena.torres@gmail.com', '+502 5555-6677', '1985-09-30', 'F', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 1, 1, '2026-04-19 17:32:00', '2026-04-19 17:32:00'),
	(6, 'Fátima', 'Vega Castro', 'fatima.vega@gmail.com', '+502 5566-7788', '1998-01-12', 'F', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 0, 1, '2026-04-25 17:31:00', '2026-04-25 17:31:00'),
	(7, 'Gabriela', 'Hernández Méndez', 'gabriela.h@gmail.com', '+502 5577-8899', '1991-06-04', 'F', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 0, 1, '2026-03-27 17:07:00', '2026-03-27 17:07:00'),
	(8, 'Helena', 'Núñez Pacheco', 'helena.nunez@gmail.com', '+502 5588-9900', '1987-12-18', 'F', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 0, 1, '2026-04-07 14:10:00', '2026-04-07 14:10:00'),
	(9, 'Isabel', 'Ortega Rivera', 'isabel.ortega@gmail.com', '+502 5599-0011', '1993-08-25', 'F', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 0, 1, '2026-04-06 21:29:00', '2026-04-06 21:29:00'),
	(10, 'Carlos', 'Méndez Solano', 'carlos.mendez@gmail.com', '+502 5500-1122', '1989-05-17', 'M', NULL, 'Ciudad de Guatemala', NULL, NULL, NULL, NULL, 0, 1, '2026-03-29 16:49:00', '2026-03-29 16:49:00');

-- Volcando estructura para tabla tvp_estetica_spa.configuracion_empresa
CREATE TABLE IF NOT EXISTS `configuracion_empresa` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre_empresa` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'TPV Estética y SPA',
  `razon_social` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nit_rfc` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sitio_web` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ciudad` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pais` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Guatemala',
  `logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `simbolo_moneda` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Q',
  `codigo_moneda` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'GTQ',
  `formato_moneda` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'symbol_amount',
  `impuesto_porcentaje` decimal(5,2) NOT NULL DEFAULT '12.00',
  `nombre_impuesto` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'IVA',
  `impuesto_incluido` tinyint(1) NOT NULL DEFAULT '1',
  `zona_horaria` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'America/Guatemala',
  `color_primario` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#d4a5c0',
  `color_secundario` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#8b6f8e',
  `hora_apertura` time NOT NULL DEFAULT '09:00:00',
  `hora_cierre` time NOT NULL DEFAULT '20:00:00',
  `dias_laborales` json DEFAULT NULL,
  `intervalo_citas_min` int NOT NULL DEFAULT '30',
  `mensaje_recibo` text COLLATE utf8mb4_unicode_ci,
  `terminos_condiciones` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.configuracion_empresa: ~1 rows (aproximadamente)
DELETE FROM `configuracion_empresa`;
INSERT INTO `configuracion_empresa` (`id`, `nombre_empresa`, `razon_social`, `nit_rfc`, `telefono`, `email`, `sitio_web`, `direccion`, `ciudad`, `pais`, `logo`, `simbolo_moneda`, `codigo_moneda`, `formato_moneda`, `impuesto_porcentaje`, `nombre_impuesto`, `impuesto_incluido`, `zona_horaria`, `color_primario`, `color_secundario`, `hora_apertura`, `hora_cierre`, `dias_laborales`, `intervalo_citas_min`, `mensaje_recibo`, `terminos_condiciones`, `created_at`, `updated_at`) VALUES
	(1, 'Bella Estética & SPA', 'Bella Estética y SPA, S.A.', '123456-7', '+502 0000-0000', 'contacto@bellaspa.com', 'https://bellaspa.com', '6a Avenida 10-25, Zona 10', 'Lima', 'Perú', NULL, 'S/', 'PEN', 'symbol_amount', 18.00, 'IGV', 1, 'America/Guatemala', '#d4a5c0', '#8b6f8e', '09:00:00', '20:00:00', '["lun", "mar", "mie", "jue", "vie", "sab"]', 30, '¡Gracias por tu visita! Te esperamos pronto.', NULL, '2026-05-06 23:34:06', '2026-05-07 05:30:06');

-- Volcando estructura para tabla tvp_estetica_spa.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.migrations: ~0 rows (aproximadamente)
DELETE FROM `migrations`;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2024_01_01_000001_create_users_table', 1),
	(2, '2024_01_01_000002_create_cache_table', 1),
	(3, '2024_01_01_000003_create_configuracion_empresa_table', 1),
	(4, '2024_01_02_000001_create_cabinas_table', 1),
	(5, '2024_01_02_000002_create_categorias_tratamientos_table', 1),
	(6, '2024_01_02_000003_create_tratamientos_table', 1),
	(7, '2024_01_02_000004_create_proveedores_table', 1),
	(8, '2024_01_02_000005_create_categorias_productos_table', 1),
	(9, '2024_01_02_000006_create_productos_table', 1),
	(10, '2024_01_02_000007_create_clientes_table', 1),
	(11, '2024_01_02_000008_create_citas_table', 1),
	(12, '2024_01_02_000009_create_bonos_table', 1),
	(13, '2024_01_02_000010_create_ventas_table', 1);

-- Volcando estructura para tabla tvp_estetica_spa.movimientos_stock
CREATE TABLE IF NOT EXISTS `movimientos_stock` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `producto_id` bigint unsigned NOT NULL,
  `tipo` enum('entrada','salida','ajuste') COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int NOT NULL,
  `stock_anterior` int NOT NULL,
  `stock_nuevo` int NOT NULL,
  `motivo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referencia` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `movimientos_stock_producto_id_foreign` (`producto_id`),
  KEY `movimientos_stock_user_id_foreign` (`user_id`),
  CONSTRAINT `movimientos_stock_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `movimientos_stock_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.movimientos_stock: ~10 rows (aproximadamente)
DELETE FROM `movimientos_stock`;
INSERT INTO `movimientos_stock` (`id`, `producto_id`, `tipo`, `cantidad`, `stock_anterior`, `stock_nuevo`, `motivo`, `referencia`, `user_id`, `created_at`, `updated_at`) VALUES
	(1, 1, 'entrada', 38, 0, 34, 'Compra inicial', NULL, 1, '2026-03-15 05:00:00', '2026-03-15 05:00:00'),
	(2, 2, 'entrada', 28, 0, 28, 'Compra inicial', NULL, 1, '2026-03-16 05:00:00', '2026-03-16 05:00:00'),
	(3, 3, 'entrada', 36, 0, 44, 'Compra inicial', NULL, 1, '2026-03-10 05:00:00', '2026-03-10 05:00:00'),
	(4, 4, 'entrada', 35, 0, 36, 'Compra inicial', NULL, 1, '2026-03-19 05:00:00', '2026-03-19 05:00:00'),
	(5, 5, 'entrada', 11, 0, 8, 'Compra inicial', NULL, 1, '2026-03-22 05:00:00', '2026-03-22 05:00:00'),
	(6, 6, 'entrada', 29, 0, 21, 'Compra inicial', NULL, 1, '2026-03-16 05:00:00', '2026-03-16 05:00:00'),
	(7, 7, 'entrada', 24, 0, 18, 'Compra inicial', NULL, 1, '2026-03-15 05:00:00', '2026-03-15 05:00:00'),
	(8, 8, 'entrada', 30, 0, 30, 'Compra inicial', NULL, 1, '2026-03-17 05:00:00', '2026-03-17 05:00:00'),
	(9, 9, 'entrada', 22, 0, 20, 'Compra inicial', NULL, 1, '2026-03-17 05:00:00', '2026-03-17 05:00:00'),
	(10, 10, 'entrada', 16, 0, 8, 'Compra inicial', NULL, 1, '2026-03-14 05:00:00', '2026-03-14 05:00:00');

-- Volcando estructura para tabla tvp_estetica_spa.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.password_reset_tokens: ~0 rows (aproximadamente)
DELETE FROM `password_reset_tokens`;

-- Volcando estructura para tabla tvp_estetica_spa.productos
CREATE TABLE IF NOT EXISTS `productos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` bigint unsigned DEFAULT NULL,
  `proveedor_id` bigint unsigned DEFAULT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `precio_compra` decimal(10,2) NOT NULL DEFAULT '0.00',
  `precio_venta` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stock_actual` int NOT NULL DEFAULT '0',
  `stock_minimo` int NOT NULL DEFAULT '0',
  `unidad` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unidad',
  `para_venta` tinyint(1) NOT NULL DEFAULT '1',
  `para_uso_interno` tinyint(1) NOT NULL DEFAULT '0',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `productos_codigo_unique` (`codigo`),
  KEY `productos_categoria_id_foreign` (`categoria_id`),
  KEY `productos_proveedor_id_foreign` (`proveedor_id`),
  CONSTRAINT `productos_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_productos` (`id`) ON DELETE SET NULL,
  CONSTRAINT `productos_proveedor_id_foreign` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.productos: ~10 rows (aproximadamente)
DELETE FROM `productos`;
INSERT INTO `productos` (`id`, `categoria_id`, `proveedor_id`, `codigo`, `nombre`, `descripcion`, `precio_compra`, `precio_venta`, `stock_actual`, `stock_minimo`, `unidad`, `para_venta`, `para_uso_interno`, `activo`, `created_at`, `updated_at`) VALUES
	(1, 1, 2, 'PRD-001', 'Crema antiarrugas 50ml', NULL, 180.00, 320.00, 25, 5, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(2, 2, 4, 'PRD-002', 'Serum vitamina C 30ml', NULL, 220.00, 420.00, 18, 4, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(3, 3, 4, 'PRD-003', 'Mascarilla de oro 24k', NULL, 85.00, 180.00, 30, 6, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(4, 4, 3, 'PRD-004', 'Aceite esencial lavanda', NULL, 65.00, 130.00, 22, 5, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(5, 5, 10, 'PRD-005', 'Shampoo nutritivo 500ml', NULL, 120.00, 240.00, 3, 5, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(6, 6, 10, 'PRD-006', 'Esmalte semipermanente rosa', NULL, 45.00, 95.00, 14, 8, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(7, 7, 6, 'PRD-007', 'Base líquida tono natural', NULL, 150.00, 280.00, 9, 4, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(8, 8, 7, 'PRD-008', 'Vela aromática rosa mosqueta', NULL, 55.00, 110.00, 16, 5, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(9, 9, 1, 'PRD-009', 'Brocha facial profesional', NULL, 90.00, 175.00, 7, 3, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(10, 1, 5, 'PRD-010', 'Crema corporal hidratante 250ml', NULL, 100.00, 195.00, 2, 6, 'unidad', 1, 0, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09');

-- Volcando estructura para tabla tvp_estetica_spa.proveedores
CREATE TABLE IF NOT EXISTS `proveedores` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contacto` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notas` text COLLATE utf8mb4_unicode_ci,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.proveedores: ~10 rows (aproximadamente)
DELETE FROM `proveedores`;
INSERT INTO `proveedores` (`id`, `nombre`, `contacto`, `telefono`, `email`, `direccion`, `notas`, `activo`, `created_at`, `updated_at`) VALUES
	(1, 'Distribuidora Bella', 'Carla Méndez', '+502 2222-3333', 'ventas@bella.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(2, 'Cosméticos del Sur', 'Luis Pérez', '+502 2334-5566', 'info@cosmeticos.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(3, 'Insumos Spa', 'Ana Castro', '+502 2445-6677', 'ventas@insumospa.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(4, 'Productos Naturales GT', 'Mario Solis', '+502 2556-7788', 'natural@gt.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(5, 'Beauty World', 'Paola Núñez', '+502 2667-8899', 'pn@beauty.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(6, 'Imex Aroma', 'Roberto Díaz', '+502 2778-9900', 'imex@aroma.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(7, 'Dermavida', 'Lorena Ortiz', '+502 2889-0011', 'lo@dermavida.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(8, 'Esthetic Pro', 'Diego Morales', '+502 2990-1122', 'dm@esthetic.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(9, 'Nail World', 'Sara Linares', '+502 2101-2233', 'sl@nail.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(10, 'Aromaterapias del Lago', 'Pedro Vega', '+502 2212-3344', 'pv@aromas.com', NULL, NULL, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09');

-- Volcando estructura para tabla tvp_estetica_spa.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.sessions: ~0 rows (aproximadamente)
DELETE FROM `sessions`;

-- Volcando estructura para tabla tvp_estetica_spa.tratamientos
CREATE TABLE IF NOT EXISTS `tratamientos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `categoria_id` bigint unsigned DEFAULT NULL,
  `nombre` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `duracion_min` int NOT NULL DEFAULT '30',
  `precio` decimal(10,2) NOT NULL DEFAULT '0.00',
  `comision_porcentaje` decimal(5,2) NOT NULL DEFAULT '0.00',
  `requiere_cabina` tinyint(1) NOT NULL DEFAULT '1',
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tratamientos_categoria_id_foreign` (`categoria_id`),
  CONSTRAINT `tratamientos_categoria_id_foreign` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_tratamientos` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.tratamientos: ~14 rows (aproximadamente)
DELETE FROM `tratamientos`;
INSERT INTO `tratamientos` (`id`, `categoria_id`, `nombre`, `descripcion`, `duracion_min`, `precio`, `comision_porcentaje`, `requiere_cabina`, `activo`, `created_at`, `updated_at`) VALUES
	(1, 1, 'Limpieza facial profunda', 'Limpieza facial profunda', 60, 350.00, 15.00, 1, 1, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(2, 1, 'Hidratación facial premium', 'Hidratación facial premium', 75, 450.00, 15.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(3, 1, 'Antiedad con colágeno', 'Antiedad con colágeno', 90, 650.00, 18.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(4, 2, 'Exfoliación corporal completa', 'Exfoliación corporal completa', 60, 400.00, 15.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(5, 2, 'Envoltura de algas', 'Envoltura de algas', 90, 550.00, 18.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(6, 3, 'Masaje relajante 60 min', 'Masaje relajante 60 min', 60, 380.00, 20.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(7, 3, 'Masaje descontracturante', 'Masaje descontracturante', 75, 480.00, 20.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(8, 4, 'Depilación piernas completas', 'Depilación piernas completas', 45, 300.00, 12.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(9, 5, 'Manicura semipermanente', 'Manicura semipermanente', 50, 220.00, 15.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(10, 6, 'Pedicura SPA', 'Pedicura SPA', 60, 280.00, 15.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(11, 7, 'Tratamiento capilar nutritivo', 'Tratamiento capilar nutritivo', 60, 350.00, 15.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(12, 8, 'Maquillaje social', 'Maquillaje social', 45, 250.00, 18.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(13, 9, 'Lifting de pestañas', 'Lifting de pestañas', 60, 320.00, 18.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(14, 10, 'Ritual de bienvenida (3 servicios)', 'Ritual de bienvenida (3 servicios)', 150, 990.00, 22.00, 1, 1, '2026-05-06 23:34:09', '2026-05-06 23:34:09');

-- Volcando estructura para tabla tvp_estetica_spa.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol` enum('admin','recepcionista','profesional','cajero') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'recepcionista',
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.users: ~12 rows (aproximadamente)
DELETE FROM `users`;
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `rol`, `telefono`, `avatar`, `activo`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Administrador', 'admin@estetica.local', NULL, '$2y$12$plKuXbAsjP29YXFDLES9euZ4KX1KEJoBfX4e2vbQv3p9Jz8wjIKou', 'admin', '+502 0000-1000', NULL, 1, NULL, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(2, 'Recepción', 'recepcion@estetica.local', NULL, '$2y$12$vLKVvEsgGWMOwknCaVrTBez5jQPt2f5tKQRvkGubzjw5lqizZ6sm.', 'recepcionista', '+502 0000-2000', NULL, 1, NULL, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(3, 'María Fernanda López', 'maria@estetica.local', NULL, '$2y$12$LDoPqlx.VkmGGc/NbQ6iH.dg3X8qzLUOLT6GABgYhfJlSEBtSvy0q', 'profesional', '+502 2892-6367', NULL, 1, NULL, '2026-05-06 23:34:06', '2026-05-06 23:34:06'),
	(4, 'Sofía González', 'sofia@estetica.local', NULL, '$2y$12$yYiN7lYTqgGGf.E.Mc8mReYeRBXjf1KWSf7lAGnfjLqgPW8lG7mUq', 'profesional', '+502 3726-6394', NULL, 1, NULL, '2026-05-06 23:34:07', '2026-05-06 23:34:07'),
	(5, 'Lucía Ramírez', 'lucia@estetica.local', NULL, '$2y$12$lh.P0czoJP8os2Q6lXMcbuXUkFFxxQQ.N46vWf.7hgLoujXuj.Umq', 'profesional', '+502 4201-4025', NULL, 1, NULL, '2026-05-06 23:34:07', '2026-05-06 23:34:07'),
	(6, 'Andrea Martínez', 'andrea@estetica.local', NULL, '$2y$12$qkihIMGs6tr8BS1YmtZaKeyOFFAIXh8wHOfWpEZjWC3yOvJQfAxje', 'profesional', '+502 3244-6411', NULL, 1, NULL, '2026-05-06 23:34:07', '2026-05-06 23:34:07'),
	(7, 'Valeria Hernández', 'valeria@estetica.local', NULL, '$2y$12$TvK20rL3fCftMChHtNsgdelzkcNPGWINgtg0uKY6PPFDtQeksq2jS', 'profesional', '+502 4906-9744', NULL, 1, NULL, '2026-05-06 23:34:07', '2026-05-06 23:34:07'),
	(8, 'Camila Torres', 'camila@estetica.local', NULL, '$2y$12$v99WGQigSEHfZXykRZ3oQ.N2wLYdVDLhrvRJwtgIn.AcAxKe2cW4K', 'profesional', '+502 6746-6835', NULL, 1, NULL, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(9, 'Isabella Rojas', 'isabella@estetica.local', NULL, '$2y$12$4mQngylYiMNE.vON1CH3POORCMRquVagZzEdlChp/wrAqVagTI3SO', 'profesional', '+502 7660-4457', NULL, 1, NULL, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(10, 'Daniela Vargas', 'daniela@estetica.local', NULL, '$2y$12$W2G2Zfwnz85RlDLjxsyAveDilaUhjCIv5frNL6KdDWuNxiGY2CSbW', 'profesional', '+502 2976-5848', NULL, 1, NULL, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(11, 'Carolina Méndez', 'carolina@estetica.local', NULL, '$2y$12$fKbXOtAk33E.R9pT9p4qUuWLprd327/HslfY9ElVazEhsn5dWjoZG', 'recepcionista', '+502 2546-1238', NULL, 1, NULL, '2026-05-06 23:34:08', '2026-05-06 23:34:08'),
	(12, 'Patricia Aguilar', 'patricia@estetica.local', NULL, '$2y$12$KVp5FCDkbjHaz7yRpJDgBO3usX0XE1RkP9MafrLrAvTaLuGupPgIG', 'cajero', '+502 3074-3116', NULL, 1, NULL, '2026-05-06 23:34:08', '2026-05-06 23:34:08');

-- Volcando estructura para tabla tvp_estetica_spa.ventas
CREATE TABLE IF NOT EXISTS `ventas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `numero` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cliente_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned NOT NULL,
  `cita_id` bigint unsigned DEFAULT NULL,
  `fecha` datetime NOT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `descuento` decimal(10,2) NOT NULL DEFAULT '0.00',
  `impuesto` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL DEFAULT '0.00',
  `metodo_pago` enum('efectivo','tarjeta','transferencia','mixto','otro') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'efectivo',
  `estado` enum('pagada','pendiente','anulada') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pagada',
  `notas` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ventas_numero_unique` (`numero`),
  KEY `ventas_user_id_foreign` (`user_id`),
  KEY `ventas_cita_id_foreign` (`cita_id`),
  KEY `ventas_fecha_index` (`fecha`),
  KEY `ventas_cliente_id_index` (`cliente_id`),
  CONSTRAINT `ventas_cita_id_foreign` FOREIGN KEY (`cita_id`) REFERENCES `citas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `ventas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `ventas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.ventas: ~33 rows (aproximadamente)
DELETE FROM `ventas`;
INSERT INTO `ventas` (`id`, `numero`, `cliente_id`, `user_id`, `cita_id`, `fecha`, `subtotal`, `descuento`, `impuesto`, `total`, `metodo_pago`, `estado`, `notas`, `created_at`, `updated_at`) VALUES
	(1, 'V-202605-0001', 10, 10, NULL, '2026-05-06 18:14:00', 130.00, 0.00, 0.00, 130.00, 'transferencia', 'pagada', NULL, '2026-05-06 23:14:00', '2026-05-06 23:14:00'),
	(2, 'V-202605-0002', 5, 9, NULL, '2026-05-06 14:58:00', 570.00, 0.00, 0.00, 570.00, 'efectivo', 'pagada', NULL, '2026-05-06 19:58:00', '2026-05-06 19:58:00'),
	(3, 'V-202605-0003', 10, 6, NULL, '2026-05-06 18:47:00', 1260.00, 0.00, 0.00, 1260.00, 'tarjeta', 'pagada', NULL, '2026-05-06 23:47:00', '2026-05-06 23:47:00'),
	(4, 'V-202605-0004', 2, 2, NULL, '2026-05-05 10:43:00', 350.00, 0.00, 0.00, 350.00, 'efectivo', 'pagada', NULL, '2026-05-05 15:43:00', '2026-05-05 15:43:00'),
	(5, 'V-202605-0005', 6, 2, NULL, '2026-05-05 18:22:00', 750.00, 0.00, 0.00, 750.00, 'tarjeta', 'pagada', NULL, '2026-05-05 23:22:00', '2026-05-05 23:22:00'),
	(6, 'V-202605-0006', 2, 1, NULL, '2026-05-04 14:25:00', 560.00, 0.00, 0.00, 560.00, 'transferencia', 'pagada', NULL, '2026-05-04 19:25:00', '2026-05-04 19:25:00'),
	(7, 'V-202605-0007', 3, 3, NULL, '2026-05-04 17:23:00', 880.00, 0.00, 0.00, 880.00, 'efectivo', 'pagada', NULL, '2026-05-04 22:23:00', '2026-05-04 22:23:00'),
	(8, 'V-202605-0008', 8, 10, NULL, '2026-05-03 17:02:00', 280.00, 0.00, 0.00, 280.00, 'tarjeta', 'pagada', NULL, '2026-05-03 22:02:00', '2026-05-03 22:02:00'),
	(9, 'V-202605-0009', 4, 3, NULL, '2026-05-02 14:38:00', 830.00, 0.00, 0.00, 830.00, 'tarjeta', 'pagada', NULL, '2026-05-02 19:38:00', '2026-05-02 19:38:00'),
	(10, 'V-202605-0010', 9, 9, NULL, '2026-05-01 15:50:00', 1310.00, 0.00, 0.00, 1310.00, 'efectivo', 'pagada', NULL, '2026-05-01 20:50:00', '2026-05-01 20:50:00'),
	(11, 'V-202605-0011', 8, 9, NULL, '2026-05-01 12:49:00', 990.00, 0.00, 0.00, 990.00, 'efectivo', 'pagada', NULL, '2026-05-01 17:49:00', '2026-05-01 17:49:00'),
	(12, 'V-202604-0012', 6, 12, NULL, '2026-04-30 18:21:00', 1110.00, 0.00, 0.00, 1110.00, 'tarjeta', 'pagada', NULL, '2026-04-30 23:21:00', '2026-04-30 23:21:00'),
	(13, 'V-202604-0013', 8, 5, NULL, '2026-04-29 11:50:00', 1300.00, 0.00, 0.00, 1300.00, 'tarjeta', 'pagada', NULL, '2026-04-29 16:50:00', '2026-04-29 16:50:00'),
	(14, 'V-202604-0014', 5, 3, NULL, '2026-04-28 14:08:00', 400.00, 0.00, 0.00, 400.00, 'efectivo', 'pagada', NULL, '2026-04-28 19:08:00', '2026-04-28 19:08:00'),
	(15, 'V-202604-0015', 4, 2, NULL, '2026-04-26 13:57:00', 280.00, 0.00, 0.00, 280.00, 'transferencia', 'pagada', NULL, '2026-04-26 18:57:00', '2026-04-26 18:57:00'),
	(16, 'V-202604-0016', 7, 9, NULL, '2026-04-25 11:50:00', 950.00, 0.00, 0.00, 950.00, 'tarjeta', 'pagada', NULL, '2026-04-25 16:50:00', '2026-04-25 16:50:00'),
	(17, 'V-202604-0017', 6, 8, NULL, '2026-04-23 14:41:00', 900.00, 0.00, 0.00, 900.00, 'efectivo', 'pagada', NULL, '2026-04-23 19:41:00', '2026-04-23 19:41:00'),
	(18, 'V-202604-0018', 6, 2, NULL, '2026-04-22 18:34:00', 1405.00, 0.00, 0.00, 1405.00, 'transferencia', 'pagada', NULL, '2026-04-22 23:34:00', '2026-04-22 23:34:00'),
	(19, 'V-202604-0019', 2, 7, NULL, '2026-04-20 12:38:00', 940.00, 0.00, 0.00, 940.00, 'tarjeta', 'pagada', NULL, '2026-04-20 17:38:00', '2026-04-20 17:38:00'),
	(20, 'V-202604-0020', 2, 6, NULL, '2026-04-18 18:10:00', 760.00, 0.00, 0.00, 760.00, 'transferencia', 'pagada', NULL, '2026-04-18 23:10:00', '2026-04-18 23:10:00'),
	(21, 'V-202604-0021', 5, 5, NULL, '2026-04-16 15:20:00', 380.00, 0.00, 0.00, 380.00, 'efectivo', 'pagada', NULL, '2026-04-16 20:20:00', '2026-04-16 20:20:00'),
	(22, 'V-202604-0022', 1, 1, NULL, '2026-04-14 11:00:00', 470.00, 0.00, 0.00, 470.00, 'efectivo', 'pagada', NULL, '2026-04-14 16:00:00', '2026-04-14 16:00:00'),
	(23, 'V-202604-0023', 4, 2, NULL, '2026-04-12 12:37:00', 550.00, 0.00, 0.00, 550.00, 'tarjeta', 'pagada', NULL, '2026-04-12 17:37:00', '2026-04-12 17:37:00'),
	(24, 'V-202604-0024', 5, 11, NULL, '2026-04-10 18:19:00', 1410.00, 0.00, 0.00, 1410.00, 'efectivo', 'pagada', NULL, '2026-04-10 23:19:00', '2026-04-10 23:19:00'),
	(25, 'V-202604-0025', 9, 4, NULL, '2026-04-08 10:29:00', 1005.00, 0.00, 0.00, 1005.00, 'transferencia', 'pagada', NULL, '2026-04-08 15:29:00', '2026-04-08 15:29:00'),
	(26, 'V-202604-0026', 4, 4, NULL, '2026-04-04 19:25:00', 1440.00, 0.00, 0.00, 1440.00, 'efectivo', 'pagada', NULL, '2026-04-05 00:25:00', '2026-04-05 00:25:00'),
	(27, 'V-202604-0027', 10, 7, NULL, '2026-04-01 11:31:00', 890.00, 0.00, 0.00, 890.00, 'efectivo', 'pagada', NULL, '2026-04-01 16:31:00', '2026-04-01 16:31:00'),
	(28, 'V-202603-0028', 9, 1, NULL, '2026-03-27 19:21:00', 455.00, 0.00, 0.00, 455.00, 'tarjeta', 'pagada', NULL, '2026-03-28 00:21:00', '2026-03-28 00:21:00'),
	(29, 'V-202603-0029', 1, 11, NULL, '2026-03-23 13:32:00', 970.00, 0.00, 0.00, 970.00, 'tarjeta', 'pagada', NULL, '2026-03-23 18:32:00', '2026-03-23 18:32:00'),
	(30, 'V-202603-0030', 7, 9, NULL, '2026-03-19 11:25:00', 700.00, 0.00, 0.00, 700.00, 'transferencia', 'pagada', NULL, '2026-03-19 16:25:00', '2026-03-19 16:25:00'),
	(31, 'V-202603-0031', 2, 4, NULL, '2026-03-15 17:20:00', 1020.00, 0.00, 0.00, 1020.00, 'tarjeta', 'pagada', NULL, '2026-03-15 22:20:00', '2026-03-15 22:20:00'),
	(32, 'V-202603-0032', 10, 12, NULL, '2026-03-12 14:16:00', 380.00, 0.00, 0.00, 380.00, 'tarjeta', 'pagada', NULL, '2026-03-12 19:16:00', '2026-03-12 19:16:00'),
	(33, 'V-202603-0033', 7, 3, NULL, '2026-03-09 12:52:00', 360.00, 0.00, 0.00, 360.00, 'efectivo', 'pagada', NULL, '2026-03-09 17:52:00', '2026-03-09 17:52:00');

-- Volcando estructura para tabla tvp_estetica_spa.venta_items
CREATE TABLE IF NOT EXISTS `venta_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `venta_id` bigint unsigned NOT NULL,
  `tipo` enum('servicio','producto','bono','otro') COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia_id` bigint unsigned DEFAULT NULL,
  `profesional_id` bigint unsigned DEFAULT NULL,
  `descripcion` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` decimal(10,2) NOT NULL DEFAULT '1.00',
  `precio_unitario` decimal(10,2) NOT NULL DEFAULT '0.00',
  `descuento` decimal(10,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `venta_items_venta_id_foreign` (`venta_id`),
  KEY `venta_items_profesional_id_foreign` (`profesional_id`),
  CONSTRAINT `venta_items_profesional_id_foreign` FOREIGN KEY (`profesional_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `venta_items_venta_id_foreign` FOREIGN KEY (`venta_id`) REFERENCES `ventas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.venta_items: ~70 rows (aproximadamente)
DELETE FROM `venta_items`;
INSERT INTO `venta_items` (`id`, `venta_id`, `tipo`, `referencia_id`, `profesional_id`, `descripcion`, `cantidad`, `precio_unitario`, `descuento`, `subtotal`, `created_at`, `updated_at`) VALUES
	(1, 1, 'producto', 4, NULL, 'Aceite esencial lavanda', 1.00, 130.00, 0.00, 130.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(2, 2, 'servicio', 13, 8, 'Lifting de pestañas', 1.00, 320.00, 0.00, 320.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(3, 2, 'servicio', 12, 8, 'Maquillaje social', 1.00, 250.00, 0.00, 250.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(4, 3, 'servicio', 5, 10, 'Envoltura de algas', 1.00, 550.00, 0.00, 550.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(5, 3, 'servicio', 13, 7, 'Lifting de pestañas', 1.00, 320.00, 0.00, 320.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(6, 3, 'producto', 10, NULL, 'Crema corporal hidratante 250ml', 2.00, 195.00, 0.00, 390.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(7, 4, 'servicio', 11, 9, 'Tratamiento capilar nutritivo', 1.00, 350.00, 0.00, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(8, 5, 'servicio', 11, 10, 'Tratamiento capilar nutritivo', 1.00, 350.00, 0.00, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(9, 5, 'servicio', 4, 7, 'Exfoliación corporal completa', 1.00, 400.00, 0.00, 400.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(10, 6, 'producto', 8, NULL, 'Vela aromática rosa mosqueta', 1.00, 110.00, 0.00, 110.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(11, 6, 'producto', 4, NULL, 'Aceite esencial lavanda', 1.00, 130.00, 0.00, 130.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(12, 6, 'servicio', 13, 9, 'Lifting de pestañas', 1.00, 320.00, 0.00, 320.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(13, 7, 'producto', 8, NULL, 'Vela aromática rosa mosqueta', 2.00, 110.00, 0.00, 220.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(14, 7, 'servicio', 6, 10, 'Masaje relajante 60 min', 1.00, 380.00, 0.00, 380.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(15, 7, 'servicio', 10, 4, 'Pedicura SPA', 1.00, 280.00, 0.00, 280.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(16, 8, 'servicio', 10, 8, 'Pedicura SPA', 1.00, 280.00, 0.00, 280.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(17, 9, 'producto', 5, NULL, 'Shampoo nutritivo 500ml', 2.00, 240.00, 0.00, 480.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(18, 9, 'servicio', 1, 9, 'Limpieza facial profunda', 1.00, 350.00, 0.00, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(19, 10, 'servicio', 13, 5, 'Lifting de pestañas', 1.00, 320.00, 0.00, 320.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(20, 10, 'servicio', 14, 8, 'Ritual de bienvenida (3 servicios)', 1.00, 990.00, 0.00, 990.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(21, 11, 'servicio', 14, 9, 'Ritual de bienvenida (3 servicios)', 1.00, 990.00, 0.00, 990.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(22, 12, 'producto', 7, NULL, 'Base líquida tono natural', 1.00, 280.00, 0.00, 280.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(23, 12, 'producto', 9, NULL, 'Brocha facial profesional', 2.00, 175.00, 0.00, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(24, 12, 'servicio', 7, 9, 'Masaje descontracturante', 1.00, 480.00, 0.00, 480.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(25, 13, 'servicio', 2, 7, 'Hidratación facial premium', 1.00, 450.00, 0.00, 450.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(26, 13, 'servicio', 5, 4, 'Envoltura de algas', 1.00, 550.00, 0.00, 550.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(27, 13, 'servicio', 8, 5, 'Depilación piernas completas', 1.00, 300.00, 0.00, 300.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(28, 14, 'servicio', 4, 10, 'Exfoliación corporal completa', 1.00, 400.00, 0.00, 400.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(29, 15, 'producto', 7, NULL, 'Base líquida tono natural', 1.00, 280.00, 0.00, 280.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(30, 16, 'servicio', 8, 5, 'Depilación piernas completas', 1.00, 300.00, 0.00, 300.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(31, 16, 'servicio', 12, 8, 'Maquillaje social', 1.00, 250.00, 0.00, 250.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(32, 16, 'servicio', 4, 5, 'Exfoliación corporal completa', 1.00, 400.00, 0.00, 400.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(33, 17, 'servicio', 9, 6, 'Manicura semipermanente', 1.00, 220.00, 0.00, 220.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(34, 17, 'servicio', 6, 5, 'Masaje relajante 60 min', 1.00, 380.00, 0.00, 380.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(35, 17, 'servicio', 8, 3, 'Depilación piernas completas', 1.00, 300.00, 0.00, 300.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(36, 18, 'producto', 10, NULL, 'Crema corporal hidratante 250ml', 1.00, 195.00, 0.00, 195.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(37, 18, 'producto', 7, NULL, 'Base líquida tono natural', 2.00, 280.00, 0.00, 560.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(38, 18, 'servicio', 3, 8, 'Antiedad con colágeno', 1.00, 650.00, 0.00, 650.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(39, 19, 'producto', 6, NULL, 'Esmalte semipermanente rosa', 2.00, 95.00, 0.00, 190.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(40, 19, 'servicio', 1, 9, 'Limpieza facial profunda', 1.00, 350.00, 0.00, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(41, 19, 'servicio', 4, 10, 'Exfoliación corporal completa', 1.00, 400.00, 0.00, 400.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(42, 20, 'servicio', 10, 10, 'Pedicura SPA', 1.00, 280.00, 0.00, 280.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(43, 20, 'servicio', 7, 3, 'Masaje descontracturante', 1.00, 480.00, 0.00, 480.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(44, 21, 'servicio', 6, 10, 'Masaje relajante 60 min', 1.00, 380.00, 0.00, 380.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(45, 22, 'servicio', 12, 4, 'Maquillaje social', 1.00, 250.00, 0.00, 250.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(46, 22, 'servicio', 9, 4, 'Manicura semipermanente', 1.00, 220.00, 0.00, 220.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(47, 23, 'servicio', 5, 5, 'Envoltura de algas', 1.00, 550.00, 0.00, 550.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(48, 24, 'producto', 9, NULL, 'Brocha facial profesional', 2.00, 175.00, 0.00, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(49, 24, 'producto', 8, NULL, 'Vela aromática rosa mosqueta', 2.00, 110.00, 0.00, 220.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(50, 24, 'producto', 2, NULL, 'Serum vitamina C 30ml', 2.00, 420.00, 0.00, 840.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(51, 25, 'producto', 9, NULL, 'Brocha facial profesional', 1.00, 175.00, 0.00, 175.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(52, 25, 'servicio', 7, 10, 'Masaje descontracturante', 1.00, 480.00, 0.00, 480.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(53, 25, 'servicio', 1, 5, 'Limpieza facial profunda', 1.00, 350.00, 0.00, 350.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(54, 26, 'producto', 1, NULL, 'Crema antiarrugas 50ml', 2.00, 320.00, 0.00, 640.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(55, 26, 'servicio', 5, 5, 'Envoltura de algas', 1.00, 550.00, 0.00, 550.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(56, 26, 'servicio', 12, 9, 'Maquillaje social', 1.00, 250.00, 0.00, 250.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(57, 27, 'producto', 7, NULL, 'Base líquida tono natural', 1.00, 280.00, 0.00, 280.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(58, 27, 'producto', 2, NULL, 'Serum vitamina C 30ml', 1.00, 420.00, 0.00, 420.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(59, 27, 'producto', 6, NULL, 'Esmalte semipermanente rosa', 2.00, 95.00, 0.00, 190.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(60, 28, 'producto', 7, NULL, 'Base líquida tono natural', 1.00, 280.00, 0.00, 280.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(61, 28, 'producto', 9, NULL, 'Brocha facial profesional', 1.00, 175.00, 0.00, 175.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(62, 29, 'servicio', 13, 4, 'Lifting de pestañas', 1.00, 320.00, 0.00, 320.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(63, 29, 'servicio', 3, 3, 'Antiedad con colágeno', 1.00, 650.00, 0.00, 650.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(64, 30, 'servicio', 7, 9, 'Masaje descontracturante', 1.00, 480.00, 0.00, 480.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(65, 30, 'servicio', 9, 6, 'Manicura semipermanente', 1.00, 220.00, 0.00, 220.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(66, 31, 'producto', 1, NULL, 'Crema antiarrugas 50ml', 2.00, 320.00, 0.00, 640.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(67, 31, 'servicio', 6, 5, 'Masaje relajante 60 min', 1.00, 380.00, 0.00, 380.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(68, 32, 'producto', 6, NULL, 'Esmalte semipermanente rosa', 2.00, 95.00, 0.00, 190.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(69, 32, 'producto', 6, NULL, 'Esmalte semipermanente rosa', 2.00, 95.00, 0.00, 190.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(70, 33, 'producto', 3, NULL, 'Mascarilla de oro 24k', 2.00, 180.00, 0.00, 360.00, '2026-05-06 23:34:09', '2026-05-06 23:34:09');

-- Volcando estructura para tabla tvp_estetica_spa.venta_pagos
CREATE TABLE IF NOT EXISTS `venta_pagos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `venta_id` bigint unsigned NOT NULL,
  `metodo` enum('efectivo','tarjeta','transferencia','otro') COLLATE utf8mb4_unicode_ci NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `referencia` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `venta_pagos_venta_id_foreign` (`venta_id`),
  CONSTRAINT `venta_pagos_venta_id_foreign` FOREIGN KEY (`venta_id`) REFERENCES `ventas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla tvp_estetica_spa.venta_pagos: ~33 rows (aproximadamente)
DELETE FROM `venta_pagos`;
INSERT INTO `venta_pagos` (`id`, `venta_id`, `metodo`, `monto`, `referencia`, `created_at`, `updated_at`) VALUES
	(1, 1, 'transferencia', 130.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(2, 2, 'efectivo', 570.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(3, 3, 'tarjeta', 1260.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(4, 4, 'efectivo', 350.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(5, 5, 'tarjeta', 750.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(6, 6, 'transferencia', 560.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(7, 7, 'efectivo', 880.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(8, 8, 'tarjeta', 280.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(9, 9, 'tarjeta', 830.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(10, 10, 'efectivo', 1310.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(11, 11, 'efectivo', 990.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(12, 12, 'tarjeta', 1110.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(13, 13, 'tarjeta', 1300.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(14, 14, 'efectivo', 400.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(15, 15, 'transferencia', 280.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(16, 16, 'tarjeta', 950.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(17, 17, 'efectivo', 900.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(18, 18, 'transferencia', 1405.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(19, 19, 'tarjeta', 940.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(20, 20, 'transferencia', 760.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(21, 21, 'efectivo', 380.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(22, 22, 'efectivo', 470.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(23, 23, 'tarjeta', 550.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(24, 24, 'efectivo', 1410.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(25, 25, 'transferencia', 1005.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(26, 26, 'efectivo', 1440.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(27, 27, 'efectivo', 890.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(28, 28, 'tarjeta', 455.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(29, 29, 'tarjeta', 970.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(30, 30, 'transferencia', 700.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(31, 31, 'tarjeta', 1020.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(32, 32, 'tarjeta', 380.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09'),
	(33, 33, 'efectivo', 360.00, NULL, '2026-05-06 23:34:09', '2026-05-06 23:34:09');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
