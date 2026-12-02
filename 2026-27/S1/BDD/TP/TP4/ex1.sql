-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: jeuvideo
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `guildes`
--

DROP TABLE IF EXISTS `guildes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guildes` (
  `guilde` varchar(255) NOT NULL,
  `classement` int(11) DEFAULT NULL,
  `reputation` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`guilde`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`classement` >= 1),
  CONSTRAINT `CONSTRAINT_2` CHECK (`reputation` = 'Pacifique' | `reputation` = 'Neutre' | `reputation` = 'Hostile'),
  CONSTRAINT `CONSTRAINT_3` CHECK (`reputation` = 'Pacifique' | `reputation` = 'Neutre' | `reputation` = 'Hostile'),
  CONSTRAINT `CONSTRAINT_4` CHECK (`reputation` = 'Pacifique' or `reputation` = 'Neutre' or `reputation` = 'Hostile')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guildes`
--

LOCK TABLES `guildes` WRITE;
/*!40000 ALTER TABLE `guildes` DISABLE KEYS */;
INSERT INTO `guildes` VALUES ('Guilde BUT',1,'Neutre','informatitien');
/*!40000 ALTER TABLE `guildes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `joueurs`
--

DROP TABLE IF EXISTS `joueurs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `joueurs` (
  `Pseudo` varchar(255) NOT NULL,
  `ip` varchar(16) DEFAULT NULL,
  `dateInscription` date DEFAULT NULL,
  `argent` int(11) DEFAULT NULL,
  `guilde` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Pseudo`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`argent` > 0),
  CONSTRAINT `CONSTRAINT_2` CHECK (`argent` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `joueurs`
--

LOCK TABLES `joueurs` WRITE;
/*!40000 ALTER TABLE `joueurs` DISABLE KEYS */;
INSERT INTO `joueurs` VALUES ('Nathan','193.52.244.30','2026-08-22',200,'Guilde BUT'),('Thatoryl','195.86.32.45','2025-05-10',1,'Guilde BUT');
/*!40000 ALTER TABLE `joueurs` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 15:09:15
