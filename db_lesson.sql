/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.19-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: db_lesson
-- ------------------------------------------------------
-- Server version	10.11.19-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES
(1,'営業','2026-12-15 07:14:48','2026-12-15 07:14:48'),
(2,'開発','2026-12-15 07:14:48','2026-12-15 07:14:48'),
(3,'経理','2026-12-15 07:14:48','2026-12-15 07:14:48'),
(4,'人事','2026-12-15 07:14:48','2026-12-15 07:14:48'),
(5,'情報システム','2026-12-15 07:14:48','2026-12-15 07:14:48');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `people`
--

DROP TABLE IF EXISTS `people`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `people` (
  `person_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `department_id` int(10) unsigned DEFAULT NULL,
  `age` tinyint(3) unsigned DEFAULT NULL,
  `gender` tinyint(4) DEFAULT NULL COMMENT '1が男、2が女',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`person_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `people`
--

LOCK TABLES `people` WRITE;
/*!40000 ALTER TABLE `people` DISABLE KEYS */;
INSERT INTO `people` VALUES
(1,'鈴木たかし','suzuki@gizumo.jp',1,20,1,'2026-12-14 02:39:39','2026-12-15 07:46:52'),
(2,'田中ゆうこ','tanaka@gizumo.jp',1,25,2,'2026-12-14 02:44:56','2026-12-15 07:46:52'),
(3,'福田だいすけ','fukuda@gizumo.jp',1,42,1,'2026-12-14 02:44:56','2026-12-15 07:46:52'),
(4,'豊島はなこ','toyoshima@gizumo.jp',2,34,2,'2026-12-14 02:44:56','2026-12-15 07:47:57'),
(6,'不思議沢みちこ',NULL,2,NULL,NULL,'2026-12-14 02:44:56','2026-12-15 07:47:57'),
(7,'高尾はやと','Takao@gizumo.jp',2,27,1,'2026-12-15 07:24:58','2026-12-15 07:47:57'),
(8,'山下えいく','Yamashita@gizumo.jp',2,26,1,'2026-12-15 07:24:58','2026-12-15 07:47:57'),
(9,'関てった','Seki@gizumo.jp',3,29,1,'2026-12-15 07:24:58','2026-12-15 07:49:01'),
(10,'沢村れい','Sawamura@gizumo.jp',4,29,1,'2026-12-15 07:24:58','2026-12-15 07:49:18'),
(11,'草川なおや','Kusakawa@gizumo.jp',5,28,1,'2026-12-15 07:24:58','2026-12-15 07:50:30');
/*!40000 ALTER TABLE `people` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `report_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `person_id` int(10) unsigned NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`report_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
INSERT INTO `reports` VALUES
(1,1,'おはようございます','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(2,1,'おはようございます','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(3,2,'ありがとうございます','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(4,2,'ありがとうございます','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(5,3,'こんにちは','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(6,3,'こんにちは','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(7,4,'こんばんは','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(8,4,'こんばんは','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(9,5,'お疲れ様です','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(10,5,'お疲れ様です','2026-12-15 05:47:26','2026-12-15 05:47:26'),
(11,1,'本日は出社し、業務を行いました。','2026-12-15 07:59:49','2026-12-15 07:59:49'),
(12,2,'本日はリモートにて、業務を行いました。','2026-12-15 07:59:49','2026-12-15 07:59:49'),
(13,3,'本日は営業先にて、業務を行いました。','2026-12-15 07:59:49','2026-12-15 07:59:49'),
(14,4,'本日は体調不良のため、お休みしました。','2026-12-15 07:59:49','2026-12-15 07:59:49'),
(15,6,'本日は出社後、早退いたしました。','2026-12-15 07:59:49','2026-12-15 07:59:49'),
(16,7,'本日は午後から出勤しました。','2026-12-15 07:59:49','2026-12-15 07:59:49'),
(17,8,'本日は午後からお休みをいただきました。','2026-12-15 07:59:49','2026-12-15 07:59:49'),
(18,9,'本日は午前休をいただきました。','2026-12-15 07:59:49','2026-12-15 07:59:49'),
(19,10,'本日は午後休をいただきました。','2026-12-15 07:59:49','2026-12-15 07:59:49'),
(20,11,'本日は夜勤にて業務を行いました。','2026-12-15 07:59:49','2026-12-15 07:59:49');
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-15 18:29:37
