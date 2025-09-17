CREATE DATABASE  IF NOT EXISTS `employeecheck` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `employeecheck`;
-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: employeecheck
-- ------------------------------------------------------
-- Server version	8.0.36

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
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `aid` int NOT NULL AUTO_INCREMENT,
  `aemail` varchar(45) NOT NULL,
  `apwd` varchar(45) NOT NULL,
  PRIMARY KEY (`aid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'admin@gmail.com','123');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `timeoff_requests`
--

DROP TABLE IF EXISTS `timeoff_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `timeoff_requests` (
  `toid` int NOT NULL AUTO_INCREMENT,
  `toemail` varchar(45) NOT NULL,
  `todate` date NOT NULL,
  `tohours` int NOT NULL,
  `tostate` varchar(45) NOT NULL,
  PRIMARY KEY (`toid`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `timeoff_requests`
--

LOCK TABLES `timeoff_requests` WRITE;
/*!40000 ALTER TABLE `timeoff_requests` DISABLE KEYS */;
INSERT INTO `timeoff_requests` VALUES (46,'rv@gmail.com','2024-04-10',6,'Approved'),(47,'rv@gmail.com','2024-04-10',3,'Approved'),(48,'rv@gmail.com','2024-04-11',5,'Approved'),(49,'rv@gmail.com','2024-04-17',4,'Approved'),(50,'rv@gmail.com','2024-04-11',4,'approved'),(51,'rv@gmail.com','2024-04-05',5,'approved'),(52,'rv@gmail.com','2024-04-11',6,'approved'),(53,'mohammadaktham@gmail.com','2024-04-10',3,'approved'),(54,'mohammadaktham@gmail.com','2024-04-10',5,'approved'),(55,'mohammadaktham@gmail.com','2024-04-10',8,'approved'),(56,'mohammadaktham@gmail.com','2024-04-04',5,'approved'),(57,'mohammadaktham@gmail.com','2024-04-10',7,'approved'),(58,'mohammadaktham@gmail.com','2024-04-10',4,'approved'),(59,'test@test.com','2024-04-10',8,'approved');
/*!40000 ALTER TABLE `timeoff_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `uemail` varchar(45) NOT NULL,
  `upwd` varchar(45) NOT NULL,
  `check_in` datetime DEFAULT NULL,
  `check-out` datetime DEFAULT NULL,
  `work_hours` int DEFAULT NULL,
  `time_off_hours` int DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'rv@gmail.com','123','2024-04-10 12:26:00',NULL,1966,272),(2,'g@gmail.com','456',NULL,NULL,555,134),(5,'mohammadaktham@gmail.com','112233',NULL,NULL,13,11),(6,'test@test.com','test',NULL,NULL,6,8);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-09 17:32:15
