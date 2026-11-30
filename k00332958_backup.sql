CREATE DATABASE  IF NOT EXISTS `k00332958_homefix` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `k00332958_homefix`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: k00332958_homefix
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
-- Table structure for table `administrator`
--

DROP TABLE IF EXISTS `administrator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `administrator` (
  `emailaddress` varchar(45) NOT NULL,
  `password` varchar(64) NOT NULL,
  `firstname` varchar(45) NOT NULL,
  `surname` varchar(45) NOT NULL,
  `address` varchar(60) NOT NULL,
  `phonenumber` varchar(45) NOT NULL,
  `datehired` date NOT NULL,
  PRIMARY KEY (`emailaddress`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `administrator`
--

LOCK TABLES `administrator` WRITE;
/*!40000 ALTER TABLE `administrator` DISABLE KEYS */;
INSERT INTO `administrator` VALUES ('ian.treacy@homefix.ie','1a578c3b1db0d94794b80b750849fcf65c61c8d20fcb36d79448db98aff20baf','Ian','Treacy','14 Church Road, Cashel','0871110004','2023-01-23'),('maria.cronin@homefix.ie','5749bde38de2917f8eb15aebfb601fd1f322adbcd9a8610f0954a4be0caa86b9','Maria','Cronin','9 Kickham Street, Thurles','0871110003','2021-09-01'),('orla.daly@homefix.ie','12c1ed6caae3c32f9a9df87d260e1f86d14974fb63203e7ee1b9b350839c0650','Orla','Daly','5 Gladstone Street, Clonmel','0871110001','2019-03-04'),('peter.hayes@homefix.ie','539c9a6fbe48c1e7d0e620cbe38e01e4dd749f76b221253c8bd1e95b337d1e21','Peter','Hayes','22 Davis Road, Clonmel','0871110002','2020-06-15');
/*!40000 ALTER TABLE `administrator` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `appointmentID` int NOT NULL,
  `appointmentDate` date NOT NULL,
  `description` varchar(270) NOT NULL,
  `customer_emailaddress` varchar(45) NOT NULL,
  `technicianID` int NOT NULL,
  `servicetypeID` int NOT NULL,
  `servicelocationID` int NOT NULL,
  PRIMARY KEY (`appointmentID`),
  UNIQUE KEY `unique_tech_date` (`technicianID`,`appointmentDate`),
  KEY `fk_appointment_customer1_idx` (`customer_emailaddress`),
  KEY `fk_appointment_technician1_idx` (`technicianID`),
  KEY `fk_appointment_servicetype1_idx` (`servicetypeID`),
  KEY `fk_appointment_servicelocation1_idx` (`servicelocationID`),
  CONSTRAINT `fk_appointment_customer1` FOREIGN KEY (`customer_emailaddress`) REFERENCES `customer` (`emailaddress`),
  CONSTRAINT `fk_appointment_servicelocation1` FOREIGN KEY (`servicelocationID`) REFERENCES `service_location` (`servicelocationID`),
  CONSTRAINT `fk_appointment_servicetype1` FOREIGN KEY (`servicetypeID`) REFERENCES `service_type` (`servicetypeID`),
  CONSTRAINT `fk_appointment_technician1` FOREIGN KEY (`technicianID`) REFERENCES `technician` (`technicianID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO `appointment` VALUES (1,'2026-09-14','Leaking kitchen tap','sarah.mahony@email.ie',1,1,1),(2,'2026-09-21','Fix sticking back door and hinges','david.kelly@email.ie',3,4,2),(3,'2026-09-28','Faulty socket in hallway','emma.walsh@email.ie',2,2,1),(4,'2026-10-02','Radiator not heating upstairs','james.ryan@email.ie',4,3,1),(5,'2026-10-05','Blocked bathroom sink','laura.brennan@email.ie',6,1,5),(6,'2026-10-09','Replace light fittings in kitchen','michael.doyle@email.ie',5,2,6),(7,'2026-10-12','Annual boiler service','grace.byrne@email.ie',7,3,3),(8,'2026-10-16','Burst pipe under sink','conor.nolan@email.ie',9,1,7),(9,'2026-10-19','Assemble fitted wardrobe','aisling.hayes@email.ie',8,4,1),(10,'2026-10-23','Fuse board tripping','brian.cullen@email.ie',10,2,7),(11,'2026-10-26','Install new thermostat','orla.fitzpatrick@email.ie',11,3,8),(12,'2026-10-30','Repair garden gate','kevin.moran@email.ie',12,4,8),(13,'2026-11-02','Heating pump making noise','rachel.quinn@email.ie',1,3,2),(14,'2026-11-05','Fit new toilet cistern','darren.lawlor@email.ie',3,1,4),(15,'2026-11-09','Outdoor security light install','niamh.power@email.ie',2,2,3),(16,'2026-11-12','Rewire spare bedroom sockets','paul.sheehan@email.ie',7,2,2),(17,'2026-11-16','Hang shelves and mirrors','katie.dunne@email.ie',9,4,6),(18,'2026-11-18','Dripping shower head','eoin.maher@email.ie',6,1,1),(19,'2026-11-20','Bleed radiators and check pressure','lisa.gleeson@email.ie',4,3,5),(20,'2026-11-23','Repair kitchen cabinet doors','stephen.ahern@email.ie',8,4,5),(21,'2026-11-30','Replace damaged skirting boards','fiona.clancy@email.ie',5,4,4),(22,'2026-12-02','Washing machine hose replacement','adam.burke@email.ie',1,1,1),(23,'2026-12-04','Install outside tap','claire.hogan@email.ie',11,1,7),(24,'2026-12-08','Smoke alarm installation','mark.tobin@email.ie',2,2,1),(25,'2026-12-10','Boiler service before winter','jenny.carroll@email.ie',7,3,3),(26,'2026-12-15','Unblock downstairs toilet','ronan.slattery@email.ie',6,1,1),(27,'2026-12-17','Replace faulty extractor fan','megan.corbett@email.ie',12,2,6),(28,'2026-12-21','Fix loose floorboards in hall','tadhg.bourke@email.ie',3,4,2),(29,'2027-01-06','Add extra sockets in home office','ellen.phelan@email.ie',10,2,6),(30,'2027-01-13','Replace kitchen mixer tap','colm.dwyer@email.ie',9,1,7),(31,'2026-12-03','Dripping bath tap','emma.walsh@email.ie',1,1,1);
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `emailaddress` varchar(45) NOT NULL,
  `password` varchar(64) NOT NULL,
  `firstname` varchar(45) NOT NULL,
  `surname` varchar(45) NOT NULL,
  `address` varchar(60) NOT NULL,
  `phonenumber` varchar(45) DEFAULT NULL,
  `DOB` date DEFAULT NULL,
  PRIMARY KEY (`emailaddress`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES ('adam.burke@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Adam','Burke','21 Western Road, Clonmel','0861200022','1999-08-11'),('aisling.hayes@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Aisling','Hayes','41 Oakfield, Clonmel','0861200009','1996-03-12'),('brian.cullen@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Brian','Cullen','2 Emmet Place, Nenagh','0861200010','1981-08-19'),('claire.hogan@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Claire','Hogan','4 Kenyon Street, Nenagh','0861200023','1982-01-15'),('colm.dwyer@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Colm','Dwyer','16 Hospital Street, Nenagh','0861200030','1976-04-07'),('conor.nolan@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Conor','Nolan','19 Banba Square, Nenagh','0861200008','1983-12-03'),('darren.lawlor@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Darren','Lawlor','5 Church Street, Tipperary Town','0861200014','1986-07-08'),('david.kelly@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','David','Kelly','4 Main Street, Cashel','0861200002','1979-07-30'),('ellen.phelan@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Ellen','Phelan','3 Pearse Street, Nenagh','0861200029','1985-09-26'),('emma.walsh@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Emma','Walsh','27 Elm Park, Clonmel','0861200003','1992-11-05'),('eoin.maher@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Eoin','Maher','13 Wolfe Tone Street, Clonmel','0861200018','1984-09-09'),('fiona.clancy@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Fiona','Clancy','17 Excel Heights, Tipperary Town','0861200021','1987-03-23'),('grace.byrne@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Grace','Byrne','6 Main Street, Carrick-on-Suir','0861200007','1994-06-28'),('helen.cahill@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Helen','Cahill','5 River Road, Clonmel','0861200099',NULL),('james.ryan@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','James','Ryan','8 Barrack Street, Clonmel','0861200004','1985-04-22'),('jenny.carroll@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Jenny','Carroll','36 Lisheen Park, Carrick-on-Suir','0861200025','1997-10-04'),('katie.dunne@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Katie','Dunne','24 Friar Street, Thurles','0861200017','1998-02-27'),('kevin.moran@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Kevin','Moran','7 Liberty Square, Thurles','0861200012','1977-10-14'),('laura.brennan@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Laura','Brennan','3 Castle View, Cahir','0861200005','1990-09-17'),('lisa.gleeson@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Lisa','Gleeson','6 Abbey Road, Cahir','0861200019','1995-11-16'),('mark.tobin@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Mark','Tobin','10 Mary Street, Clonmel','0861200024','1978-05-29'),('megan.corbett@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Megan','Corbett','25 Mitchel Street, Thurles','0861200027','2000-07-21'),('michael.doyle@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Michael','Doyle','15 Slievenamon Road, Thurles','0861200006','1975-01-09'),('niamh.power@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Niamh','Power','18 Dillon Street, Carrick-on-Suir','0861200015','1991-04-02'),('orla.fitzpatrick@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Orla','Fitzpatrick','11 Castle Street, Roscrea','0861200011','1989-05-25'),('paul.sheehan@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Paul','Sheehan','9 Convent Road, Cashel','0861200016','1972-12-20'),('rachel.quinn@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Rachel','Quinn','33 Rock View, Cashel','0861200013','1993-01-31'),('ronan.slattery@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Ronan','Slattery','8 Dublin Road, Clonmel','0861200026','1974-02-18'),('sarah.mahony@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Sarah','Mahony','12 Mill Road, Clonmel','0861200001','1988-02-14'),('stephen.ahern@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Stephen','Ahern','30 Bridge Street, Cahir','0861200020','1980-06-06'),('tadhg.bourke@email.ie','19513fdc9da4fb72a4a05eb66917548d3c90ff94d5419e1f2363eea89dfee1dd','Tadhg','Bourke','12 Cathedral Street, Cashel','0861200028','1990-12-12');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_suspension`
--

DROP TABLE IF EXISTS `customer_suspension`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_suspension` (
  `administrator_emailaddress` varchar(45) NOT NULL,
  `customer_emailaddress` varchar(45) NOT NULL,
  `status` tinyint NOT NULL,
  `suspensionDate` date NOT NULL,
  PRIMARY KEY (`administrator_emailaddress`,`customer_emailaddress`),
  KEY `fk_administrator_has_customer_customer1_idx` (`customer_emailaddress`),
  KEY `fk_administrator_has_customer_administrator1_idx` (`administrator_emailaddress`),
  CONSTRAINT `fk_administrator_has_customer_administrator1` FOREIGN KEY (`administrator_emailaddress`) REFERENCES `administrator` (`emailaddress`),
  CONSTRAINT `fk_administrator_has_customer_customer1` FOREIGN KEY (`customer_emailaddress`) REFERENCES `customer` (`emailaddress`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_suspension`
--

LOCK TABLES `customer_suspension` WRITE;
/*!40000 ALTER TABLE `customer_suspension` DISABLE KEYS */;
INSERT INTO `customer_suspension` VALUES ('orla.daly@homefix.ie','aisling.hayes@email.ie',1,'2026-11-01'),('orla.daly@homefix.ie','darren.lawlor@email.ie',0,'2026-10-20'),('peter.hayes@homefix.ie','laura.brennan@email.ie',1,'2026-11-10');
/*!40000 ALTER TABLE `customer_suspension` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback_comment`
--

DROP TABLE IF EXISTS `feedback_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback_comment` (
  `commentID` int NOT NULL,
  `description` varchar(270) NOT NULL,
  `rating` int NOT NULL,
  `dateposted` date NOT NULL,
  `appointmentID` int NOT NULL,
  PRIMARY KEY (`commentID`),
  KEY `appointmentID_idx` (`appointmentID`),
  CONSTRAINT `appointmentID` FOREIGN KEY (`appointmentID`) REFERENCES `appointment` (`appointmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback_comment`
--

LOCK TABLES `feedback_comment` WRITE;
/*!40000 ALTER TABLE `feedback_comment` DISABLE KEYS */;
INSERT INTO `feedback_comment` VALUES (1,'Quick and tidy job, tap fixed in under an hour.',5,'2026-09-15',1),(2,'Door works perfectly now. Arrived on time.',5,'2026-09-22',2),(3,'Good work but arrived a little late.',4,'2026-09-29',3),(4,'Heating is working again. Explained the problem clearly.',5,'2026-10-03',4),(5,'Sink cleared, though it took longer than quoted.',3,'2026-10-06',5),(6,'Very professional and left the kitchen clean.',5,'2026-10-10',6),(7,'Boiler serviced and certificate provided.',4,'2026-10-13',7),(8,'Fast response to an emergency. Highly recommended.',5,'2026-10-17',8),(9,'Wardrobe looks great, very careful with measurements.',5,'2026-10-20',9),(10,'Found the fault straight away.',4,'2026-10-24',10),(11,'Thermostat fitted well, showed me how to use it.',5,'2026-10-27',11),(12,'Gate repaired but needs painting. Fair price.',3,'2026-10-31',12),(13,'Pump is quiet now. Friendly and efficient.',5,'2026-11-03',13),(14,'New cistern fitted with no leaks.',4,'2026-11-06',14),(15,'Light works great, neat cabling.',4,'2026-11-10',15),(16,'Sockets all working. A bit of dust left behind.',3,'2026-11-13',16),(17,'Shelves are perfectly level. Brilliant.',5,'2026-11-17',17),(18,'Shower fixed, no more drips.',5,'2026-11-19',18),(19,'Radiators balanced and the house is warm again.',5,'2026-11-21',19),(20,'Cabinet doors fixed neatly. Would use again.',4,'2026-11-24',20);
/*!40000 ALTER TABLE `feedback_comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `private_message`
--

DROP TABLE IF EXISTS `private_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `private_message` (
  `messageID` int NOT NULL,
  `messagetext` varchar(270) DEFAULT NULL,
  `customer_emailaddress` varchar(45) NOT NULL,
  `administrator_emailaddress` varchar(45) NOT NULL,
  `appointmentID` int NOT NULL,
  `datesent` date NOT NULL,
  PRIMARY KEY (`messageID`),
  KEY `fk_private_message_customer_idx` (`customer_emailaddress`),
  KEY `fk_private_message_administrator1_idx` (`administrator_emailaddress`),
  KEY `fk_private_message_appoinmentID_idx` (`appointmentID`),
  CONSTRAINT `fk_private_message_administrator1` FOREIGN KEY (`administrator_emailaddress`) REFERENCES `administrator` (`emailaddress`),
  CONSTRAINT `fk_private_message_appoinmentID` FOREIGN KEY (`appointmentID`) REFERENCES `appointment` (`appointmentID`),
  CONSTRAINT `fk_private_message_customer` FOREIGN KEY (`customer_emailaddress`) REFERENCES `customer` (`emailaddress`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `private_message`
--

LOCK TABLES `private_message` WRITE;
/*!40000 ALTER TABLE `private_message` DISABLE KEYS */;
INSERT INTO `private_message` VALUES (1,'Can the technician bring a spare washer for the tap?','sarah.mahony@email.ie','orla.daly@homefix.ie',1,'2026-09-12'),(2,'Please confirm the arrival time for Monday.','david.kelly@email.ie','peter.hayes@homefix.ie',2,'2026-09-19'),(3,'The radiator is leaking slightly. Is this still safe to book?','james.ryan@email.ie','orla.daly@homefix.ie',4,'2026-09-30'),(4,'Can I change the time to the afternoon?','michael.doyle@email.ie','maria.cronin@homefix.ie',6,'2026-10-07'),(5,'The water is off in my kitchen. Can someone come earlier?','conor.nolan@email.ie','maria.cronin@homefix.ie',8,'2026-10-14'),(6,'Do I need to be home for the thermostat install?','orla.fitzpatrick@email.ie','ian.treacy@homefix.ie',11,'2026-10-24'),(7,'Please let the technician know there is a dog in the garden.','rachel.quinn@email.ie','peter.hayes@homefix.ie',13,'2026-10-31'),(8,'What is the access code for the estate gate?','niamh.power@email.ie','orla.daly@homefix.ie',15,'2026-11-07'),(9,'Can the shelves be fitted on the long wall?','katie.dunne@email.ie','maria.cronin@homefix.ie',17,'2026-11-14'),(10,'The pressure gauge is still low after the visit.','lisa.gleeson@email.ie','ian.treacy@homefix.ie',19,'2026-11-22'),(11,'Can you confirm which skirting boards will be replaced?','fiona.clancy@email.ie','peter.hayes@homefix.ie',21,'2026-11-24'),(12,'Please confirm the technician will bring the replacement hose.','adam.burke@email.ie','orla.daly@homefix.ie',22,'2026-11-24'),(13,'I may need to reschedule this appointment. What are my options?','mark.tobin@email.ie','ian.treacy@homefix.ie',24,'2026-11-23'),(14,'The toilet is now overflowing. Can it be moved earlier?','ronan.slattery@email.ie','peter.hayes@homefix.ie',26,'2026-11-22'),(15,'Can you tell me the cost of the floorboard repair in advance?','tadhg.bourke@email.ie','maria.cronin@homefix.ie',28,'2026-11-24');
/*!40000 ALTER TABLE `private_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_location`
--

DROP TABLE IF EXISTS `service_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_location` (
  `servicelocationID` int NOT NULL,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`servicelocationID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_location`
--

LOCK TABLES `service_location` WRITE;
/*!40000 ALTER TABLE `service_location` DISABLE KEYS */;
INSERT INTO `service_location` VALUES (1,'Clonmel'),(2,'Cashel'),(3,'Carrick-on-Suir'),(4,'Tipperary Town'),(5,'Cahir'),(6,'Thurles'),(7,'Nenagh'),(8,'Roscrea');
/*!40000 ALTER TABLE `service_location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_type`
--

DROP TABLE IF EXISTS `service_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_type` (
  `servicetypeID` int NOT NULL,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`servicetypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_type`
--

LOCK TABLES `service_type` WRITE;
/*!40000 ALTER TABLE `service_type` DISABLE KEYS */;
INSERT INTO `service_type` VALUES (1,'Plumbing'),(2,'Electrical'),(3,'Heating'),(4,'General Maintenance');
/*!40000 ALTER TABLE `service_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technician`
--

DROP TABLE IF EXISTS `technician`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technician` (
  `technicianID` int NOT NULL,
  `firstname` varchar(45) NOT NULL,
  `surname` varchar(45) NOT NULL,
  `address` varchar(60) NOT NULL,
  `phonenumber` varchar(45) NOT NULL,
  `datehired` date NOT NULL,
  PRIMARY KEY (`technicianID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technician`
--

LOCK TABLES `technician` WRITE;
/*!40000 ALTER TABLE `technician` DISABLE KEYS */;
INSERT INTO `technician` VALUES (1,'John','Murphy','14 Marlfield Road, Clonmel','0851300001','2018-02-12'),(2,'Mary','Ryan','9 Poplar Drive, Clonmel','0851300002','2018-05-21'),(3,'Tom','Walsh','22 Rathkenny, Cashel','0851300003','2019-01-14'),(4,'Aoife','Brennan','5 Lady Abbey, Cahir','0851300004','2019-08-05'),(5,'Sean','Doyle','11 Bohernamona, Tipperary Town','0851300005','2020-03-09'),(6,'Niamh','Kelly','7 Old Bridge Road, Cahir','0851300006','2020-10-19'),(7,'Liam','Byrne','31 New Street, Carrick-on-Suir','0851300007','2021-04-26'),(8,'Ciara','O\'Neill','2 Gordon Street, Clonmel','0851300008','2021-11-08'),(9,'Patrick','Nolan','19 Loughtagalla, Thurles','0851300009','2022-02-14'),(10,'Emma','Fitzgerald','8 Silver Street, Nenagh','0851300010','2022-07-04'),(11,'Declan','Hickey','15 Dromin Road, Nenagh','0851300011','2023-03-20'),(12,'Siobhan','Lynch','4 Castle Street, Roscrea','0851300012','2024-01-15'),(13,'Hugh','Costello','6 Mill Lane, Clonmel','0851300013','2026-11-25');
/*!40000 ALTER TABLE `technician` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technician_service_location`
--

DROP TABLE IF EXISTS `technician_service_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technician_service_location` (
  `technicianID` int NOT NULL,
  `servicelocationID` int NOT NULL,
  PRIMARY KEY (`technicianID`,`servicelocationID`),
  KEY `fk_technician_has_servicelocation_servicelocation1_idx` (`servicelocationID`),
  KEY `fk_technician_has_servicelocation_technician1_idx` (`technicianID`),
  CONSTRAINT `fk_technician_has_servicelocation_servicelocation1` FOREIGN KEY (`servicelocationID`) REFERENCES `service_location` (`servicelocationID`),
  CONSTRAINT `fk_technician_has_servicelocation_technician1` FOREIGN KEY (`technicianID`) REFERENCES `technician` (`technicianID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technician_service_location`
--

LOCK TABLES `technician_service_location` WRITE;
/*!40000 ALTER TABLE `technician_service_location` DISABLE KEYS */;
INSERT INTO `technician_service_location` VALUES (1,1),(2,1),(4,1),(6,1),(8,1),(1,2),(3,2),(7,2),(8,2),(2,3),(7,3),(3,4),(5,4),(4,5),(6,5),(8,5),(5,6),(9,6),(10,6),(12,6),(9,7),(10,7),(11,7),(11,8),(12,8);
/*!40000 ALTER TABLE `technician_service_location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technician_service_type`
--

DROP TABLE IF EXISTS `technician_service_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technician_service_type` (
  `technicianID` int NOT NULL,
  `servicetypeID` int NOT NULL,
  PRIMARY KEY (`technicianID`,`servicetypeID`),
  KEY `fk_technician_has_servicetype_servicetype1_idx` (`servicetypeID`),
  KEY `fk_technician_has_servicetype_technician1_idx` (`technicianID`),
  CONSTRAINT `fk_technician_has_servicetype_servicetype1` FOREIGN KEY (`servicetypeID`) REFERENCES `service_type` (`servicetypeID`),
  CONSTRAINT `fk_technician_has_servicetype_technician1` FOREIGN KEY (`technicianID`) REFERENCES `technician` (`technicianID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technician_service_type`
--

LOCK TABLES `technician_service_type` WRITE;
/*!40000 ALTER TABLE `technician_service_type` DISABLE KEYS */;
INSERT INTO `technician_service_type` VALUES (1,1),(3,1),(6,1),(9,1),(11,1),(2,2),(5,2),(7,2),(10,2),(12,2),(1,3),(4,3),(7,3),(11,3),(3,4),(5,4),(8,4),(9,4),(12,4);
/*!40000 ALTER TABLE `technician_service_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unavailability`
--

DROP TABLE IF EXISTS `unavailability`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unavailability` (
  `unavailableDate` date NOT NULL,
  `reason` varchar(45) NOT NULL,
  `technicianID` int NOT NULL,
  PRIMARY KEY (`technicianID`,`unavailableDate`),
  CONSTRAINT `fk_unavailability_technician1` FOREIGN KEY (`technicianID`) REFERENCES `technician` (`technicianID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unavailability`
--

LOCK TABLES `unavailability` WRITE;
/*!40000 ALTER TABLE `unavailability` DISABLE KEYS */;
INSERT INTO `unavailability` VALUES ('2026-12-24','Annual leave',1),('2026-12-25','Annual leave',1),('2026-12-28','Annual leave',1),('2026-12-10','Training',2),('2026-12-11','Training',2),('2026-12-14','Training',3),('2026-12-15','Training',3),('2026-12-16','Training',3),('2027-01-05','Annual leave',3),('2026-12-15','Sick leave',4),('2026-12-22','Annual leave',5),('2026-12-23','Annual leave',5),('2027-01-12','Training',6),('2026-12-18','Annual leave',7),('2026-12-29','Annual leave',8),('2026-12-30','Annual leave',8),('2027-01-08','Training',9),('2026-12-04','Annual leave',10);
/*!40000 ALTER TABLE `unavailability` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'k00332958_homefix'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_add_technician` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_add_technician`(
    IN p_id INT,
    IN p_firstname VARCHAR(45),
    IN p_surname VARCHAR(45),
    IN p_address VARCHAR(60),
    IN p_mobile VARCHAR(45),
    IN p_datehired DATE,
    OUT p_success BOOLEAN,
    OUT p_message VARCHAR(100))
BEGIN
    DECLARE v_count INT;

    SELECT COUNT(*) INTO v_count
    FROM technician
    WHERE technicianID = p_id;

    IF v_count > 0 THEN
        SET p_success = FALSE;
        SET p_message = 'Technician already exists';
    ELSE
        INSERT INTO technician (technicianID, firstname, surname, address, phonenumber, datehired)
        VALUES (p_id, p_firstname, p_surname, p_address, p_mobile, p_datehired);
        SET p_success = TRUE;
        SET p_message = 'Technician Added';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_check_availability` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_check_availability`(
    IN p_date DATE,
    IN p_servicetype INT,
    IN p_servicearea INT)
BEGIN
    SELECT t.technicianID, t.firstname, t.surname, t.phonenumber
    FROM technician t
    JOIN technician_service_type tst ON t.technicianID = tst.technicianID AND tst.servicetypeID = p_servicetype
    JOIN technician_service_location tsl ON t.technicianID = tsl.technicianID AND tsl.servicelocationID = p_servicearea
    LEFT JOIN unavailability u ON t.technicianID = u.technicianID AND u.unavailableDate = p_date
    LEFT JOIN appointment a ON t.technicianID = a.technicianID AND a.appointmentDate = p_date
    WHERE u.technicianID IS NULL AND a.technicianID IS NULL;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_appointment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_appointment`(
    IN p_technicianID INT,
    IN p_date DATE,
    IN p_customer VARCHAR(45),
    IN p_servicetype INT,
    IN p_servicearea INT,
    IN p_description VARCHAR(270),
    OUT p_success BOOLEAN,
    OUT p_message VARCHAR(100))
BEGIN
    DECLARE v_type INT;
    DECLARE v_area INT;
    DECLARE v_unav INT;
    DECLARE v_appt INT;
    DECLARE v_id INT;

    SELECT COUNT(*) INTO v_type FROM technician_service_type
    WHERE technicianID = p_technicianID AND servicetypeID = p_servicetype;

    SELECT COUNT(*) INTO v_area FROM technician_service_location
    WHERE technicianID = p_technicianID AND servicelocationID = p_servicearea;

    SELECT COUNT(*) INTO v_unav FROM unavailability
    WHERE technicianID = p_technicianID AND unavailableDate = p_date;

    SELECT COUNT(*) INTO v_appt FROM appointment
    WHERE technicianID = p_technicianID AND appointmentDate = p_date;

    SELECT IFNULL(MAX(appointmentID),0) + 1 INTO v_id FROM appointment;

    IF p_date <= CURDATE() THEN
        SET p_success = FALSE;
        SET p_message = 'Appointment date must be in the future';
    ELSEIF v_type = 0 THEN
        SET p_success = FALSE;
        SET p_message = 'Technician is not qualified for this service type';
    ELSEIF v_area = 0 THEN
        SET p_success = FALSE;
        SET p_message = 'Technician does not operate in this service area';
    ELSEIF v_unav > 0 THEN
        SET p_success = FALSE;
        SET p_message = 'Technician is unavailable on this date';
    ELSEIF v_appt > 0 THEN
        SET p_success = FALSE;
        SET p_message = 'Technician already has an appointment on this date';
    ELSE
        INSERT INTO appointment (appointmentID, appointmentDate, description, customer_emailaddress, technicianID, servicetypeID, servicelocationID)
        VALUES (v_id, p_date, p_description, p_customer, p_technicianID, p_servicetype, p_servicearea);
        SET p_success = TRUE;
        SET p_message = 'Appointment confirmed';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_register_customer` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_register_customer`(
    IN p_firstname VARCHAR(45),
    IN p_surname VARCHAR(45),
    IN p_email VARCHAR(45),
    IN p_mobile VARCHAR(45),
    IN p_password VARCHAR(100),
    IN p_address VARCHAR(60),
    OUT p_success BOOLEAN,
    OUT p_message VARCHAR(45))
BEGIN
    DECLARE v_count INT;

    SELECT COUNT(*) INTO v_count
    FROM customer
    WHERE emailaddress = p_email;

    IF v_count > 0 THEN
        SET p_success = FALSE;
        SET p_message = 'Email address already in use';
    ELSE
        INSERT INTO customer (emailaddress, password, firstname, surname, address, phonenumber)
        VALUES (p_email, SHA2(p_password, 256), p_firstname, p_surname, p_address, p_mobile);
        SET p_success = TRUE;
        SET p_message = 'Customer Added';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_technician_unavailable` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_technician_unavailable`(
    IN p_id INT,
    IN p_from DATE,
    IN p_to DATE,
    IN p_reason VARCHAR(45),
    OUT p_success BOOLEAN,
    OUT p_message VARCHAR(100))
BEGIN
    DECLARE v_count INT;
    DECLARE v_date DATE;

    SELECT COUNT(*) INTO v_count
    FROM appointment
    WHERE technicianID = p_id
    AND appointmentDate BETWEEN p_from AND p_to;

    IF v_count > 0 THEN
        SET p_success = FALSE;
        SET p_message = 'Technician already has an appointment in this period';
    ELSE
        SET v_date = p_from;
        WHILE v_date <= p_to DO
            INSERT IGNORE INTO unavailability (technicianID, unavailableDate, reason)
            VALUES (p_id, v_date, p_reason);
            SET v_date = DATE_ADD(v_date, INTERVAL 1 DAY);
        END WHILE;
        SET p_success = TRUE;
        SET p_message = 'Unavailable period added';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-25 15:17:02
