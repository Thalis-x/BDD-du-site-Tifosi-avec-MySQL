-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: tifosi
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
/*SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;*/
/*SET @@SESSION.SQL_LOG_BIN= 0;*/

--
-- GTID state at the beginning of the backup 
--

-- GTID de sauvegarde : 0ed99350-277e-11f1-8502-e8d8d138146e:1-78

--
-- Dumping data for table `achete`
--

LOCK TABLES `achete` WRITE;
/*!40000 ALTER TABLE `achete` DISABLE KEYS */;
INSERT INTO `achete` VALUES (1,1,'2026-03-01'),(3,1,'2026-03-02'),(2,2,'2026-03-02'),(5,2,'2026-03-12'),(1,3,'2026-03-05'),(5,3,'2026-03-15'),(3,4,'2026-03-10'),(4,5,'2026-03-08');
/*!40000 ALTER TABLE `achete` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `boisson`
--

LOCK TABLES `boisson` WRITE;
/*!40000 ALTER TABLE `boisson` DISABLE KEYS */;
INSERT INTO `boisson` VALUES (1,'Coca-cola zéro',1),(2,'Coca-cola original',1),(3,'Fanta citron',1),(4,'Fanta orange',1),(5,'Capri-sun',1),(6,'Pepsi',4),(7,'Pepsi Max Zéro',4),(8,'Lipton zéro citron',4),(9,'Lipton Peach',4),(10,'Monster energy ultra gold',3),(11,'Monster energy ultra blue',3),(12,'Eau de source',2);
/*!40000 ALTER TABLE `boisson` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` VALUES (1,'Alice Martin','alice.martin@email.com',75001),(2,'Bob Durand','bob.durand@email.com',69002),(3,'Clara Petit','clara.petit@email.com',13001),(4,'David Moreau','david.moreau@email.com',33000),(5,'Emma Leroy','emma.leroy@email.com',59000);
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `comprend`
--

LOCK TABLES `comprend` WRITE;
/*!40000 ALTER TABLE `comprend` DISABLE KEYS */;
INSERT INTO `comprend` VALUES (1,1,2),(1,3,20),(1,5,200),(1,7,40),(1,9,20),(1,13,80),(1,16,20),(1,18,50),(1,20,1),(1,25,50),(2,1,2),(2,5,200),(2,7,40),(2,9,20),(2,11,50),(2,16,20),(2,18,50),(2,20,1),(3,1,2),(3,5,200),(3,7,40),(3,9,20),(3,18,50),(3,20,1),(3,22,50),(4,6,200),(4,7,40),(4,9,20),(4,10,50),(4,15,20),(4,18,50),(4,20,1),(5,5,200),(5,7,80),(5,9,20),(5,12,80),(5,16,10),(5,17,10),(5,18,50),(5,20,1),(5,25,50),(6,2,40),(6,4,80),(6,5,200),(6,9,20),(6,16,20),(6,18,50),(6,19,2),(6,20,1),(6,25,50),(7,4,80),(7,5,200),(7,9,20),(7,16,20),(7,18,50),(7,20,1),(7,21,40),(7,25,50),(8,1,2),(8,3,20),(8,6,200),(8,7,40),(8,8,50),(8,9,20),(8,13,80),(8,14,50),(8,16,20),(8,18,50),(8,20,1),(8,21,80);
/*!40000 ALTER TABLE `comprend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `contient`
--

LOCK TABLES `contient` WRITE;
/*!40000 ALTER TABLE `contient` DISABLE KEYS */;
INSERT INTO `contient` VALUES (1,1),(1,2),(2,6),(4,7),(5,10),(3,12),(5,12);
/*!40000 ALTER TABLE `contient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `foccacia`
--

LOCK TABLES `foccacia` WRITE;
/*!40000 ALTER TABLE `foccacia` DISABLE KEYS */;
INSERT INTO `foccacia` VALUES (1,'Mozaccia',9.80),(2,'Gorgonzollaccia',10.80),(3,'Raclaccia',8.90),(4,'Emmentalaccia',9.80),(5,'Tradizione',8.90),(6,'Hawaienne',11.20),(7,'Américaine',10.80),(8,'Paysanne',12.80);
/*!40000 ALTER TABLE `foccacia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ingredient`
--

LOCK TABLES `ingredient` WRITE;
/*!40000 ALTER TABLE `ingredient` DISABLE KEYS */;
INSERT INTO `ingredient` VALUES (1,'Ail'),(2,'Ananas'),(3,'Artichaut'),(4,'Bacon'),(6,'Base crème'),(5,'Base Tomate'),(7,'Champignon'),(8,'Chevre'),(9,'Cresson'),(10,'Emmental'),(11,'Gorgonzola'),(12,'Jambon cuit'),(13,'Jambon fumé'),(25,'Mozarella'),(14,'Oeuf'),(15,'Oignon'),(16,'Olive noire'),(17,'Olive verte'),(18,'Parmesan'),(19,'Piment'),(20,'Poivre'),(21,'Pomme de terre'),(22,'Raclette'),(23,'Salami'),(24,'Tomate cerise');
/*!40000 ALTER TABLE `ingredient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `marque`
--

LOCK TABLES `marque` WRITE;
/*!40000 ALTER TABLE `marque` DISABLE KEYS */;
INSERT INTO `marque` VALUES (1,'Coca-cola'),(2,'Cristalline'),(3,'Monster'),(4,'Pepsico');
/*!40000 ALTER TABLE `marque` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'Menu Mozaccia',13.80,1),(2,'Menu Gorgonzollaccia',14.80,2),(3,'Menu Raclaccia',12.90,3),(4,'Menu Emmentalaccia',13.80,4),(5,'Menu Paysanne',16.80,8);
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;
/*SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;*/
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-26 11:29:29
