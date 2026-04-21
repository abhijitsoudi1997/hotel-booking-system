-- MySQL dump 10.13  Distrib 8.0.45, for macos15 (x86_64)
--
-- Host: localhost    Database: hotel
-- ------------------------------------------------------
-- Server version	9.6.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '19a562fa-37f0-11f1-b8d3-c60ef29616ab:1-69';

--
-- Table structure for table `booking_reference`
--

DROP TABLE IF EXISTS `booking_reference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_reference` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKrungrlmxl0917k5nh97o8saox` (`reference_no`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_reference`
--

LOCK TABLES `booking_reference` WRITE;
/*!40000 ALTER TABLE `booking_reference` DISABLE KEYS */;
INSERT INTO `booking_reference` VALUES (1,'3V3HJ44Q1I'),(3,'U41JKW3LE2'),(2,'UBQK9VPGXK');
/*!40000 ALTER TABLE `booking_reference` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `booking_reference` varchar(255) DEFAULT NULL,
  `booking_status` enum('BOOKED','CANCELLED','CHECKED_IN','CHECKED_OUT') DEFAULT NULL,
  `check_in_date` date DEFAULT NULL,
  `check_out_date` date DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `payment_status` enum('COMPLETED','FAILED','PENDING','REFUNDED','REVERSED') DEFAULT NULL,
  `total_price` decimal(38,2) DEFAULT NULL,
  `amount` decimal(38,2) DEFAULT NULL,
  `failure_reason` varchar(255) DEFAULT NULL,
  `payment_date` datetime(6) DEFAULT NULL,
  `payment_gateway` enum('PAYPAL','PAYSTACK','STRIPE') DEFAULT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `room_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKrgoycol97o21kpjodw1qox4nc` (`room_id`),
  KEY `FKeyog2oic85xg7hsu2je2lx3s6` (`user_id`),
  CONSTRAINT `FKeyog2oic85xg7hsu2je2lx3s6` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKrgoycol97o21kpjodw1qox4nc` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1,'3V3HJ44Q1I','BOOKED','2026-04-20','2026-04-22','2026-04-18','PENDING',240.00,NULL,NULL,NULL,NULL,NULL,1,6),(2,'UBQK9VPGXK','BOOKED','2026-04-22','2026-04-25','2026-04-20','PENDING',1200.00,NULL,NULL,NULL,NULL,NULL,12,6),(3,'U41JKW3LE2','BOOKED','2026-04-20','2026-04-30','2026-04-20','COMPLETED',5000.00,NULL,NULL,NULL,NULL,NULL,9,6);
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `body` varchar(255) DEFAULT NULL,
  `booking_reference` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `recipient` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `type` enum('EMAIL','SMS','WHATSAPP') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,'Hello Bro, I am running email sending test',NULL,'2026-04-15 12:07:49.584924','abhijitsoudi@gmail.com','Hello Testing','EMAIL'),(2,'Your booking has been created successfully. \n Please proceed with your payment using the payment link below \nhttp://localhost:4200/payment/3V3HJ44Q1I/240.00','3V3HJ44Q1I','2026-04-18 13:39:26.240857','abhijitsoudi798@gmail.com','BOOKING CONFIRMATION','EMAIL'),(3,'Your booking has been created successfully. \n Please proceed with your payment using the payment link below \nhttp://localhost:4200/payment/UBQK9VPGXK/1200.00','UBQK9VPGXK','2026-04-20 13:41:13.570951','abhijitsoudi798@gmail.com','BOOKING CONFIRMATION','EMAIL'),(4,'Your booking has been created successfully. \n Please proceed with your payment using the payment link below \nhttp://localhost:4200/payment/U41JKW3LE2/5000.00','U41JKW3LE2','2026-04-20 13:56:46.816105','abhijitsoudi798@gmail.com','BOOKING CONFIRMATION','EMAIL');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `capacity` int DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `price_per_night` decimal(38,2) DEFAULT NULL,
  `room_number` int DEFAULT NULL,
  `type` enum('DOUBLE','SINGLE','SUIT','TRIPLE') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK7ljglxlj90ln3lbas4kl983m2` (`room_number`),
  CONSTRAINT `rooms_chk_1` CHECK ((`capacity` >= 1)),
  CONSTRAINT `rooms_chk_2` CHECK ((`room_number` >= 1))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,1,'A nice lovely room 101 updated','assets/rooms/e895031c-fd91-4ece-9cda-dcd2a2fd40fa_Single101.jpeg',120.00,101,'SINGLE'),(2,1,'A nice lovely room 102','assets/rooms/87ddc1cc-01bf-415c-b2e5-c4f2977bbaef_Single102.jpeg',120.00,102,'SINGLE'),(3,1,'A nice lovely room 103','assets/rooms/2ee4779b-4cec-4aa2-a1f2-e7f381c4af65_Single103.jpeg',120.00,103,'SINGLE'),(4,2,'A nice lovely room 201','assets/rooms/4b95329f-d159-487c-aaf7-fa985223a6ca_Double201.jpeg',250.00,201,'DOUBLE'),(5,2,'A nice lovely room 202','assets/rooms/b62bac0d-ae20-4357-8cd0-ea3a076e6875_Double202.jpeg',250.00,202,'DOUBLE'),(6,2,'A nice lovely room 203','assets/rooms/ac44c9ec-e16e-4ed7-bf73-3b8d9dffc70d_Double203.jpeg',250.00,203,'DOUBLE'),(7,2,'A nice lovely room 304 updated','assets/rooms/c717b55f-cda4-4caf-a19f-dbcae0296b13_Suit301.jpeg',500.00,301,'SUIT'),(8,2,'A nice lovely room 302','assets/rooms/30b36863-33d3-4508-83d2-536d2a9c86b3_Suit302.jpeg',500.00,302,'SUIT'),(9,2,'A nice lovely room 303','assets/rooms/65b97cc8-96bf-46f2-8013-7bacaa34e67e_Suit303.jpeg',500.00,303,'SUIT'),(10,3,'A nice lovely room 401','assets/rooms/1ac2e1ea-bdb9-4540-bd05-4b5ac9b4e2cd_Tripple401.jpeg',400.00,401,'TRIPLE'),(11,3,'A nice lovely room 402','assets/rooms/3d76f4d0-c80f-46cd-8632-87b0a033e3d4_Tripple402.jpeg',400.00,402,'TRIPLE'),(12,3,'A nice lovely room 403','assets/rooms/a9022f1a-1b2a-4ee3-84a7-935a835a5bbc_Tripple403.jpeg',400.00,403,'TRIPLE'),(14,1,'A beautiful Yellow Background room updated.','assets/rooms/5cffb3b2-126c-44d4-a0bb-4f8e881d349f_Single104.jpeg',110.00,104,'SINGLE');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `active` bit(1) NOT NULL,
  `created_at` date DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `role` enum('ADMIN','CUSTOMER') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,_binary '','2026-04-15','abhijitsoudi@gmail.com','Abhijit','Soudi','$2a$10$EYH87X5qkSsuqwfjwEC6oOXQubxufrgxO7de2RYSmoKzvV/pP4Khu','+919483901947','ADMIN'),(2,_binary '','2026-04-15','janhavisoudi798@gmail.com','Janhavi','Soudi','$2a$10$xetXGzY12WRNcvFIbTSxHO3dsxPlhurR1fDKaeXeOOVBuGGx5dHkO','+919035509539','CUSTOMER'),(4,_binary '','2026-04-17','dummy@gmail.com','dummyFirstName','dummyLastName','$2a$10$Xh/QFaxL8KYKuO2ZEsrmO.b4vK9o.2UpvkI./CmWpHRYvG.IUvAsa','9483901947','CUSTOMER'),(6,_binary '','2026-04-18','abhijitsoudi798@gmail.com','Abhishek','Soudi','$2a$10$vM.kGzIBwAa4VTF8sHant.xnMGxqZc.AtLM/p5maq6YbF5l7/txie','9448391919','CUSTOMER'),(7,_binary '','2026-04-21','admin@gmail.com','Admin','test','$2a$10$EG5trWPMgsJSljWDG.iwB.nMV3iTS5KhDNzVykMiOdAX1VvQLAxc.','1272873872','ADMIN');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-21 13:18:04
