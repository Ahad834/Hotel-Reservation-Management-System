-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: hotel_management_db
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
-- Table structure for table `amenity`
--

DROP TABLE IF EXISTS `amenity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `amenity` (
  `amenity_id` int NOT NULL AUTO_INCREMENT,
  `amenity_name` varchar(80) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`amenity_id`),
  UNIQUE KEY `amenity_name` (`amenity_name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `amenity`
--

LOCK TABLES `amenity` WRITE;
/*!40000 ALTER TABLE `amenity` DISABLE KEYS */;
INSERT INTO `amenity` VALUES (1,'WiFi','High speed internet'),(2,'Air Conditioning','Room climate control'),(3,'Television','Smart television'),(4,'Mini Bar','In-room refreshments'),(5,'Balcony','Private balcony'),(6,'Swimming Pool Access','Access to hotel swimming pool'),(7,'Breakfast','Complimentary breakfast');
/*!40000 ALTER TABLE `amenity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int NOT NULL,
  `first_name` varchar(60) NOT NULL,
  `last_name` varchar(60) NOT NULL,
  `job_title` varchar(80) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `hire_date` date DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `branch_id` (`branch_id`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `hotel_branch` (`branch_id`),
  CONSTRAINT `employee_chk_1` CHECK (((`salary` is null) or (`salary` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,1,'Robert','Clark','Manager','09011110001',450000.00,'2023-01-10'),(2,1,'Alice','White','Receptionist','09011110002',250000.00,'2024-03-15'),(3,1,'Peter','Hall','Housekeeper','09011110003',210000.00,'2024-06-01'),(4,2,'William','Young','Manager','09011110004',440000.00,'2022-08-10'),(5,2,'Grace','King','Receptionist','09011110005',260000.00,'2023-04-20'),(6,2,'Henry','Scott','Housekeeper','09011110006',215000.00,'2024-01-05'),(7,3,'Thomas','Green','Manager','09011110007',430000.00,'2022-11-12'),(8,3,'Linda','Adams','Receptionist','09011110008',255000.00,'2023-07-15'),(9,3,'George','Baker','Housekeeper','09011110009',220000.00,'2024-02-01');
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guest`
--

DROP TABLE IF EXISTS `guest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guest` (
  `guest_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(60) NOT NULL,
  `last_name` varchar(60) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `nationality` varchar(60) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`guest_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guest`
--

LOCK TABLES `guest` WRITE;
/*!40000 ALTER TABLE `guest` DISABLE KEYS */;
INSERT INTO `guest` VALUES (1,'John','Smith','08011110001','john@email.com','USA','2026-12-09 14:50:12'),(2,'David','Brown','08011110002','david@email.com','UK','2026-12-09 14:50:12'),(3,'Sarah','Wilson','08011110003','sarah@email.com','Canada','2026-12-09 14:50:12'),(4,'Emma','Johnson','08011110004','emma@email.com','Australia','2026-12-09 14:50:12'),(5,'Michael','Lee','08011110005','michael@email.com','Japan','2026-12-09 14:50:12'),(6,'Sophia','Garcia','08011110006','sophia@email.com','Spain','2026-12-09 14:50:12'),(7,'Daniel','Kim','08011110007','daniel@email.com','South Korea','2026-12-09 14:50:12'),(8,'Olivia','Martin','08011110008','olivia@email.com','France','2026-12-09 14:50:12'),(9,'James','Taylor','08011110009','james@email.com','USA','2026-12-09 14:50:12'),(10,'Emily','Anderson','08011110010','emily@email.com','Germany','2026-12-09 14:50:12');
/*!40000 ALTER TABLE `guest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hotel_branch`
--

DROP TABLE IF EXISTS `hotel_branch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_branch` (
  `branch_id` int NOT NULL AUTO_INCREMENT,
  `branch_name` varchar(100) NOT NULL,
  `city` varchar(80) NOT NULL,
  `country` varchar(80) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`branch_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hotel_branch`
--

LOCK TABLES `hotel_branch` WRITE;
/*!40000 ALTER TABLE `hotel_branch` DISABLE KEYS */;
INSERT INTO `hotel_branch` VALUES (1,'Tokyo Grand Hotel','Tokyo','Japan','Shinjuku, Tokyo','0311111111','tokyo@grandhotel.com','2026-12-09 14:50:12'),(2,'Osaka Royal Hotel','Osaka','Japan','Namba, Osaka','0611111111','osaka@royalhotel.com','2026-12-09 14:50:12'),(3,'Kyoto Garden Hotel','Kyoto','Japan','Gion, Kyoto','0751111111','kyoto@gardenhotel.com','2026-12-09 14:50:12');
/*!40000 ALTER TABLE `hotel_branch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `housekeeping_task`
--

DROP TABLE IF EXISTS `housekeeping_task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `housekeeping_task` (
  `task_id` int NOT NULL AUTO_INCREMENT,
  `room_id` int NOT NULL,
  `employee_id` int NOT NULL,
  `task_date` date NOT NULL,
  `task_type` enum('Cleaning','Maintenance','Inspection') NOT NULL,
  `task_status` enum('Pending','In_Progress','Completed') DEFAULT 'Pending',
  `notes` text,
  PRIMARY KEY (`task_id`),
  KEY `room_id` (`room_id`),
  KEY `employee_id` (`employee_id`),
  CONSTRAINT `housekeeping_task_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`),
  CONSTRAINT `housekeeping_task_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `housekeeping_task`
--

LOCK TABLES `housekeeping_task` WRITE;
/*!40000 ALTER TABLE `housekeeping_task` DISABLE KEYS */;
INSERT INTO `housekeeping_task` VALUES (1,1,3,'2026-08-04','Cleaning','Completed','Room cleaned'),(2,2,3,'2026-09-13','Inspection','Completed','Inspection passed'),(3,3,3,'2026-12-09','Cleaning','In_Progress','Guest currently staying'),(4,4,3,'2026-12-14','Inspection','Pending','Before guest arrival'),(5,6,6,'2026-10-08','Cleaning','Completed','Room cleaned'),(6,7,6,'2026-12-19','Inspection','Pending','Pre-arrival check'),(7,8,6,'2026-11-03','Cleaning','Completed','Room cleaned'),(8,14,9,'2026-12-24','Inspection','Pending','Pre-arrival check'),(9,15,9,'2026-12-29','Cleaning','Pending','Prepare room');
/*!40000 ALTER TABLE `housekeeping_task` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice`
--

DROP TABLE IF EXISTS `invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice` (
  `invoice_id` int NOT NULL AUTO_INCREMENT,
  `reservation_id` int NOT NULL,
  `invoice_number` varchar(40) NOT NULL,
  `issued_date` date NOT NULL,
  `due_date` date DEFAULT NULL,
  `invoice_status` enum('Unpaid','Partially_Paid','Paid','Cancelled') DEFAULT 'Unpaid',
  `subtotal` decimal(12,2) DEFAULT '0.00',
  `tax_amount` decimal(12,2) DEFAULT '0.00',
  `total_amount` decimal(12,2) DEFAULT '0.00',
  PRIMARY KEY (`invoice_id`),
  UNIQUE KEY `invoice_number` (`invoice_number`),
  KEY `reservation_id` (`reservation_id`),
  CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`reservation_id`),
  CONSTRAINT `invoice_chk_1` CHECK ((`subtotal` >= 0)),
  CONSTRAINT `invoice_chk_2` CHECK ((`tax_amount` >= 0)),
  CONSTRAINT `invoice_chk_3` CHECK ((`total_amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice`
--

LOCK TABLES `invoice` WRITE;
/*!40000 ALTER TABLE `invoice` DISABLE KEYS */;
INSERT INTO `invoice` VALUES (1,1,'INV-1001','2026-08-04','2026-08-04','Paid',24000.00,2400.00,26400.00),(2,2,'INV-1002','2026-09-13','2026-09-13','Paid',36000.00,3600.00,39600.00),(3,3,'INV-1003','2026-12-09','2026-12-11','Partially_Paid',57600.00,5760.00,63360.00),(4,4,'INV-1004','2026-12-15','2026-12-18','Partially_Paid',90000.00,9000.00,99000.00),(5,5,'INV-1005','2026-12-10','2026-12-10','Cancelled',50000.00,5000.00,55000.00),(6,6,'INV-1006','2026-10-08','2026-10-08','Paid',24000.00,2400.00,26400.00),(7,7,'INV-1007','2026-12-20','2026-12-23','Unpaid',31500.00,3150.00,34650.00),(8,8,'INV-1008','2026-11-03','2026-11-03','Paid',40000.00,4000.00,44000.00),(9,9,'INV-1009','2026-12-25','2026-12-28','Unpaid',90000.00,9000.00,99000.00),(10,10,'INV-1010','2026-12-30','2027-01-02','Unpaid',84000.00,8400.00,92400.00);
/*!40000 ALTER TABLE `invoice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_item`
--

DROP TABLE IF EXISTS `invoice_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_item` (
  `invoice_item_id` int NOT NULL AUTO_INCREMENT,
  `invoice_id` int NOT NULL,
  `service_id` int DEFAULT NULL,
  `item_description` varchar(255) NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`invoice_item_id`),
  KEY `invoice_id` (`invoice_id`),
  KEY `fk_invoice_item_service` (`service_id`),
  CONSTRAINT `fk_invoice_item_service` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`),
  CONSTRAINT `invoice_item_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`invoice_id`),
  CONSTRAINT `invoice_item_chk_1` CHECK ((`quantity` > 0)),
  CONSTRAINT `invoice_item_chk_2` CHECK ((`unit_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_item`
--

LOCK TABLES `invoice_item` WRITE;
/*!40000 ALTER TABLE `invoice_item` DISABLE KEYS */;
INSERT INTO `invoice_item` VALUES (1,1,NULL,'Room accommodation',3,8000.00),(2,2,NULL,'Room accommodation',3,12000.00),(3,3,NULL,'Room accommodation',3,18000.00),(4,3,5,'Breakfast service',2,1800.00),(5,4,NULL,'Room accommodation',3,30000.00),(6,5,NULL,'Room accommodation - cancelled booking',2,25000.00),(7,6,NULL,'Room accommodation',3,8000.00),(8,7,NULL,'Room accommodation',3,10500.00),(9,8,NULL,'Room accommodation',2,20000.00),(10,9,NULL,'Room accommodation',3,30000.00),(11,10,NULL,'Room accommodation',3,28000.00);
/*!40000 ALTER TABLE `invoice_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `invoice_id` int NOT NULL,
  `payment_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `payment_method` enum('Cash','Credit_Card','Debit_Card','Bank_Transfer','Online') NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `transaction_reference` varchar(100) DEFAULT NULL,
  `payment_status` enum('Pending','Completed','Failed','Refunded') DEFAULT 'Pending',
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `transaction_reference` (`transaction_reference`),
  KEY `invoice_id` (`invoice_id`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoice` (`invoice_id`),
  CONSTRAINT `payment_chk_1` CHECK ((`amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,'2026-12-09 14:50:31','Credit_Card',26400.00,'TXN-1001','Completed'),(2,2,'2026-12-09 14:50:31','Online',39600.00,'TXN-1002','Completed'),(3,3,'2026-12-09 14:50:31','Debit_Card',30000.00,'TXN-1003','Completed'),(4,4,'2026-12-09 14:50:31','Cash',10000.00,'TXN-1004','Completed'),(5,5,'2026-12-09 14:50:31','Credit_Card',55000.00,'TXN-1005','Refunded'),(6,6,'2026-12-09 14:50:31','Bank_Transfer',26400.00,'TXN-1006','Completed'),(7,7,'2026-12-09 14:50:31','Online',10000.00,'TXN-1007','Pending'),(8,8,'2026-12-09 14:50:31','Credit_Card',44000.00,'TXN-1008','Completed'),(9,9,'2026-12-09 14:50:31','Online',20000.00,'TXN-1009','Pending'),(10,10,'2026-12-09 14:50:31','Cash',10000.00,'TXN-1010','Pending'),(12,4,'2026-12-09 15:19:15','Cash',1000.00,'TXN-COMMIT-TEST','Pending');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_payment_insert` AFTER INSERT ON `payment` FOR EACH ROW BEGIN
    IF NEW.payment_status = 'Completed' THEN

        UPDATE Invoice i
        SET i.invoice_status =
            CASE
                WHEN (
                    SELECT COALESCE(SUM(p.amount),0)
                    FROM Payment p
                    WHERE p.invoice_id = NEW.invoice_id
                    AND p.payment_status = 'Completed'
                ) >= i.total_amount
                THEN 'Paid'

                WHEN (
                    SELECT COALESCE(SUM(p.amount),0)
                    FROM Payment p
                    WHERE p.invoice_id = NEW.invoice_id
                    AND p.payment_status = 'Completed'
                ) > 0
                THEN 'Partially_Paid'

                ELSE 'Unpaid'
            END
        WHERE i.invoice_id = NEW.invoice_id
        AND i.invoice_status <> 'Cancelled';

    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_payment_update` AFTER UPDATE ON `payment` FOR EACH ROW BEGIN
    UPDATE Invoice i
    SET i.invoice_status =
        CASE
            WHEN (
                SELECT COALESCE(SUM(p.amount),0)
                FROM Payment p
                WHERE p.invoice_id = NEW.invoice_id
                AND p.payment_status = 'Completed'
            ) >= i.total_amount
            THEN 'Paid'

            WHEN (
                SELECT COALESCE(SUM(p.amount),0)
                FROM Payment p
                WHERE p.invoice_id = NEW.invoice_id
                AND p.payment_status = 'Completed'
            ) > 0
            THEN 'Partially_Paid'

            ELSE 'Unpaid'
        END
    WHERE i.invoice_id = NEW.invoice_id
    AND i.invoice_status <> 'Cancelled';

    IF OLD.invoice_id <> NEW.invoice_id THEN

        UPDATE Invoice i
        SET i.invoice_status =
            CASE
                WHEN (
                    SELECT COALESCE(SUM(p.amount),0)
                    FROM Payment p
                    WHERE p.invoice_id = OLD.invoice_id
                    AND p.payment_status = 'Completed'
                ) >= i.total_amount
                THEN 'Paid'
                WHEN (
                    SELECT COALESCE(SUM(p.amount),0)
                    FROM Payment p
                    WHERE p.invoice_id = OLD.invoice_id
                    AND p.payment_status = 'Completed'
                ) > 0
                THEN 'Partially_Paid'
                ELSE 'Unpaid'
            END
        WHERE i.invoice_id = OLD.invoice_id
        AND i.invoice_status <> 'Cancelled';

    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_payment_delete` AFTER DELETE ON `payment` FOR EACH ROW BEGIN
    UPDATE Invoice i
    SET i.invoice_status =
        CASE
            WHEN (
                SELECT COALESCE(SUM(p.amount),0)
                FROM Payment p
                WHERE p.invoice_id = OLD.invoice_id
                AND p.payment_status = 'Completed'
            ) >= i.total_amount
            THEN 'Paid'

            WHEN (
                SELECT COALESCE(SUM(p.amount),0)
                FROM Payment p
                WHERE p.invoice_id = OLD.invoice_id
                AND p.payment_status = 'Completed'
            ) > 0
            THEN 'Partially_Paid'

            ELSE 'Unpaid'
        END
    WHERE i.invoice_id = OLD.invoice_id
    AND i.invoice_status <> 'Cancelled';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `rate_plan`
--

DROP TABLE IF EXISTS `rate_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rate_plan` (
  `rate_plan_id` int NOT NULL AUTO_INCREMENT,
  `plan_name` varchar(80) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_refundable` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`rate_plan_id`),
  UNIQUE KEY `plan_name` (`plan_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rate_plan`
--

LOCK TABLES `rate_plan` WRITE;
/*!40000 ALTER TABLE `rate_plan` DISABLE KEYS */;
INSERT INTO `rate_plan` VALUES (1,'Standard','Standard room pricing',1),(2,'Non Refundable','Discounted non-refundable rate',0),(3,'Breakfast Included','Room with breakfast',1);
/*!40000 ALTER TABLE `rate_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation`
--

DROP TABLE IF EXISTS `reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation` (
  `reservation_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int NOT NULL,
  `primary_guest_id` int NOT NULL,
  `booking_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `check_in_date` date NOT NULL,
  `check_out_date` date NOT NULL,
  `reservation_status` enum('Pending','Confirmed','Checked_In','Checked_Out','Cancelled','No_Show') DEFAULT 'Pending',
  `special_requests` text,
  PRIMARY KEY (`reservation_id`),
  KEY `primary_guest_id` (`primary_guest_id`),
  KEY `idx_reservation_dates` (`check_in_date`,`check_out_date`,`reservation_status`),
  KEY `idx_reservation_branch_status` (`branch_id`,`reservation_status`),
  CONSTRAINT `reservation_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `hotel_branch` (`branch_id`),
  CONSTRAINT `reservation_ibfk_2` FOREIGN KEY (`primary_guest_id`) REFERENCES `guest` (`guest_id`),
  CONSTRAINT `reservation_chk_1` CHECK ((`check_out_date` > `check_in_date`))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation`
--

LOCK TABLES `reservation` WRITE;
/*!40000 ALTER TABLE `reservation` DISABLE KEYS */;
INSERT INTO `reservation` VALUES (1,1,1,'2026-12-09 14:50:21','2026-08-01','2026-08-04','Checked_Out','Late checkout requested'),(2,1,2,'2026-12-09 14:50:21','2026-09-10','2026-09-13','Checked_Out','High floor preferred'),(3,1,3,'2026-12-09 14:50:21','2026-12-08','2026-12-11','Checked_In','Extra towels'),(4,1,4,'2026-12-09 14:50:21','2026-12-15','2026-12-18','Confirmed','Airport pickup'),(5,1,5,'2026-12-09 14:50:21','2026-12-10','2026-12-12','Cancelled','Cancellation requested'),(6,2,6,'2026-12-09 14:50:21','2026-10-05','2026-10-08','Checked_Out','Vegetarian breakfast'),(7,2,7,'2026-12-09 14:50:21','2026-12-20','2026-12-23','Confirmed','Non-smoking room'),(8,2,8,'2026-12-09 14:50:21','2026-11-01','2026-11-03','Checked_Out','Quiet room'),(9,3,9,'2026-12-09 14:50:21','2026-12-25','2026-12-28','Confirmed','Extra bed'),(10,3,10,'2026-12-09 14:50:21','2026-12-30','2027-01-02','Pending','City view'),(11,1,1,'2026-12-09 15:05:44','2026-12-10','2026-12-12','Confirmed','Double booking prevention test'),(12,1,1,'2026-12-09 15:08:22','2027-01-10','2027-01-12','Confirmed',NULL);
/*!40000 ALTER TABLE `reservation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_guest`
--

DROP TABLE IF EXISTS `reservation_guest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_guest` (
  `reservation_id` int NOT NULL,
  `guest_id` int NOT NULL,
  `guest_role` enum('Primary','Additional') DEFAULT 'Additional',
  PRIMARY KEY (`reservation_id`,`guest_id`),
  KEY `guest_id` (`guest_id`),
  CONSTRAINT `reservation_guest_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`reservation_id`),
  CONSTRAINT `reservation_guest_ibfk_2` FOREIGN KEY (`guest_id`) REFERENCES `guest` (`guest_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_guest`
--

LOCK TABLES `reservation_guest` WRITE;
/*!40000 ALTER TABLE `reservation_guest` DISABLE KEYS */;
INSERT INTO `reservation_guest` VALUES (1,1,'Primary'),(2,2,'Primary'),(3,3,'Primary'),(3,4,'Additional'),(4,4,'Primary'),(4,5,'Additional'),(5,5,'Primary'),(6,6,'Primary'),(7,7,'Primary'),(7,8,'Additional'),(8,8,'Primary'),(9,9,'Primary'),(9,10,'Additional'),(10,10,'Primary');
/*!40000 ALTER TABLE `reservation_guest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation_room`
--

DROP TABLE IF EXISTS `reservation_room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation_room` (
  `reservation_room_id` int NOT NULL AUTO_INCREMENT,
  `reservation_id` int NOT NULL,
  `room_id` int NOT NULL,
  `rate_plan_id` int NOT NULL,
  `nightly_rate` decimal(10,2) NOT NULL,
  PRIMARY KEY (`reservation_room_id`),
  UNIQUE KEY `reservation_id` (`reservation_id`,`room_id`),
  KEY `room_id` (`room_id`),
  KEY `rate_plan_id` (`rate_plan_id`),
  CONSTRAINT `reservation_room_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`reservation_id`),
  CONSTRAINT `reservation_room_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`),
  CONSTRAINT `reservation_room_ibfk_3` FOREIGN KEY (`rate_plan_id`) REFERENCES `rate_plan` (`rate_plan_id`),
  CONSTRAINT `reservation_room_chk_1` CHECK ((`nightly_rate` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation_room`
--

LOCK TABLES `reservation_room` WRITE;
/*!40000 ALTER TABLE `reservation_room` DISABLE KEYS */;
INSERT INTO `reservation_room` VALUES (1,1,1,1,8000.00),(2,2,2,1,12000.00),(3,3,3,1,18000.00),(4,4,4,1,30000.00),(5,5,5,1,25000.00),(6,6,6,1,8000.00),(7,7,7,2,10500.00),(8,8,8,3,20000.00),(9,9,14,1,30000.00),(10,10,15,3,28000.00),(11,11,1,1,8000.00),(12,12,1,1,8000.00);
/*!40000 ALTER TABLE `reservation_room` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `prevent_room_double_booking` BEFORE INSERT ON `reservation_room` FOR EACH ROW BEGIN
    DECLARE v_check_in DATE;
    DECLARE v_check_out DATE;
    DECLARE v_branch_id INT;
    DECLARE v_room_branch INT;
    DECLARE v_status VARCHAR(30);
    DECLARE v_conflicts INT DEFAULT 0;

    SELECT check_in_date, check_out_date,
           branch_id, reservation_status
    INTO v_check_in, v_check_out, v_branch_id, v_status
    FROM Reservation
    WHERE reservation_id = NEW.reservation_id;

    SELECT branch_id
    INTO v_room_branch
    FROM Room
    WHERE room_id = NEW.room_id;

    IF v_branch_id <> v_room_branch THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Room and reservation belong to different hotel branches';
    END IF;

    IF v_status IN ('Pending', 'Confirmed', 'Checked_In') THEN

        SELECT COUNT(*)
        INTO v_conflicts

        FROM Reservation_Room rr

        JOIN Reservation r
            ON rr.reservation_id = r.reservation_id

        WHERE rr.room_id = NEW.room_id

        AND r.reservation_status IN (
            'Pending', 'Confirmed', 'Checked_In'
        )

        AND r.check_in_date < v_check_out
        AND r.check_out_date > v_check_in;

        IF v_conflicts > 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Double booking error: Room already reserved for these dates';
        END IF;

    END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `reservation_id` int NOT NULL,
  `guest_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `rating` int NOT NULL,
  `comments` text,
  `review_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  UNIQUE KEY `reservation_id` (`reservation_id`,`guest_id`),
  KEY `guest_id` (`guest_id`),
  KEY `branch_id` (`branch_id`),
  CONSTRAINT `review_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`reservation_id`),
  CONSTRAINT `review_ibfk_2` FOREIGN KEY (`guest_id`) REFERENCES `guest` (`guest_id`),
  CONSTRAINT `review_ibfk_3` FOREIGN KEY (`branch_id`) REFERENCES `hotel_branch` (`branch_id`),
  CONSTRAINT `review_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
INSERT INTO `review` VALUES (1,1,1,1,5,'Excellent service and comfortable room','2026-12-09 14:50:31'),(2,2,2,1,4,'Very good experience','2026-12-09 14:50:31'),(3,6,6,2,5,'Friendly staff and clean hotel','2026-12-09 14:50:31'),(4,8,8,2,3,'Good location but room service was slow','2026-12-09 14:50:31');
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room`
--

DROP TABLE IF EXISTS `room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room` (
  `room_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int NOT NULL,
  `room_type_id` int NOT NULL,
  `room_number` varchar(20) NOT NULL,
  `floor_number` int DEFAULT NULL,
  `room_status` enum('Available','Occupied','Maintenance','Inactive') DEFAULT 'Available',
  PRIMARY KEY (`room_id`),
  UNIQUE KEY `branch_id` (`branch_id`,`room_number`),
  KEY `room_type_id` (`room_type_id`),
  CONSTRAINT `room_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `hotel_branch` (`branch_id`),
  CONSTRAINT `room_ibfk_2` FOREIGN KEY (`room_type_id`) REFERENCES `room_type` (`room_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room`
--

LOCK TABLES `room` WRITE;
/*!40000 ALTER TABLE `room` DISABLE KEYS */;
INSERT INTO `room` VALUES (1,1,1,'101',1,'Available'),(2,1,2,'102',1,'Available'),(3,1,3,'201',2,'Available'),(4,1,4,'202',2,'Available'),(5,1,5,'301',3,'Available'),(6,2,1,'101',1,'Available'),(7,2,2,'102',1,'Available'),(8,2,3,'201',2,'Available'),(9,2,4,'202',2,'Available'),(10,2,5,'301',3,'Available'),(11,3,1,'101',1,'Available'),(12,3,2,'102',1,'Available'),(13,3,3,'201',2,'Available'),(14,3,4,'202',2,'Available'),(15,3,5,'301',3,'Available');
/*!40000 ALTER TABLE `room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_rate`
--

DROP TABLE IF EXISTS `room_rate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_rate` (
  `room_rate_id` int NOT NULL AUTO_INCREMENT,
  `room_type_id` int NOT NULL,
  `rate_plan_id` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `nightly_rate` decimal(10,2) NOT NULL,
  PRIMARY KEY (`room_rate_id`),
  KEY `room_type_id` (`room_type_id`),
  KEY `rate_plan_id` (`rate_plan_id`),
  KEY `idx_rate_dates` (`start_date`,`end_date`),
  CONSTRAINT `room_rate_ibfk_1` FOREIGN KEY (`room_type_id`) REFERENCES `room_type` (`room_type_id`),
  CONSTRAINT `room_rate_ibfk_2` FOREIGN KEY (`rate_plan_id`) REFERENCES `rate_plan` (`rate_plan_id`),
  CONSTRAINT `room_rate_chk_1` CHECK ((`end_date` > `start_date`)),
  CONSTRAINT `room_rate_chk_2` CHECK ((`nightly_rate` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_rate`
--

LOCK TABLES `room_rate` WRITE;
/*!40000 ALTER TABLE `room_rate` DISABLE KEYS */;
INSERT INTO `room_rate` VALUES (1,1,1,'2026-01-01','2027-01-01',8000.00),(2,2,1,'2026-01-01','2027-01-01',12000.00),(3,3,1,'2026-01-01','2027-01-01',18000.00),(4,4,1,'2026-01-01','2027-01-01',30000.00),(5,5,1,'2026-01-01','2027-01-01',25000.00),(6,1,2,'2026-01-01','2027-01-01',7000.00),(7,2,2,'2026-01-01','2027-01-01',10500.00),(8,3,3,'2026-01-01','2027-01-01',20000.00),(9,4,3,'2026-01-01','2027-01-01',33000.00),(10,5,3,'2026-01-01','2027-01-01',28000.00);
/*!40000 ALTER TABLE `room_rate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_type`
--

DROP TABLE IF EXISTS `room_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_type` (
  `room_type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `max_occupancy` int NOT NULL,
  PRIMARY KEY (`room_type_id`),
  UNIQUE KEY `type_name` (`type_name`),
  CONSTRAINT `room_type_chk_1` CHECK ((`max_occupancy` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_type`
--

LOCK TABLES `room_type` WRITE;
/*!40000 ALTER TABLE `room_type` DISABLE KEYS */;
INSERT INTO `room_type` VALUES (1,'Single','Single bed room',1),(2,'Double','Double bed room',2),(3,'Deluxe','Premium deluxe room',3),(4,'Suite','Luxury suite room',4),(5,'Family','Family accommodation',5);
/*!40000 ALTER TABLE `room_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_type_amenity`
--

DROP TABLE IF EXISTS `room_type_amenity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_type_amenity` (
  `room_type_id` int NOT NULL,
  `amenity_id` int NOT NULL,
  PRIMARY KEY (`room_type_id`,`amenity_id`),
  KEY `amenity_id` (`amenity_id`),
  CONSTRAINT `room_type_amenity_ibfk_1` FOREIGN KEY (`room_type_id`) REFERENCES `room_type` (`room_type_id`),
  CONSTRAINT `room_type_amenity_ibfk_2` FOREIGN KEY (`amenity_id`) REFERENCES `amenity` (`amenity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_type_amenity`
--

LOCK TABLES `room_type_amenity` WRITE;
/*!40000 ALTER TABLE `room_type_amenity` DISABLE KEYS */;
INSERT INTO `room_type_amenity` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(1,2),(2,2),(3,2),(4,2),(5,2),(1,3),(2,3),(3,3),(4,3),(5,3),(3,4),(4,4),(4,5),(4,6),(5,7);
/*!40000 ALTER TABLE `room_type_amenity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service` (
  `service_id` int NOT NULL AUTO_INCREMENT,
  `service_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `service_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`service_id`),
  UNIQUE KEY `service_name` (`service_name`),
  CONSTRAINT `service_chk_1` CHECK ((`service_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service`
--

LOCK TABLES `service` WRITE;
/*!40000 ALTER TABLE `service` DISABLE KEYS */;
INSERT INTO `service` VALUES (1,'Laundry','Clothing washing service',1500.00),(2,'Airport Transfer','Airport transportation',5000.00),(3,'Room Service','In-room food delivery',2000.00),(4,'Spa','Spa and wellness service',8000.00),(5,'Breakfast','Hotel breakfast service',1800.00);
/*!40000 ALTER TABLE `service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_order`
--

DROP TABLE IF EXISTS `service_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_order` (
  `service_order_id` int NOT NULL AUTO_INCREMENT,
  `reservation_id` int NOT NULL,
  `guest_id` int NOT NULL,
  `order_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `order_status` enum('Requested','In_Progress','Completed','Cancelled') DEFAULT 'Requested',
  PRIMARY KEY (`service_order_id`),
  KEY `reservation_id` (`reservation_id`),
  KEY `guest_id` (`guest_id`),
  CONSTRAINT `service_order_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`reservation_id`),
  CONSTRAINT `service_order_ibfk_2` FOREIGN KEY (`guest_id`) REFERENCES `guest` (`guest_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_order`
--

LOCK TABLES `service_order` WRITE;
/*!40000 ALTER TABLE `service_order` DISABLE KEYS */;
INSERT INTO `service_order` VALUES (1,1,1,'2026-12-09 14:50:31','Completed'),(2,2,2,'2026-12-09 14:50:31','Completed'),(3,3,3,'2026-12-09 14:50:31','In_Progress'),(4,4,4,'2026-12-09 14:50:31','Requested'),(5,9,9,'2026-12-09 14:50:31','Requested');
/*!40000 ALTER TABLE `service_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_order_item`
--

DROP TABLE IF EXISTS `service_order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_order_item` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `service_order_id` int NOT NULL,
  `service_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `service_order_id` (`service_order_id`),
  KEY `service_id` (`service_id`),
  CONSTRAINT `service_order_item_ibfk_1` FOREIGN KEY (`service_order_id`) REFERENCES `service_order` (`service_order_id`),
  CONSTRAINT `service_order_item_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`),
  CONSTRAINT `service_order_item_chk_1` CHECK ((`quantity` > 0)),
  CONSTRAINT `service_order_item_chk_2` CHECK ((`unit_price` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_order_item`
--

LOCK TABLES `service_order_item` WRITE;
/*!40000 ALTER TABLE `service_order_item` DISABLE KEYS */;
INSERT INTO `service_order_item` VALUES (1,1,1,2,1500.00),(2,1,5,2,1800.00),(3,2,2,1,5000.00),(4,3,3,2,2000.00),(5,4,4,1,8000.00),(6,5,2,1,5000.00);
/*!40000 ALTER TABLE `service_order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_hotel_revenue`
--

DROP TABLE IF EXISTS `vw_hotel_revenue`;
/*!50001 DROP VIEW IF EXISTS `vw_hotel_revenue`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_hotel_revenue` AS SELECT 
 1 AS `branch_id`,
 1 AS `branch_name`,
 1 AS `total_invoiced`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_payment_summary`
--

DROP TABLE IF EXISTS `vw_payment_summary`;
/*!50001 DROP VIEW IF EXISTS `vw_payment_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_payment_summary` AS SELECT 
 1 AS `invoice_id`,
 1 AS `invoice_number`,
 1 AS `total_amount`,
 1 AS `amount_paid`,
 1 AS `balance_due`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_reservation_details`
--

DROP TABLE IF EXISTS `vw_reservation_details`;
/*!50001 DROP VIEW IF EXISTS `vw_reservation_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_reservation_details` AS SELECT 
 1 AS `reservation_id`,
 1 AS `guest_name`,
 1 AS `branch_name`,
 1 AS `room_number`,
 1 AS `room_type`,
 1 AS `check_in_date`,
 1 AS `check_out_date`,
 1 AS `reservation_status`,
 1 AS `nightly_rate`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_room_inventory`
--

DROP TABLE IF EXISTS `vw_room_inventory`;
/*!50001 DROP VIEW IF EXISTS `vw_room_inventory`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_room_inventory` AS SELECT 
 1 AS `branch_name`,
 1 AS `room_id`,
 1 AS `room_number`,
 1 AS `floor_number`,
 1 AS `type_name`,
 1 AS `room_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'hotel_management_db'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_Create_Reservation` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_Create_Reservation`(
    IN p_guest_id INT,
    IN p_branch_id INT,
    IN p_room_id INT,
    IN p_rate_plan_id INT,
    IN p_check_in DATE,
    IN p_check_out DATE,
    IN p_nightly_rate DECIMAL(10,2),
    OUT p_new_reservation_id INT
)
BEGIN
    DECLARE v_room_branch INT;
    DECLARE v_room_status VARCHAR(30);
    DECLARE v_room_found BOOLEAN DEFAULT TRUE;
    DECLARE v_conflicts INT DEFAULT 0;
    DECLARE v_guest_count INT DEFAULT 0;

    -- Roll back everything if an error occurs
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_room_found = FALSE;

    START TRANSACTION;

    -- Validate booking dates and price
    IF p_check_in IS NULL
       OR p_check_out IS NULL
       OR p_check_out <= p_check_in
       OR p_nightly_rate < 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid booking dates or room rate';
    END IF;

    -- Verify guest exists
    SELECT COUNT(*)
    INTO v_guest_count
    FROM Guest
    WHERE guest_id = p_guest_id;

    IF v_guest_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Guest does not exist';
    END IF;

    -- Lock room row to serialize bookings for this room
    SELECT branch_id, room_status
    INTO v_room_branch, v_room_status
    FROM Room
    WHERE room_id = p_room_id
    FOR UPDATE;

    IF v_room_found = FALSE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Room does not exist';
    END IF;

    -- Validate hotel branch
    IF v_room_branch <> p_branch_id THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Room belongs to another hotel branch';
    END IF;

    -- Check room operational status
    IF v_room_status IN ('Maintenance', 'Inactive') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Room is unavailable for booking';
    END IF;

    -- Check overlapping reservations
    SELECT COUNT(*)
    INTO v_conflicts
    FROM Reservation_Room rr
    JOIN Reservation r
        ON rr.reservation_id = r.reservation_id
    WHERE rr.room_id = p_room_id
      AND r.reservation_status IN (
          'Pending', 'Confirmed', 'Checked_In'
      )
      AND r.check_in_date < p_check_out
      AND r.check_out_date > p_check_in;

    IF v_conflicts > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Room already booked for these dates';
    END IF;

    -- Create reservation
    INSERT INTO Reservation (
        branch_id,
        primary_guest_id,
        check_in_date,
        check_out_date,
        reservation_status
    )
    VALUES (
        p_branch_id,
        p_guest_id,
        p_check_in,
        p_check_out,
        'Confirmed'
    );

    SET p_new_reservation_id = LAST_INSERT_ID();

    -- Assign room
    INSERT INTO Reservation_Room (
        reservation_id,
        room_id,
        rate_plan_id,
        nightly_rate
    )
    VALUES (
        p_new_reservation_id,
        p_room_id,
        p_rate_plan_id,
        p_nightly_rate
    );

    COMMIT;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_hotel_revenue`
--

/*!50001 DROP VIEW IF EXISTS `vw_hotel_revenue`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_hotel_revenue` AS select `hb`.`branch_id` AS `branch_id`,`hb`.`branch_name` AS `branch_name`,sum(`i`.`total_amount`) AS `total_invoiced` from ((`hotel_branch` `hb` join `reservation` `r` on((`hb`.`branch_id` = `r`.`branch_id`))) join `invoice` `i` on((`r`.`reservation_id` = `i`.`reservation_id`))) where (`i`.`invoice_status` <> 'Cancelled') group by `hb`.`branch_id`,`hb`.`branch_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_payment_summary`
--

/*!50001 DROP VIEW IF EXISTS `vw_payment_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_payment_summary` AS select `i`.`invoice_id` AS `invoice_id`,`i`.`invoice_number` AS `invoice_number`,`i`.`total_amount` AS `total_amount`,coalesce(sum((case when (`p`.`payment_status` = 'Completed') then `p`.`amount` else 0 end)),0) AS `amount_paid`,(`i`.`total_amount` - coalesce(sum((case when (`p`.`payment_status` = 'Completed') then `p`.`amount` else 0 end)),0)) AS `balance_due` from (`invoice` `i` left join `payment` `p` on((`i`.`invoice_id` = `p`.`invoice_id`))) where (`i`.`invoice_status` <> 'Cancelled') group by `i`.`invoice_id`,`i`.`invoice_number`,`i`.`total_amount` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_reservation_details`
--

/*!50001 DROP VIEW IF EXISTS `vw_reservation_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_reservation_details` AS select `r`.`reservation_id` AS `reservation_id`,concat(`g`.`first_name`,' ',`g`.`last_name`) AS `guest_name`,`hb`.`branch_name` AS `branch_name`,`rm`.`room_number` AS `room_number`,`rt`.`type_name` AS `room_type`,`r`.`check_in_date` AS `check_in_date`,`r`.`check_out_date` AS `check_out_date`,`r`.`reservation_status` AS `reservation_status`,`rr`.`nightly_rate` AS `nightly_rate` from (((((`reservation` `r` join `guest` `g` on((`r`.`primary_guest_id` = `g`.`guest_id`))) join `hotel_branch` `hb` on((`r`.`branch_id` = `hb`.`branch_id`))) join `reservation_room` `rr` on((`r`.`reservation_id` = `rr`.`reservation_id`))) join `room` `rm` on((`rr`.`room_id` = `rm`.`room_id`))) join `room_type` `rt` on((`rm`.`room_type_id` = `rt`.`room_type_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_room_inventory`
--

/*!50001 DROP VIEW IF EXISTS `vw_room_inventory`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_room_inventory` AS select `hb`.`branch_name` AS `branch_name`,`rm`.`room_id` AS `room_id`,`rm`.`room_number` AS `room_number`,`rm`.`floor_number` AS `floor_number`,`rt`.`type_name` AS `type_name`,`rm`.`room_status` AS `room_status` from ((`room` `rm` join `hotel_branch` `hb` on((`rm`.`branch_id` = `hb`.`branch_id`))) join `room_type` `rt` on((`rm`.`room_type_id` = `rt`.`room_type_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18  2:39:55
