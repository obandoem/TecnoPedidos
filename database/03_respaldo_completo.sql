CREATE DATABASE  IF NOT EXISTS `tecnopedidos` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `tecnopedidos`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: tecnopedidos
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id_categoria` bigint NOT NULL AUTO_INCREMENT,
  `id_empresa` bigint NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_categoria`),
  UNIQUE KEY `uk_categoria_empresa_nombre` (`id_empresa`,`nombre`),
  CONSTRAINT `fk_categoria_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,1,'Periféricos','Teclados, mouse, audífonos y accesorios de entrada',1),(2,1,'Monitores','Pantallas y monitores para escritorio',1),(3,1,'Almacenamiento','Discos SSD, HDD y memorias USB',1),(4,1,'Componentes','Memorias RAM, fuentes de poder y repuestos internos',1),(5,1,'Cables y adaptadores','Cables de video, USB y adaptadores',1),(6,2,'Repuestos de laptop','Baterías, cargadores y pantallas',1);
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` bigint NOT NULL AUTO_INCREMENT,
  `id_empresa` bigint NOT NULL,
  `identificacion` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correo` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `uk_cliente_empresa_identificacion` (`id_empresa`,`identificacion`),
  CONSTRAINT `fk_cliente_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,1,'1-1111-1111','Laura Jiménez','laura.jimenez@correo.cr','8888-1111',0),(2,1,'2-2222-2222','Oficina Contable Ruiz','compras@contableruiz.cr','2233-4455',1),(3,1,'3-3333-3333','Diego Mora',NULL,'8777-3333',1),(4,2,'4-4444-4444','Cliente de otra empresa',NULL,NULL,1);
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id_detalle` bigint NOT NULL AUTO_INCREMENT,
  `id_pedido` bigint NOT NULL,
  `id_producto` bigint NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `fk_detalle_pedido` (`id_pedido`),
  KEY `fk_detalle_producto` (`id_producto`),
  CONSTRAINT `fk_detalle_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `fk_detalle_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  CONSTRAINT `ck_detalle_cantidad` CHECK ((`cantidad` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (1,1,1,1,24500.00,24500.00),(2,2,7,1,3500.00,3500.00),(3,3,1,1,24500.00,24500.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empresa`
--

