-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: rfid_db
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `bank`
--

DROP TABLE IF EXISTS `bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank` (
  `id_bank` int NOT NULL AUTO_INCREMENT,
  `bank_name` varchar(20) NOT NULL,
  PRIMARY KEY (`id_bank`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bank`
--

LOCK TABLES `bank` WRITE;
/*!40000 ALTER TABLE `bank` DISABLE KEYS */;
/*!40000 ALTER TABLE `bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `car`
--

DROP TABLE IF EXISTS `car`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car` (
  `id_car` int NOT NULL AUTO_INCREMENT,
  `id_user` int NOT NULL,
  `carband` varchar(50) NOT NULL,
  `carmodel` varchar(50) NOT NULL,
  `car_number` varchar(50) NOT NULL,
  PRIMARY KEY (`id_car`),
  KEY `fk_car_user` (`id_user`),
  CONSTRAINT `fk_car_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car`
--

LOCK TABLES `car` WRITE;
/*!40000 ALTER TABLE `car` DISABLE KEYS */;
/*!40000 ALTER TABLE `car` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `check`
--

DROP TABLE IF EXISTS `check`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `check` (
  `id_check` int NOT NULL AUTO_INCREMENT,
  `id_confirm` int NOT NULL,
  PRIMARY KEY (`id_check`),
  KEY `fk_check_confirm` (`id_confirm`),
  CONSTRAINT `fk_check_confirm` FOREIGN KEY (`id_confirm`) REFERENCES `confirm` (`id_confirm`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `check`
--

LOCK TABLES `check` WRITE;
/*!40000 ALTER TABLE `check` DISABLE KEYS */;
/*!40000 ALTER TABLE `check` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `confirm`
--

DROP TABLE IF EXISTS `confirm`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `confirm` (
  `id_confirm` int NOT NULL AUTO_INCREMENT,
  `id_car` int NOT NULL,
  PRIMARY KEY (`id_confirm`),
  KEY `fk_confirm_car` (`id_car`),
  CONSTRAINT `fk_confirm_car` FOREIGN KEY (`id_car`) REFERENCES `car` (`id_car`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `confirm`
--

LOCK TABLES `confirm` WRITE;
/*!40000 ALTER TABLE `confirm` DISABLE KEYS */;
/*!40000 ALTER TABLE `confirm` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `connect_rfid to car`
--

DROP TABLE IF EXISTS `connect_rfid to car`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `connect_rfid to car` (
  `id_connect` int NOT NULL AUTO_INCREMENT,
  `id_car` int NOT NULL,
  `id_officer` int NOT NULL,
  `id_rfid` int NOT NULL,
  `date` datetime NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_connect`),
  KEY `fk_connect_rfid to car_officer` (`id_officer`),
  KEY `fk_connect_rfid to car_car` (`id_car`),
  KEY `fk_connect_rfid to car_rfid_device` (`id_rfid`),
  CONSTRAINT `fk_connect_rfid to car_car` FOREIGN KEY (`id_car`) REFERENCES `car` (`id_car`),
  CONSTRAINT `fk_connect_rfid to car_officer` FOREIGN KEY (`id_officer`) REFERENCES `officer` (`id_officer`),
  CONSTRAINT `fk_connect_rfid to car_rfid_device` FOREIGN KEY (`id_rfid`) REFERENCES `rfid_device` (`id_rfid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `connect_rfid to car`
--

LOCK TABLES `connect_rfid to car` WRITE;
/*!40000 ALTER TABLE `connect_rfid to car` DISABLE KEYS */;
/*!40000 ALTER TABLE `connect_rfid to car` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `delivery_rfid`
--

DROP TABLE IF EXISTS `delivery_rfid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery_rfid` (
  `id_deli` int NOT NULL AUTO_INCREMENT,
  `id_pay` int NOT NULL,
  `id_officer` int NOT NULL,
  `date` datetime NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_deli`),
  KEY `fk_delivery_rfid_paying` (`id_pay`),
  KEY `fk_delivery_rfid_officer` (`id_officer`),
  CONSTRAINT `fk_delivery_rfid_officer` FOREIGN KEY (`id_officer`) REFERENCES `officer` (`id_officer`),
  CONSTRAINT `fk_delivery_rfid_paying` FOREIGN KEY (`id_pay`) REFERENCES `payment_device` (`id_pay`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery_rfid`
--

LOCK TABLES `delivery_rfid` WRITE;
/*!40000 ALTER TABLE `delivery_rfid` DISABLE KEYS */;
/*!40000 ALTER TABLE `delivery_rfid` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expressway`
--

DROP TABLE IF EXISTS `expressway`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expressway` (
  `id_expressway` int NOT NULL AUTO_INCREMENT,
  `expressway_name` varchar(50) NOT NULL,
  `location` varchar(50) NOT NULL,
  PRIMARY KEY (`id_expressway`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expressway`
--

LOCK TABLES `expressway` WRITE;
/*!40000 ALTER TABLE `expressway` DISABLE KEYS */;
/*!40000 ALTER TABLE `expressway` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `link_bank`
--

DROP TABLE IF EXISTS `link_bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `link_bank` (
  `id_link_bank` int NOT NULL AUTO_INCREMENT,
  `id_user` int NOT NULL,
  `id_bank` int NOT NULL,
  PRIMARY KEY (`id_link_bank`),
  KEY `fk_link_bank_user` (`id_user`),
  KEY `fk_link_bank_bank` (`id_bank`),
  CONSTRAINT `fk_link_bank_bank` FOREIGN KEY (`id_bank`) REFERENCES `bank` (`id_bank`),
  CONSTRAINT `fk_link_bank_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `link_bank`
--

LOCK TABLES `link_bank` WRITE;
/*!40000 ALTER TABLE `link_bank` DISABLE KEYS */;
/*!40000 ALTER TABLE `link_bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `officer`
--

DROP TABLE IF EXISTS `officer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `officer` (
  `id_officer` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `tel` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `role` varchar(20) NOT NULL,
  PRIMARY KEY (`id_officer`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `officer`
--

LOCK TABLES `officer` WRITE;
/*!40000 ALTER TABLE `officer` DISABLE KEYS */;
/*!40000 ALTER TABLE `officer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_device`
--

DROP TABLE IF EXISTS `payment_device`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_device` (
  `id_pay` int NOT NULL AUTO_INCREMENT,
  `id_check` int NOT NULL,
  `date` datetime NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id_pay`),
  KEY `fk_paying_device_check` (`id_check`),
  CONSTRAINT `fk_paying_device_check` FOREIGN KEY (`id_check`) REFERENCES `check` (`id_check`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_device`
--

LOCK TABLES `payment_device` WRITE;
/*!40000 ALTER TABLE `payment_device` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_device` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rfid_device`
--

DROP TABLE IF EXISTS `rfid_device`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rfid_device` (
  `id_rfid` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id_rfid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rfid_device`
--

LOCK TABLES `rfid_device` WRITE;
/*!40000 ALTER TABLE `rfid_device` DISABLE KEYS */;
/*!40000 ALTER TABLE `rfid_device` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `toll`
--

DROP TABLE IF EXISTS `toll`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `toll` (
  `id_toll` int NOT NULL AUTO_INCREMENT,
  `id_expressway` int NOT NULL,
  `toll_name` varchar(50) NOT NULL,
  `location` varchar(50) NOT NULL,
  `fee` decimal(10,0) NOT NULL COMMENT 'อัตตราค่าบริการ',
  PRIMARY KEY (`id_toll`),
  KEY `fk_toll_express` (`id_expressway`),
  CONSTRAINT `fk_toll_express` FOREIGN KEY (`id_expressway`) REFERENCES `expressway` (`id_expressway`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `toll`
--

LOCK TABLES `toll` WRITE;
/*!40000 ALTER TABLE `toll` DISABLE KEYS */;
/*!40000 ALTER TABLE `toll` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `toll_transection`
--

DROP TABLE IF EXISTS `toll_transection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `toll_transection` (
  `id_toll_transection` int NOT NULL AUTO_INCREMENT,
  `id_wallet` int NOT NULL,
  `id_rfid` int NOT NULL,
  `id_toll` int NOT NULL,
  `date` datetime NOT NULL,
  `amount` decimal(10,0) NOT NULL,
  PRIMARY KEY (`id_toll_transection`),
  KEY `fk_toll_transection_rfid` (`id_rfid`),
  KEY `fk_toll_transection_toll` (`id_toll`),
  KEY `fk_toll_transection_wallet` (`id_wallet`),
  CONSTRAINT `fk_toll_transection_rfid` FOREIGN KEY (`id_rfid`) REFERENCES `rfid_device` (`id_rfid`),
  CONSTRAINT `fk_toll_transection_toll` FOREIGN KEY (`id_toll`) REFERENCES `toll` (`id_toll`),
  CONSTRAINT `fk_toll_transection_wallet` FOREIGN KEY (`id_wallet`) REFERENCES `wallet` (`id_wallet`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `toll_transection`
--

LOCK TABLES `toll_transection` WRITE;
/*!40000 ALTER TABLE `toll_transection` DISABLE KEYS */;
/*!40000 ALTER TABLE `toll_transection` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `name` varchar(25) NOT NULL,
  `nickname` varchar(25) NOT NULL,
  `tel` varchar(20) NOT NULL,
  `gmail` varchar(50) NOT NULL,
  `address` varchar(255) NOT NULL,
  PRIMARY KEY (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wallet`
--

DROP TABLE IF EXISTS `wallet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallet` (
  `id_wallet` int NOT NULL AUTO_INCREMENT,
  `balance` decimal(10,0) NOT NULL,
  `id_user` int NOT NULL,
  PRIMARY KEY (`id_wallet`),
  KEY `fk_wallet_user` (`id_user`),
  CONSTRAINT `fk_wallet_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallet`
--

LOCK TABLES `wallet` WRITE;
/*!40000 ALTER TABLE `wallet` DISABLE KEYS */;
/*!40000 ALTER TABLE `wallet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'rfid_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-10  7:10:17
