/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.13-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: lab3
-- ------------------------------------------------------
-- Server version	10.11.13-MariaDB-0ubuntu0.24.04.1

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
-- Table structure for table `Ludzie`
--

DROP TABLE IF EXISTS `Ludzie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Ludzie` (
  `ludz_id` int(10) unsigned NOT NULL,
  `imie` varchar(30) DEFAULT NULL,
  `nazwisko` varchar(30) DEFAULT NULL,
  `data_urodzenia` date DEFAULT NULL,
  `plec` enum('K','M') DEFAULT NULL,
  `pesel` char(11) DEFAULT NULL,
  PRIMARY KEY (`ludz_id`),
  KEY `zad2_plec_imie` (`plec`,`imie`),
  CONSTRAINT `pesel_sum` CHECK ((10 - (substr(`pesel`,1,1) + substr(`pesel`,2,1) * 3 + substr(`pesel`,3,1) * 7 + substr(`pesel`,4,1) * 9 + substr(`pesel`,5,1) + substr(`pesel`,6,1) * 3 + substr(`pesel`,7,1) * 7 + substr(`pesel`,8,1) * 9 + substr(`pesel`,9,1) + substr(`pesel`,10,1) * 3) MOD 10) MOD 10 = substr(`pesel`,-1,1)),
  CONSTRAINT `pesel_plec` CHECK (substr(`pesel`,-2,1) MOD 2 = 0 and `plec` = 'K' or substr(`pesel`,-2,1) MOD 2 = 1 and `plec` = 'M'),
  CONSTRAINT `pesel_data` CHECK (substr(`pesel`,1,2) = substr(year(`data_urodzenia`),-2,2) and substr(`pesel`,5,2) = dayofmonth(`data_urodzenia`) and case substr(year(`data_urodzenia`),1,2) when 18 then substr(`pesel`,3,2) - 80 = month(`data_urodzenia`) when 19 then substr(`pesel`,3,2) = month(`data_urodzenia`) when 20 then substr(`pesel`,3,2) - 20 = month(`data_urodzenia`) when 21 then substr(`pesel`,3,2) - 40 = month(`data_urodzenia`) when 22 then substr(`pesel`,3,2) - 60 = month(`data_urodzenia`) else 0 end)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Ludzie`
--

LOCK TABLES `Ludzie` WRITE;
/*!40000 ALTER TABLE `Ludzie` DISABLE KEYS */;
INSERT INTO `Ludzie` VALUES
(1,'Katarzyna','Nowak','2008-01-31','K','08213150422'),
(2,'Andrzej','Nowak','2009-12-13','M','09321396731'),
(3,'Anna','Kowalska','2014-02-01','K','14220130124'),
(4,'Katarzyna','Wiśniewska','2023-07-20','K','23272028424'),
(5,'Ewa','Nowak','2025-09-22','K','25292265225'),
(6,'Anna','Kowalska','1986-01-12','K','86011231343'),
(7,'Jan','Nowak','1968-10-24','M','68102496552'),
(8,'Jan','Kowalski','1976-09-14','M','76091475014'),
(9,'Piotr','Kowalski','1969-08-03','M','69080335239'),
(10,'Agnieszka','Kowalczyk','1997-02-25','K','97022584508'),
(11,'Jan','Nowak','1996-11-23','M','96112356915'),
(12,'Krzysztof','Wiśniewski','1981-06-06','M','81060644034'),
(13,'Katarzyna','Kowalska','1966-02-28','K','66022823629'),
(14,'Anna','Kowalska','1967-06-26','K','67062650240'),
(15,'Krzysztof','Wójcik','1990-03-31','M','90033146952'),
(16,'Anna','Wiśniewska','1970-07-19','K','70071968565'),
(17,'Piotr','Kowalczyk','1990-01-29','M','90012994257'),
(18,'Krzysztof','Wiśniewski','1999-10-05','M','99100569078'),
(19,'Katarzyna','Nowak','1995-02-02','K','95020201362'),
(20,'Katarzyna','Kowalczyk','1971-10-30','K','71103020648'),
(21,'Jan','Wiśniewski','2003-08-20','M','03282003716'),
(22,'Agnieszka','Nowak','1996-04-05','K','96040514603'),
(23,'Andrzej','Wójcik','1976-03-04','M','76030478999'),
(24,'Krzysztof','Wiśniewski','1976-02-28','M','76022873838'),
(25,'Jan','Wójcik','2000-03-18','M','00231875574'),
(26,'Andrzej','Nowak','1969-11-22','M','69112296532'),
(27,'Piotr','Kowalczyk','1983-10-12','M','83101277274'),
(28,'Andrzej','Kowalczyk','1975-07-28','M','75072894116'),
(29,'Marek','Wójcik','1997-12-07','M','97120715996'),
(30,'Marek','Kowalczyk','1981-12-31','M','81123172391'),
(31,'Piotr','Kowalczyk','1974-09-09','M','74090975818'),
(32,'Krzysztof','Nowak','1974-02-24','M','74022435638'),
(33,'Maria','Wójcik','1988-08-15','K','88081552182'),
(34,'Marek','Kowalczyk','1972-11-06','M','72110646858'),
(35,'Andrzej','Wójcik','1994-06-15','M','94061509794'),
(36,'Andrzej','Kowalski','1976-03-04','M','76030418878'),
(37,'Anna','Kowalczyk','1976-01-19','K','76011947281'),
(38,'Jan','Kowalczyk','1993-02-20','M','93022048590'),
(39,'Jan','Wójcik','2000-01-02','M','00210229198'),
(40,'Marek','Nowak','1970-06-25','M','70062540936'),
(41,'Katarzyna','Wójcik','1972-11-21','K','72112189528'),
(42,'Krzysztof','Nowak','1997-05-02','M','97050218994'),
(43,'Anna','Kowalska','1967-11-27','K','67112773763'),
(44,'Ewa','Nowak','1980-08-04','K','80080456504'),
(45,'Andrzej','Kowalczyk','1998-09-21','M','98092134516'),
(46,'Ewa','Nowak','1990-07-18','K','90071856523'),
(47,'Katarzyna','Wójcik','1974-03-14','K','74031409383'),
(48,'Ewa','Nowak','1966-07-28','K','66072870787'),
(49,'Maria','Kowalczyk','1984-07-02','K','84070226409'),
(50,'Katarzyna','Nowak','1973-11-27','K','73112769361'),
(51,'Ewa','Kowalska','1922-07-08','K','22070853522'),
(52,'Andrzej','Kowalski','1944-12-01','M','44120196634'),
(53,'Ewa','Kowalska','1924-03-27','K','24032767728'),
(54,'Ewa','Wiśniewska','1926-11-18','K','26111851746'),
(55,'Maria','Nowak','1935-05-13','K','35051365000');
/*!40000 ALTER TABLE `Ludzie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Pracownicy`
--

DROP TABLE IF EXISTS `Pracownicy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Pracownicy` (
  `ludz_id` int(10) unsigned NOT NULL,
  `zawod_id` int(10) unsigned NOT NULL,
  `pensja` float unsigned DEFAULT NULL,
  PRIMARY KEY (`ludz_id`,`zawod_id`),
  KEY `zawod_id` (`zawod_id`),
  KEY `zad2_pensja` (`pensja`),
  CONSTRAINT `Pracownicy_ibfk_1` FOREIGN KEY (`ludz_id`) REFERENCES `Ludzie` (`ludz_id`),
  CONSTRAINT `Pracownicy_ibfk_2` FOREIGN KEY (`zawod_id`) REFERENCES `Zawody` (`zawod_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Pracownicy`
--

LOCK TABLES `Pracownicy` WRITE;
/*!40000 ALTER TABLE `Pracownicy` DISABLE KEYS */;
INSERT INTO `Pracownicy` VALUES
(45,2,4415.16),
(27,2,4446.39),
(34,2,4676.42),
(33,2,5044.79),
(41,2,5574.5),
(25,2,5993.76),
(50,4,6385.33),
(54,2,6429.49),
(51,2,6726.18),
(16,2,6879.72),
(39,4,6890.78),
(44,4,7250.18),
(10,2,7359.68),
(19,2,7563.6),
(6,2,7759.19),
(9,2,7964.5),
(14,2,7981.78),
(29,1,9272.28),
(49,4,9942.05),
(40,4,10300.9),
(48,4,11922.1),
(15,1,11962.9),
(23,1,12409.3),
(28,4,13398.5),
(36,4,13583.3),
(38,4,13740.1),
(46,1,14330.3),
(52,4,15147),
(21,4,16730.9),
(37,1,16988.4),
(47,4,17145.8),
(13,4,17654.5),
(53,1,18338.5),
(17,1,18550.9),
(35,1,19043.2),
(32,1,20386.4),
(43,1,20677.3),
(55,1,20714.7),
(26,1,21668.8),
(8,1,22466.3),
(18,3,22848.8),
(30,1,23201.6),
(22,1,23568.8),
(42,1,24946.1),
(11,3,25946.8),
(24,3,28957.1),
(12,3,33236.4),
(31,3,51594.3),
(20,3,55300.4),
(7,3,61485);
/*!40000 ALTER TABLE `Pracownicy` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER insert_pensja
BEFORE UPDATE ON Pracownicy
FOR EACH ROW
BEGIN
    DECLARE minp FLOAT;
    DECLARE maxp FLOAT;

    SELECT pensja_min, pensja_max INTO minp, maxp
    FROM Zawody WHERE zawod_id = NEW.zawod_id;

    IF NEW.pensja < minp OR NEW.pensja > maxp THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Pensja poza widełkami';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Zawody`
--

DROP TABLE IF EXISTS `Zawody`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `Zawody` (
  `zawod_id` int(10) unsigned NOT NULL,
  `nazwa` varchar(50) DEFAULT NULL,
  `pensja_min` float unsigned DEFAULT NULL,
  `pensja_max` float unsigned DEFAULT NULL,
  PRIMARY KEY (`zawod_id`),
  CONSTRAINT `min_max` CHECK (`pensja_min` < `pensja_max`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Zawody`
--

LOCK TABLES `Zawody` WRITE;
/*!40000 ALTER TABLE `Zawody` DISABLE KEYS */;
INSERT INTO `Zawody` VALUES
(1,'Polityk',8000,25000),
(2,'Nauczyciel',3500,8000),
(3,'Lekarz',7000,20000),
(4,'Informatyk',6000,18000);
/*!40000 ALTER TABLE `Zawody` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-11  0:23:51
