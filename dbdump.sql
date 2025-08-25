-- MySQL dump 10.13  Distrib 8.1.0, for macos13 (arm64)
--
-- Host: localhost    Database: user
-- ------------------------------------------------------
-- Server version	8.1.0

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
-- Table structure for table `BoxPrices`
--

DROP TABLE IF EXISTS `BoxPrices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BoxPrices` (
  `box_size` int NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`box_size`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BoxPrices`
--

LOCK TABLES `BoxPrices` WRITE;
/*!40000 ALTER TABLE `BoxPrices` DISABLE KEYS */;
INSERT INTO `BoxPrices` VALUES (1,3000.00),(2,3500.00),(3,4000.00),(4,4500.00),(5,5000.00),(6,5500.00),(7,6000.00);
/*!40000 ALTER TABLE `BoxPrices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PaymentHistory`
--

DROP TABLE IF EXISTS `PaymentHistory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PaymentHistory` (
  `orderID` int unsigned NOT NULL AUTO_INCREMENT,
  `paymentMethod` varchar(255) DEFAULT NULL,
  `amount` decimal(10,0) DEFAULT NULL,
  `date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderID`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PaymentHistory`
--

LOCK TABLES `PaymentHistory` WRITE;
/*!40000 ALTER TABLE `PaymentHistory` DISABLE KEYS */;

/*!40000 ALTER TABLE `PaymentHistory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_bbs`
--

DROP TABLE IF EXISTS `user_bbs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_bbs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bbs_id` int DEFAULT NULL,
  `bbs_title` varchar(200) DEFAULT NULL,
  `bbs_userId` varchar(45) DEFAULT NULL,
  `bbs_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `bbs_content` varchar(200) DEFAULT NULL,
  `is_private` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_bbs`
--

LOCK TABLES `user_bbs` WRITE;
/*!40000 ALTER TABLE `user_bbs` DISABLE KEYS */;
INSERT INTO `user_bbs` VALUES (1,1,'배송 지연에 대한 궁금증','melody','2020-11-09 23:19:03','안녕하세요, HyperJump Express 고객센터 담당자 여러분. 주문한 제품의 배송이 어떤 이유 때문에 예정일을 넘기고 있는지 궁금합니다. 상황에 대한 자세한 안내를 부탁드리며, 빠른 답변 기대하고 있겠습니다. 감사합니다.',0),(2,2,'분실된 택배물 처리에 대한 안내 요청드립니다.','bob','2021-07-15 16:19:45','안녕하세요. 주문한 상품이 분실되어 걱정되고 있습니다. 분실에 대한 조치 및 보상에 대한 안내를 얻을 수 있을까요? 신속한 답변 부탁드립니다. 감사합니다.',0),(3,3,'택배 운송 중 상품 파손에 대한 안내 필요','alice','2021-09-20 08:20:35','안녕하세요, HyperJump Express 고객센터 담당자님. 방금 받은 상품이 운송 중에 파손되었다는 알림을 받았습니다. 어떻게 처리해야 하는지에 대한 상세한 안내를 부탁드립니다. 빠른 회신 기대하겠습니다. 감사합니다.',0),(4,4,'배송 실패, 주소 수정 및 재배송에 대한 도움이 필요합니다.','plass','2022-03-28 23:02:08','방금 배송 실패 안내를 받았습니다. 주소 수정 및 재배송에 대해 어떻게 진행해야 하는지 자세한 안내 부탁드립니다. 감사합니다.',0),(5,5,'배송 예정 시간 변경 가능 여부 문의','csdc','2023-02-05 11:33:15','주문한 상품의 배송 예정 시간이 제 스케줄과 맞지 않아 변경을 고려 중입니다. 변경이 가능한지 여부와 그에 따른 절차에 대한 안내를 부탁드립니다. 감사합니다.',0);
/*!40000 ALTER TABLE `user_bbs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_bbs2`
--

DROP TABLE IF EXISTS `user_bbs2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_bbs2` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bbs_id` int DEFAULT NULL,
  `bbs_title` varchar(200) DEFAULT NULL,
  `bbs_userId` varchar(45) DEFAULT NULL,
  `bbs_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `bbs_content` varchar(200) DEFAULT NULL,
  `bbs_available` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_bbs2`
--

LOCK TABLES `user_bbs2` WRITE;
/*!40000 ALTER TABLE `user_bbs2` DISABLE KEYS */;
INSERT INTO `user_bbs2` VALUES (9,6,'test','alice','2022-09-20 21:50:19','test',1);
/*!40000 ALTER TABLE `user_bbs2` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_bbs_file`
--

DROP TABLE IF EXISTS `user_bbs_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_bbs_file` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bbs_id` int DEFAULT NULL,
  `filename` varchar(45) DEFAULT NULL,
  `filerealname` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_bbs_file`
--

LOCK TABLES `user_bbs_file` WRITE;
/*!40000 ALTER TABLE `user_bbs_file` DISABLE KEYS */;
INSERT INTO `user_bbs_file` VALUES (1,2,'empty.jpg','empty.jpg'),(2,3,'broken.jpg','broken.jpg');
/*!40000 ALTER TABLE `user_bbs_file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_tb`
--

DROP TABLE IF EXISTS `user_tb`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_tb` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(100) DEFAULT NULL,
  `user_password` varchar(100) DEFAULT NULL,
  `user_name` varchar(45) DEFAULT NULL,
  `user_gender` varchar(45) DEFAULT NULL,
  `user_email` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_tb`
--

LOCK TABLES `user_tb` WRITE;
/*!40000 ALTER TABLE `user_tb` DISABLE KEYS */;
INSERT INTO `user_tb` VALUES (1,'admin','1234','admin','여자','admin@hyperjump.com'),(2,'alice','1234','alice','여자','alice@hyperjump.com'),(3,'bob','1234','bob','남자','bob@hyperjump.com'),(4,'melody','1234','melody','남자','melody@hyperjump.com'),(5,'plass','3343','plass','남자','plass@hyperjump.com'),(6,'csdc','3343','csdc','남자','csdc@hyperjump.com');
/*!40000 ALTER TABLE `user_tb` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-09-19 18:03:20