DROP TABLE IF EXISTS `empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa` (
  `id_empresa` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_empresa`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresa`
--

LOCK TABLES `empresa` WRITE;
/*!40000 ALTER TABLE `empresa` DISABLE KEYS */;
INSERT INTO `empresa` VALUES (1,'TecnoPlus S.A.','2222-0002','contacto@tecnoplus.cr',1),(2,'CompuRepuestos del Sur','2771-0002','info@compurepuestos.cr',1);
/*!40000 ALTER TABLE `empresa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimiento_inventario`
--

DROP TABLE IF EXISTS `movimiento_inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimiento_inventario` (
  `id_movimiento` bigint NOT NULL AUTO_INCREMENT,
  `id_empresa` bigint NOT NULL,
  `id_producto` bigint NOT NULL,
  `id_usuario` bigint DEFAULT NULL,
  `id_pedido` bigint DEFAULT NULL,
  `tipo` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int NOT NULL,
  `stock_anterior` int NOT NULL,
  `stock_resultante` int NOT NULL,
  `motivo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` datetime NOT NULL,
  PRIMARY KEY (`id_movimiento`),
  KEY `fk_movimiento_empresa` (`id_empresa`),
  KEY `fk_movimiento_producto` (`id_producto`),
  KEY `fk_movimiento_usuario` (`id_usuario`),
  KEY `fk_movimiento_pedido` (`id_pedido`),
  CONSTRAINT `fk_movimiento_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`),
  CONSTRAINT `fk_movimiento_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `fk_movimiento_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  CONSTRAINT `fk_movimiento_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimiento_inventario`
--

LOCK TABLES `movimiento_inventario` WRITE;
/*!40000 ALTER TABLE `movimiento_inventario` DISABLE KEYS */;
INSERT INTO `movimiento_inventario` VALUES (1,1,1,1,NULL,'ENTRADA',12,0,12,'Inventario inicial','2026-11-24 07:12:04'),(2,1,2,1,NULL,'ENTRADA',3,0,3,'Inventario inicial','2026-11-24 07:12:04'),(3,1,3,1,NULL,'ENTRADA',4,0,4,'Inventario inicial','2026-11-24 07:12:04'),(4,1,5,1,NULL,'ENTRADA',6,0,6,'Inventario inicial','2026-11-24 07:12:04'),(5,1,6,1,NULL,'ENTRADA',8,0,8,'Inventario inicial','2026-11-24 07:12:04'),(6,1,7,1,NULL,'ENTRADA',25,0,25,'Inventario inicial','2026-11-24 07:12:04'),(7,1,8,1,NULL,'ENTRADA',2,0,2,'Inventario inicial','2026-11-24 07:12:04'),(8,1,9,1,NULL,'ENTRADA',15,0,15,'Inventario inicial','2026-11-24 07:12:04'),(9,1,10,1,NULL,'ENTRADA',7,0,7,'Inventario inicial','2026-11-24 07:12:04'),(10,2,11,5,NULL,'ENTRADA',5,0,5,'Inventario inicial','2026-11-24 07:12:04'),(11,1,1,1,1,'SALIDA_PEDIDO',1,12,11,'Pedido PED-0001','2026-11-25 05:08:27'),(12,1,7,1,2,'SALIDA_PEDIDO',1,25,24,'Pedido PED-0002','2026-12-11 11:05:49'),(13,1,1,1,3,'SALIDA_PEDIDO',1,11,10,'Pedido PED-0003','2026-12-11 11:06:18');
/*!40000 ALTER TABLE `movimiento_inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` bigint NOT NULL AUTO_INCREMENT,
  `id_empresa` bigint NOT NULL,
  `id_cliente` bigint NOT NULL,
  `id_vendedor` bigint DEFAULT NULL,
  `id_tecnico` bigint DEFAULT NULL,
  `requiere_asistencia` tinyint(1) NOT NULL DEFAULT '0',
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total` decimal(12,2) NOT NULL DEFAULT '0.00',
  `fecha_creacion` datetime NOT NULL,
  `codigo_seguimiento` varchar(12) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  UNIQUE KEY `uk_pedido_codigo_seguimiento` (`codigo_seguimiento`),
  KEY `fk_pedido_empresa` (`id_empresa`),
  KEY `fk_pedido_cliente` (`id_cliente`),
  KEY `fk_pedido_vendedor` (`id_vendedor`),
  KEY `fk_pedido_tecnico` (`id_tecnico`),
  CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `fk_pedido_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`),
  CONSTRAINT `fk_pedido_tecnico` FOREIGN KEY (`id_tecnico`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `fk_pedido_vendedor` FOREIGN KEY (`id_vendedor`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,1,3,1,NULL,0,'LISTO',24500.00,'2026-11-25 05:08:27','TP-UZR3J7'),(2,1,2,1,NULL,0,'PENDIENTE',3500.00,'2026-12-11 11:05:49','TP-FSU5ZG'),(3,1,3,1,NULL,0,'PENDIENTE',24500.00,'2026-12-11 11:06:18','TP-J7DWSG');
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id_producto` bigint NOT NULL AUTO_INCREMENT,
  `id_empresa` bigint NOT NULL,
  `codigo` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `stock_minimo` int NOT NULL,
  `id_categoria` bigint NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `imagen_path` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_producto`),
  UNIQUE KEY `uk_producto_empresa_codigo` (`id_empresa`,`codigo`),
  KEY `fk_producto_categoria` (`id_categoria`),
  CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`) ON DELETE RESTRICT,
  CONSTRAINT `fk_producto_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`),
  CONSTRAINT `ck_producto_stock` CHECK ((`stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,1,'TEC-001','Teclado mecánico RGB','Switches rojos, distribución en español',24500.00,10,5,1,1,NULL,2),(2,1,'MOU-001','Mouse inalámbrico','Receptor USB, 1600 DPI',9500.00,3,5,1,1,NULL,0),(3,1,'MON-001','Monitor 24\" Full HD','Panel IPS, 75 Hz, HDMI',89900.00,4,3,2,1,NULL,0),(4,1,'SSD-001','SSD NVMe 1 TB','PCIe 4.0, lectura 5000 MB/s',52000.00,0,4,3,1,NULL,0),(5,1,'RAM-001','Memoria RAM DDR4 16 GB','3200 MHz, para escritorio',31500.00,6,6,4,1,NULL,0),(6,1,'FUE-001','Fuente de poder 650 W','Certificación 80+ Bronze',45000.00,8,3,4,1,NULL,0),(7,1,'CAB-001','Cable HDMI 2 m','HDMI 2.0, 4K',3500.00,24,10,5,1,NULL,1),(8,1,'ADP-001','Adaptador USB-C a HDMI','Compatible con laptops y tablets',12900.00,2,4,5,1,NULL,0),(9,1,'PAS-001','Pasta térmica 4 g','Para procesadores de escritorio y laptop',4900.00,15,5,4,1,NULL,0),(10,1,'AUD-001','Audífonos con micrófono','Conector 3.5 mm y USB',18900.00,7,3,1,1,NULL,0),(11,2,'BAT-001','Batería para laptop','Compatible con varios modelos',38000.00,5,2,6,1,NULL,0);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `id_rol` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `uk_rol_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'ADMIN'),(3,'TECNICO'),(2,'VENDEDOR');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seguimiento_pedido`
--

DROP TABLE IF EXISTS `seguimiento_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguimiento_pedido` (
  `id_seguimiento` bigint NOT NULL AUTO_INCREMENT,
  `id_pedido` bigint NOT NULL,
  `id_usuario` bigint DEFAULT NULL,
  `estado_anterior` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_nuevo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `comentario_publico` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacion_interna` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` datetime NOT NULL,
  PRIMARY KEY (`id_seguimiento`),
  KEY `fk_seguimiento_pedido` (`id_pedido`),
  KEY `fk_seguimiento_usuario` (`id_usuario`),
  CONSTRAINT `fk_seguimiento_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `fk_seguimiento_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguimiento_pedido`
--

LOCK TABLES `seguimiento_pedido` WRITE;
/*!40000 ALTER TABLE `seguimiento_pedido` DISABLE KEYS */;
INSERT INTO `seguimiento_pedido` VALUES (1,1,1,NULL,'PENDIENTE','Pedido registrado',NULL,'2026-11-25 05:08:27'),(2,1,1,'PENDIENTE','LISTO','Su pedido está listo para entregar',NULL,'2026-11-25 20:48:34'),(3,2,1,NULL,'PENDIENTE','Pedido registrado',NULL,'2026-12-11 11:05:49'),(4,3,1,NULL,'PENDIENTE','Pedido registrado',NULL,'2026-12-11 11:06:18');
/*!40000 ALTER TABLE `seguimiento_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` bigint NOT NULL AUTO_INCREMENT,
  `id_empresa` bigint NOT NULL,
  `id_rol` bigint NOT NULL,
  `nombre` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correo` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `uk_usuario_correo` (`correo`),
  KEY `fk_usuario_empresa` (`id_empresa`),
  KEY `fk_usuario_rol` (`id_rol`),
  CONSTRAINT `fk_usuario_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`),
  CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,1,1,'María Rodríguez','admin@tecnoplus.cr','{bcrypt}$2a$10$cgknfGOYkgR20oyKxJbL9e801URvX1NcBxIiOlvQ/UG7.Jlu8DwMG',1),(2,1,2,'Victor Vendedor','vendedor@tecnoplus.cr','{bcrypt}$2a$10$cgknfGOYkgR20oyKxJbL9e801URvX1NcBxIiOlvQ/UG7.Jlu8DwMG',1),(3,1,3,'Tania Tecnica','tecnico@tecnoplus.cr','{bcrypt}$2a$10$cgknfGOYkgR20oyKxJbL9e801URvX1NcBxIiOlvQ/UG7.Jlu8DwMG',1),(4,1,3,'Tomas Tecnico','tecnico2@tecnoplus.cr','{bcrypt}$2a$10$cgknfGOYkgR20oyKxJbL9e801URvX1NcBxIiOlvQ/UG7.Jlu8DwMG',1),(5,2,1,'Admin CompuRepuestos','admin@compurepuestos.cr','{bcrypt}$2a$10$cgknfGOYkgR20oyKxJbL9e801URvX1NcBxIiOlvQ/UG7.Jlu8DwMG',1),(6,1,2,'Prueba vendedor','prueba@tecnoplus.cr','{bcrypt}$2a$10$uNQmyNBAEudykf32GPN6M.d/ajqqNd1C2xRapGiJ1/1ung9V4Rb1O',0);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 12:31:09
