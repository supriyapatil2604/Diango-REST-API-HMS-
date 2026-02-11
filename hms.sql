-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: hospitalmanagment
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `allergy`
--

DROP TABLE IF EXISTS `allergy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allergy` (
  `allergy_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `allergy_name` varchar(150) DEFAULT NULL,
  `reaction` varchar(200) DEFAULT NULL,
  `severity` enum('Mild','Moderate','Severe') DEFAULT NULL,
  PRIMARY KEY (`allergy_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allergy`
--

LOCK TABLES `allergy` WRITE;
/*!40000 ALTER TABLE `allergy` DISABLE KEYS */;
INSERT INTO `allergy` VALUES (1,1,'Dust','Sneezing','Mild'),(2,2,'Peanuts','Breathing difficulty','Severe');
/*!40000 ALTER TABLE `allergy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ambulance`
--

DROP TABLE IF EXISTS `ambulance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ambulance` (
  `ambulance_id` int NOT NULL,
  `ambulance_number` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `availability` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `driver_id` int DEFAULT NULL,
  `last_service_date` date DEFAULT NULL,
  CONSTRAINT `ambulance_chk_1` CHECK ((`availability` in (_utf8mb4'Available',_utf8mb4'On Duty',_utf8mb4'Maintenance')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ambulance`
--

LOCK TABLES `ambulance` WRITE;
/*!40000 ALTER TABLE `ambulance` DISABLE KEYS */;
INSERT INTO `ambulance` VALUES (1,'AMB001','Available',1,'2024-10-10'),(2,'AMB002','On Duty',2,'2024-10-08'),(3,'AMB003','Maintenance',3,'2024-09-20'),(4,'AMB004','Available',4,'2024-09-30'),(5,'AMB005','Available',5,'2024-10-05'),(6,'AMB006','On Duty',6,'2024-10-02'),(7,'AMB007','Maintenance',7,'2024-09-15'),(8,'AMB008','Available',8,'2024-10-01'),(9,'AMB009','On Duty',9,'2024-10-03'),(10,'AMB010','Maintenance',10,'2024-09-25'),(1,'AMB001','Available',1,'2024-10-10'),(2,'AMB002','On Duty',2,'2024-10-08'),(3,'AMB003','Maintenance',3,'2024-09-20'),(4,'AMB004','Available',4,'2024-09-30'),(5,'AMB005','Available',5,'2024-10-05'),(6,'AMB006','On Duty',6,'2024-10-02'),(7,'AMB007','Maintenance',7,'2024-09-15'),(8,'AMB008','Available',8,'2024-10-01'),(9,'AMB009','On Duty',9,'2024-10-03'),(10,'AMB010','Maintenance',10,'2024-09-25'),(1,'AMB001','Available',1,'2024-10-10'),(2,'AMB002','On Duty',2,'2024-10-08'),(3,'AMB003','Maintenance',3,'2024-09-20'),(4,'AMB004','Available',4,'2024-09-30'),(5,'AMB005','Available',5,'2024-10-05'),(6,'AMB006','On Duty',6,'2024-10-02'),(7,'AMB007','Maintenance',7,'2024-09-15'),(8,'AMB008','Available',8,'2024-10-01'),(9,'AMB009','On Duty',9,'2024-10-03'),(10,'AMB010','Maintenance',10,'2024-09-25');
/*!40000 ALTER TABLE `ambulance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ambulance_log`
--

DROP TABLE IF EXISTS `ambulance_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ambulance_log` (
  `log_id` int NOT NULL,
  `ambulance_id` int DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `pickup_location` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dropoff_location` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pickup_time` datetime DEFAULT NULL,
  `dropoff_time` datetime DEFAULT NULL,
  `status` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  CONSTRAINT `ambulance_log_chk_1` CHECK ((`status` in (_utf8mb4'Completed',_utf8mb4'In Progress',_utf8mb4'Canceled')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ambulance_log`
--

LOCK TABLES `ambulance_log` WRITE;
/*!40000 ALTER TABLE `ambulance_log` DISABLE KEYS */;
INSERT INTO `ambulance_log` VALUES (1,1,1,'123 Main St','City Hospital','2024-10-11 08:30:00','2024-10-11 09:00:00','Completed'),(2,2,3,'456 Elm St','County Clinic','2024-10-10 14:00:00','2024-10-10 14:30:00','Completed'),(3,3,4,'789 Oak St','General Hospital','2024-10-09 10:00:00','2024-10-09 10:30:00','In Progress'),(4,4,2,'321 Pine St','Downtown Medical Center','2024-10-08 12:00:00','2024-10-08 12:30:00','Canceled'),(5,5,5,'654 Maple St','State Hospital','2024-10-07 09:00:00','2024-10-07 09:30:00','Completed'),(6,6,7,'234 Birch St','City Hospital','2024-10-06 13:00:00','2024-10-06 13:45:00','Completed'),(7,7,6,'567 Cedar St','General Hospital','2024-10-05 15:30:00','2024-10-05 16:00:00','In Progress'),(8,8,8,'890 Willow St','Downtown Medical Center','2024-10-04 16:15:00','2024-10-04 16:45:00','Completed'),(9,9,9,'135 Ash St','County Clinic','2024-10-03 11:00:00','2024-10-03 11:30:00','Canceled'),(10,10,10,'246 Oak St','State Hospital','2024-10-02 17:00:00','2024-10-02 17:30:00','Completed');
/*!40000 ALTER TABLE `ambulance_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `api_patient`
--

DROP TABLE IF EXISTS `api_patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `api_patient` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `first_name` varchar(30) NOT NULL,
  `last_name` varchar(30) NOT NULL,
  `date_of_birth` date NOT NULL,
  `medical_record_number` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `medical_record_number` (`medical_record_number`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `api_patient`
--

LOCK TABLES `api_patient` WRITE;
/*!40000 ALTER TABLE `api_patient` DISABLE KEYS */;
INSERT INTO `api_patient` VALUES (1,'jdhgjdk','msdbvjks','2022-08-28','24567');
/*!40000 ALTER TABLE `api_patient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `appointment_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `doctor_id` int DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` datetime DEFAULT NULL,
  `purpose` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'Scheduled',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,1,1,'2024-11-20','2025-11-26 09:00:00','Heart checkup','Scheduled','2025-05-08 10:45:29'),(2,2,2,'2024-11-21','2025-11-26 10:00:00','Neurology consultation','Scheduled','2025-05-08 10:45:29'),(3,3,3,'2024-11-22','2025-11-26 11:00:00','Knee pain','Scheduled','2025-05-08 10:45:29'),(4,4,4,'2024-11-23','2025-11-26 14:00:00','Skin rash','Scheduled','2025-05-08 10:45:29'),(5,5,5,'2024-11-24','2025-11-26 15:00:00','Child vaccination','Scheduled','2025-05-08 10:45:29'),(6,6,6,'2024-11-25','2025-11-26 16:00:00','Gallbladder surgery','Scheduled','2025-05-08 10:45:29'),(7,7,7,'2024-11-26','2025-11-26 09:30:00','Gynecological checkup','Scheduled','2025-05-08 10:45:29'),(8,8,8,'2024-11-27','2025-11-26 10:30:00','Mental health evaluation','Scheduled','2025-05-08 10:45:29'),(9,9,9,'2024-11-28','2025-11-26 13:00:00','Eye checkup','Scheduled','2025-05-08 10:45:29'),(10,10,10,'2024-11-29','2025-11-26 14:30:00','Ear examination','Scheduled','2025-05-08 10:45:29'),(0,1,NULL,'0000-00-00','2025-11-26 00:00:00','test','Scheduled','2025-11-21 10:19:27'),(11,1,NULL,'0000-00-00','2025-11-26 00:00:00','test','Scheduled','2025-11-21 10:20:22');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add patient',7,'add_patient'),(26,'Can change patient',7,'change_patient'),(27,'Can delete patient',7,'delete_patient'),(28,'Can view patient',7,'view_patient');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing`
--

DROP TABLE IF EXISTS `billing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing` (
  `bill_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `appointment_id` int DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_status` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `payment_date` date DEFAULT NULL,
  `insurance_provider` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing`
--

LOCK TABLES `billing` WRITE;
/*!40000 ALTER TABLE `billing` DISABLE KEYS */;
INSERT INTO `billing` VALUES (1,1,1,100.00,'Pending',NULL,'Blue Cross','2025-05-08 10:45:29'),(2,2,2,150.00,'Paid','2024-11-21','Aetna','2025-05-08 10:45:29'),(3,3,3,200.00,'Pending',NULL,'Cigna','2025-05-08 10:45:29'),(4,4,4,120.00,'Paid','2024-11-22','UnitedHealthcare','2025-05-08 10:45:29'),(5,5,5,80.00,'Pending',NULL,'Blue Cross','2025-05-08 10:45:29'),(6,6,6,500.00,'Paid','2024-11-23','Aetna','2025-05-08 10:45:29'),(7,7,7,250.00,'Pending',NULL,'Cigna','2025-05-08 10:45:29'),(8,8,8,100.00,'Paid','2024-11-24','UnitedHealthcare','2025-05-08 10:45:29'),(9,9,9,150.00,'Pending',NULL,'Blue Cross','2025-05-08 10:45:29'),(10,10,10,130.00,'Paid','2024-11-25','Aetna','2025-05-08 10:45:29');
/*!40000 ALTER TABLE `billing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blood_bank`
--

DROP TABLE IF EXISTS `blood_bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blood_bank` (
  `blood_id` int NOT NULL,
  `blood_type` varchar(3) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `stock_quantity` int DEFAULT NULL,
  `last_updated` date DEFAULT NULL,
  CONSTRAINT `blood_bank_chk_1` CHECK ((`blood_type` in (_utf8mb4'A+',_utf8mb4'A-',_utf8mb4'B+',_utf8mb4'B-',_utf8mb4'AB+',_utf8mb4'AB-',_utf8mb4'O+',_utf8mb4'O-'))),
  CONSTRAINT `blood_bank_chk_2` CHECK ((`stock_quantity` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blood_bank`
--

LOCK TABLES `blood_bank` WRITE;
/*!40000 ALTER TABLE `blood_bank` DISABLE KEYS */;
INSERT INTO `blood_bank` VALUES (1,'A+',20,'2024-10-10'),(2,'A-',15,'2024-10-10'),(3,'B+',30,'2024-10-09'),(4,'B-',10,'2024-10-08'),(5,'AB+',25,'2024-10-07'),(6,'AB-',5,'2024-10-06'),(7,'O+',50,'2024-10-05'),(8,'O-',40,'2024-10-04'),(9,'A+',18,'2024-10-03'),(10,'B-',12,'2024-10-02');
/*!40000 ALTER TABLE `blood_bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cleaning_service`
--

DROP TABLE IF EXISTS `cleaning_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cleaning_service` (
  `service_id` int NOT NULL,
  `room_id` int DEFAULT NULL,
  `service_date` date DEFAULT NULL,
  `service_time` time DEFAULT NULL,
  `staff_id` int DEFAULT NULL,
  `notes` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cleaning_service`
--

LOCK TABLES `cleaning_service` WRITE;
/*!40000 ALTER TABLE `cleaning_service` DISABLE KEYS */;
INSERT INTO `cleaning_service` VALUES (1,1,'2024-11-10','08:00:00',2,'Daily cleaning for ICU'),(2,3,'2024-11-11','09:00:00',4,'Post-surgery cleanup in Operating Room'),(3,5,'2024-11-12','10:30:00',3,'Routine cleaning of staff rooms'),(4,4,'2024-11-13','11:00:00',5,'Cleaning of Cosmetic Surgery room'),(5,2,'2024-11-14','12:00:00',6,'Routine cleaning of Laboratory');
/*!40000 ALTER TABLE `cleaning_service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `covid_vaccination`
--

DROP TABLE IF EXISTS `covid_vaccination`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `covid_vaccination` (
  `vac_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `vaccine` varchar(150) DEFAULT NULL,
  `dose` int DEFAULT NULL,
  `date` date DEFAULT NULL,
  PRIMARY KEY (`vac_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `covid_vaccination`
--

LOCK TABLES `covid_vaccination` WRITE;
/*!40000 ALTER TABLE `covid_vaccination` DISABLE KEYS */;
/*!40000 ALTER TABLE `covid_vaccination` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `damage_stock`
--

DROP TABLE IF EXISTS `damage_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `damage_stock` (
  `damage_id` int NOT NULL AUTO_INCREMENT,
  `item_id` int NOT NULL,
  `quantity` int NOT NULL,
  `reason` enum('Expired','Damaged','Lost') DEFAULT NULL,
  `reported_date` date DEFAULT NULL,
  PRIMARY KEY (`damage_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `damage_stock_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `damage_stock`
--

LOCK TABLES `damage_stock` WRITE;
/*!40000 ALTER TABLE `damage_stock` DISABLE KEYS */;
INSERT INTO `damage_stock` VALUES (1,1,10,'Expired','2025-01-05'),(2,2,5,'Damaged','2025-01-10'),(3,3,8,'Lost','2025-01-12'),(4,4,1,'Damaged','2025-01-14');
/*!40000 ALTER TABLE `damage_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL,
  `department_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `location` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Cardiology','2nd Floor'),(2,'Neurology','3rd Floor'),(3,'Orthopedics','4th Floor'),(4,'Dermatology','1st Floor'),(5,'Pediatrics','2nd Floor'),(6,'General Surgery','5th Floor'),(7,'Gynecology','3rd Floor'),(8,'Psychiatry','6th Floor'),(9,'Ophthalmology','4th Floor'),(10,'ENT','1st Floor');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dietary_restriction`
--

DROP TABLE IF EXISTS `dietary_restriction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dietary_restriction` (
  `rest_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `restriction` text,
  `notes` text,
  PRIMARY KEY (`rest_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dietary_restriction`
--

LOCK TABLES `dietary_restriction` WRITE;
/*!40000 ALTER TABLE `dietary_restriction` DISABLE KEYS */;
/*!40000 ALTER TABLE `dietary_restriction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(7,'api','patient'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-11-19 05:10:44.403523'),(2,'auth','0001_initial','2025-11-19 05:10:44.896501'),(3,'admin','0001_initial','2025-11-19 05:10:45.243240'),(4,'admin','0002_logentry_remove_auto_add','2025-11-19 05:10:45.251016'),(5,'admin','0003_logentry_add_action_flag_choices','2025-11-19 05:10:45.259255'),(6,'api','0001_initial','2025-11-19 05:10:45.287772'),(7,'contenttypes','0002_remove_content_type_name','2025-11-19 05:10:45.398334'),(8,'auth','0002_alter_permission_name_max_length','2025-11-19 05:10:45.475126'),(9,'auth','0003_alter_user_email_max_length','2025-11-19 05:10:45.506431'),(10,'auth','0004_alter_user_username_opts','2025-11-19 05:10:45.520140'),(11,'auth','0005_alter_user_last_login_null','2025-11-19 05:10:45.586500'),(12,'auth','0006_require_contenttypes_0002','2025-11-19 05:10:45.588832'),(13,'auth','0007_alter_validators_add_error_messages','2025-11-19 05:10:45.597685'),(14,'auth','0008_alter_user_username_max_length','2025-11-19 05:10:45.668609'),(15,'auth','0009_alter_user_last_name_max_length','2025-11-19 05:10:45.729729'),(16,'auth','0010_alter_group_name_max_length','2025-11-19 05:10:45.761213'),(17,'auth','0011_update_proxy_permissions','2025-11-19 05:10:45.773124'),(18,'auth','0012_alter_user_first_name_max_length','2025-11-19 05:10:45.841730'),(19,'sessions','0001_initial','2025-11-19 05:10:45.873148'),(20,'api','0002_doctors_equipmentmaintenance_inventoryitem_and_more','2025-12-13 13:03:43.680110');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` int NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `specialty` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact_number` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `license_number` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `available_schedule` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `department_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Dr. Alice','Miller','Cardiology','555-1122','alice.miller@email.com',NULL,'Mon-Wed 9AM-5PM','2025-05-08 10:40:26',NULL),(2,'Dr. Bob','Williams','Neurology','555-2233','bob.williams@email.com',NULL,'Tue-Thu 10AM-6PM','2025-05-08 10:40:26',NULL),(3,'Dr. Charlie','Brown','Orthopedics','555-3344','charlie.brown@email.com',NULL,'Mon-Fri 8AM-4PM','2025-05-08 10:40:26',NULL),(4,'Dr. Diana','Jones','Dermatology','555-4455','diana.jones@email.com',NULL,'Mon-Fri 9AM-5PM','2025-05-08 10:40:26',NULL),(5,'Dr. Eva','Garcia','Pediatrics','555-5566','eva.garcia@email.com',NULL,'Wed-Fri 10AM-6PM','2025-05-08 10:40:26',NULL),(6,'Dr. Frank','Martinez','General Surgery','555-6677','frank.martinez@email.com',NULL,'Mon-Tue 8AM-3PM','2025-05-08 10:40:26',NULL),(7,'Dr. Grace','Rodriguez','Gynecology','555-7788','grace.rodriguez@email.com',NULL,'Tue-Thu 9AM-5PM','2025-05-08 10:40:26',NULL),(8,'Dr. Henry','Lee','Psychiatry','555-8899','henry.lee@email.com',NULL,'Mon-Fri 9AM-4PM','2025-05-08 10:40:26',NULL),(9,'Dr. Ivy','Lopez','Ophthalmology','555-9900','ivy.lopez@email.com',NULL,'Mon-Wed 8AM-5PM','2025-05-08 10:40:26',NULL),(10,'Dr. Jack','White','ENT','555-1010','jack.white@email.com',NULL,'Tue-Fri 10AM-6PM','2025-05-08 10:40:26',NULL),(11,'Dr. Alice','Miller','Cardiology','555-1122','alice.miller@email.com',NULL,'Mon-Wed 9AM-5PM','2025-05-08 10:45:29',NULL),(12,'Dr. Bob','Williams','Neurology','555-2233','bob.williams@email.com',NULL,'Tue-Thu 10AM-6PM','2025-05-08 10:45:29',NULL),(13,'Dr. Charlie','Brown','Orthopedics','555-3344','charlie.brown@email.com',NULL,'Mon-Fri 8AM-4PM','2025-05-08 10:45:29',NULL),(14,'Dr. Diana','Jones','Dermatology','555-4455','diana.jones@email.com',NULL,'Mon-Fri 9AM-5PM','2025-05-08 10:45:29',NULL),(15,'Dr. Eva','Garcia','Pediatrics','555-5566','eva.garcia@email.com',NULL,'Wed-Fri 10AM-6PM','2025-05-08 10:45:29',NULL),(16,'Dr. Frank','Martinez','General Surgery','555-6677','frank.martinez@email.com',NULL,'Mon-Tue 8AM-3PM','2025-05-08 10:45:29',NULL),(17,'Dr. Grace','Rodriguez','Gynecology','555-7788','grace.rodriguez@email.com',NULL,'Tue-Thu 9AM-5PM','2025-05-08 10:45:29',NULL),(18,'Dr. Henry','Lee','Psychiatry','555-8899','henry.lee@email.com',NULL,'Mon-Fri 9AM-4PM','2025-05-08 10:45:29',NULL),(19,'Dr. Ivy','Lopez','Ophthalmology','555-9900','ivy.lopez@email.com',NULL,'Mon-Wed 8AM-5PM','2025-05-08 10:45:29',NULL),(20,'Dr. Jack','White','ENT','555-1010','jack.white@email.com',NULL,'Tue-Fri 10AM-6PM','2025-05-08 10:45:29',NULL);
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emergency_contact`
--

DROP TABLE IF EXISTS `emergency_contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emergency_contact` (
  `contact_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `name` varchar(150) DEFAULT NULL,
  `relation` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`contact_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emergency_contact`
--

LOCK TABLES `emergency_contact` WRITE;
/*!40000 ALTER TABLE `emergency_contact` DISABLE KEYS */;
INSERT INTO `emergency_contact` VALUES (1,1,'Rohit Sharma','Brother','9876543210');
/*!40000 ALTER TABLE `emergency_contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emergency_room_visit`
--

DROP TABLE IF EXISTS `emergency_room_visit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emergency_room_visit` (
  `visit_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `arrival_time` datetime NOT NULL,
  `triage_level` enum('Low','Medium','High','Critical') NOT NULL,
  `reason` text,
  `doctor_assigned` varchar(150) DEFAULT NULL,
  `treatment_given` text,
  `discharge_time` datetime DEFAULT NULL,
  `status` enum('Admitted','Discharged','Transferred','Deceased') DEFAULT 'Admitted',
  PRIMARY KEY (`visit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emergency_room_visit`
--

LOCK TABLES `emergency_room_visit` WRITE;
/*!40000 ALTER TABLE `emergency_room_visit` DISABLE KEYS */;
INSERT INTO `emergency_room_visit` VALUES (1,1,'2025-01-12 14:20:00','High','Severe abdominal pain','Dr. Anil Sharma','IV fluids, pain relief','2025-01-12 17:30:00','Discharged'),(2,2,'2025-01-14 22:10:00','Critical','Road accident – bleeding','Dr. Meera Rao','Stitches, blood transfusion',NULL,'Admitted'),(3,3,'2025-01-16 09:45:00','Medium','Dizziness & nausea','Dr. Rakesh Patel','Observation, anti-nausea injection','2025-01-16 11:30:00','Discharged');
/*!40000 ALTER TABLE `emergency_room_visit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `environmental_exposure_record`
--

DROP TABLE IF EXISTS `environmental_exposure_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `environmental_exposure_record` (
  `exposure_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `exposure_type` enum('Air Pollution','Water Contamination','Radiation','Chemical Exposure','Noise Pollution','Occupational Hazard','Other') NOT NULL,
  `exposure_source` varchar(200) DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `exposure_start_date` date DEFAULT NULL,
  `exposure_end_date` date DEFAULT NULL,
  `severity_level` enum('Low','Moderate','High','Critical') DEFAULT 'Low',
  `symptoms_observed` text,
  `medical_action_taken` text,
  `reported_date` date NOT NULL,
  `notes` text,
  PRIMARY KEY (`exposure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `environmental_exposure_record`
--

LOCK TABLES `environmental_exposure_record` WRITE;
/*!40000 ALTER TABLE `environmental_exposure_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `environmental_exposure_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipment_maintenance`
--

DROP TABLE IF EXISTS `equipment_maintenance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipment_maintenance` (
  `maintenance_id` int NOT NULL AUTO_INCREMENT,
  `equipment_name` varchar(150) DEFAULT NULL,
  `last_serviced` date DEFAULT NULL,
  `next_due` date DEFAULT NULL,
  `remarks` text,
  PRIMARY KEY (`maintenance_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipment_maintenance`
--

LOCK TABLES `equipment_maintenance` WRITE;
/*!40000 ALTER TABLE `equipment_maintenance` DISABLE KEYS */;
/*!40000 ALTER TABLE `equipment_maintenance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `feedback_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `feedback_text` text,
  `rating` int DEFAULT NULL,
  `feedback_date` date DEFAULT NULL,
  PRIMARY KEY (`feedback_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `health_education_session`
--

DROP TABLE IF EXISTS `health_education_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `health_education_session` (
  `session_id` int NOT NULL AUTO_INCREMENT,
  `topic` varchar(200) DEFAULT NULL,
  `session_date` date DEFAULT NULL,
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `health_education_session`
--

LOCK TABLES `health_education_session` WRITE;
/*!40000 ALTER TABLE `health_education_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `health_education_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `health_insurance_claim`
--

DROP TABLE IF EXISTS `health_insurance_claim`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `health_insurance_claim` (
  `claim_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `insurance_id` int DEFAULT NULL,
  `claim_amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`claim_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `health_insurance_claim`
--

LOCK TABLES `health_insurance_claim` WRITE;
/*!40000 ALTER TABLE `health_insurance_claim` DISABLE KEYS */;
/*!40000 ALTER TABLE `health_insurance_claim` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `health_monitoring_device`
--

DROP TABLE IF EXISTS `health_monitoring_device`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `health_monitoring_device` (
  `device_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `device_type` varchar(150) DEFAULT NULL,
  `device_model` varchar(150) DEFAULT NULL,
  `assigned_date` date DEFAULT NULL,
  `last_sync_time` datetime DEFAULT NULL,
  `status` enum('Active','Inactive','Lost') DEFAULT 'Active',
  PRIMARY KEY (`device_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `health_monitoring_device`
--

LOCK TABLES `health_monitoring_device` WRITE;
/*!40000 ALTER TABLE `health_monitoring_device` DISABLE KEYS */;
/*!40000 ALTER TABLE `health_monitoring_device` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `health_screening_record`
--

DROP TABLE IF EXISTS `health_screening_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `health_screening_record` (
  `screening_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `screening_type` varchar(200) NOT NULL,
  `screening_date` date NOT NULL,
  `result_status` enum('Normal','Abnormal','Critical','Pending') DEFAULT 'Pending',
  `results` text,
  `risk_factor` enum('Low','Moderate','High','Critical') DEFAULT 'Low',
  `referred_to` varchar(150) DEFAULT NULL,
  `followup_required` enum('Yes','No') DEFAULT 'No',
  `followup_date` date DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`screening_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `health_screening_record`
--

LOCK TABLES `health_screening_record` WRITE;
/*!40000 ALTER TABLE `health_screening_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `health_screening_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `home_care_visit`
--

DROP TABLE IF EXISTS `home_care_visit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `home_care_visit` (
  `visit_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `nurse` varchar(150) DEFAULT NULL,
  `visit_date` date DEFAULT NULL,
  PRIMARY KEY (`visit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `home_care_visit`
--

LOCK TABLES `home_care_visit` WRITE;
/*!40000 ALTER TABLE `home_care_visit` DISABLE KEYS */;
/*!40000 ALTER TABLE `home_care_visit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `immunization`
--

DROP TABLE IF EXISTS `immunization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `immunization` (
  `immu_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `vaccine_name` varchar(150) DEFAULT NULL,
  `dose_number` int DEFAULT NULL,
  `immunization_date` date DEFAULT NULL,
  `next_due_date` date DEFAULT NULL,
  `notes` text,
  PRIMARY KEY (`immu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `immunization`
--

LOCK TABLES `immunization` WRITE;
/*!40000 ALTER TABLE `immunization` DISABLE KEYS */;
INSERT INTO `immunization` VALUES (1,1,'Hepatitis B',1,'2025-01-12','2025-02-12',NULL),(2,2,'Tetanus',1,'2025-01-10',NULL,NULL);
/*!40000 ALTER TABLE `immunization` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insurance_info`
--

DROP TABLE IF EXISTS `insurance_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_info` (
  `insurance_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `provider` varchar(150) DEFAULT NULL,
  `policy_number` varchar(150) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  PRIMARY KEY (`insurance_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insurance_info`
--

LOCK TABLES `insurance_info` WRITE;
/*!40000 ALTER TABLE `insurance_info` DISABLE KEYS */;
/*!40000 ALTER TABLE `insurance_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_categories`
--

DROP TABLE IF EXISTS `inventory_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_categories`
--

LOCK TABLES `inventory_categories` WRITE;
/*!40000 ALTER TABLE `inventory_categories` DISABLE KEYS */;
INSERT INTO `inventory_categories` VALUES (1,'Medicines','All types of drugs','2025-11-26 05:37:32'),(2,'Surgical Items','Scissors, blades, gloves','2025-11-26 05:37:32'),(3,'Equipment','Machines and tools','2025-11-26 05:37:32'),(4,'General Supplies','Daily hospital items','2025-11-26 05:37:32');
/*!40000 ALTER TABLE `inventory_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_category`
--

DROP TABLE IF EXISTS `inventory_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `category_type` enum('Medicine','Surgical','General','Equipment') NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_category`
--

LOCK TABLES `inventory_category` WRITE;
/*!40000 ALTER TABLE `inventory_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventory_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_items`
--

DROP TABLE IF EXISTS `inventory_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_items` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(150) NOT NULL,
  `category_id` int DEFAULT NULL,
  `supplier_id` int DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `reorder_level` int DEFAULT '10',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`item_id`),
  KEY `category_id` (`category_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `inventory_items_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `inventory_categories` (`category_id`),
  CONSTRAINT `inventory_items_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_items`
--

LOCK TABLES `inventory_items` WRITE;
/*!40000 ALTER TABLE `inventory_items` DISABLE KEYS */;
INSERT INTO `inventory_items` VALUES (1,'Paracetamol 500mg',1,1,'Box',20,'2025-11-26 05:38:45'),(2,'Surgical Gloves',2,2,'Pair',50,'2025-11-26 05:38:45'),(3,'ECG Machine',3,1,'Piece',2,'2025-11-26 05:38:45'),(4,'Cotton Rolls',4,2,'Roll',30,'2025-11-26 05:38:45');
/*!40000 ALTER TABLE `inventory_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_stock`
--

DROP TABLE IF EXISTS `inventory_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_stock` (
  `stock_id` int NOT NULL AUTO_INCREMENT,
  `item_id` int DEFAULT NULL,
  `quantity` int DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`stock_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `inventory_stock_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_stock`
--

LOCK TABLES `inventory_stock` WRITE;
/*!40000 ALTER TABLE `inventory_stock` DISABLE KEYS */;
INSERT INTO `inventory_stock` VALUES (1,1,100,'2025-11-26 05:39:36'),(2,2,500,'2025-11-26 05:39:36'),(3,3,5,'2025-11-26 05:39:36'),(4,4,200,'2025-11-26 05:39:36');
/*!40000 ALTER TABLE `inventory_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_categories`
--

DROP TABLE IF EXISTS `item_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_categories`
--

LOCK TABLES `item_categories` WRITE;
/*!40000 ALTER TABLE `item_categories` DISABLE KEYS */;
INSERT INTO `item_categories` VALUES (1,'Medicine','All medical drugs','2025-12-10 06:21:47','2025-12-10 06:21:47'),(2,'Equipment','Hospital equipment','2025-12-10 06:21:47','2025-12-10 06:21:47'),(3,'Surgical','Surgical tools & items','2025-12-10 06:21:47','2025-12-10 06:21:47'),(4,'Cleaning','Cleaning & sanitation items','2025-12-10 06:21:47','2025-12-10 06:21:47');
/*!40000 ALTER TABLE `item_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lab_test`
--

DROP TABLE IF EXISTS `lab_test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lab_test` (
  `test_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `test_name` varchar(150) DEFAULT NULL,
  `test_date` date DEFAULT NULL,
  `result` text,
  `status` enum('Pending','Completed') DEFAULT NULL,
  PRIMARY KEY (`test_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lab_test`
--

LOCK TABLES `lab_test` WRITE;
/*!40000 ALTER TABLE `lab_test` DISABLE KEYS */;
INSERT INTO `lab_test` VALUES (1,1,'Blood CBC','2025-01-18','Normal','Completed'),(2,2,'X-Ray Chest','2025-01-20',NULL,'Pending');
/*!40000 ALTER TABLE `lab_test` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medical_equipment_usage`
--

DROP TABLE IF EXISTS `medical_equipment_usage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medical_equipment_usage` (
  `usage_id` int NOT NULL AUTO_INCREMENT,
  `equipment_name` varchar(150) DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `usage_date` date DEFAULT NULL,
  PRIMARY KEY (`usage_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medical_equipment_usage`
--

LOCK TABLES `medical_equipment_usage` WRITE;
/*!40000 ALTER TABLE `medical_equipment_usage` DISABLE KEYS */;
/*!40000 ALTER TABLE `medical_equipment_usage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medical_records`
--

DROP TABLE IF EXISTS `medical_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medical_records` (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `doctor_id` int DEFAULT NULL,
  `diagnosis` text,
  `treatment` text,
  `record_date` date DEFAULT NULL,
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medical_records`
--

LOCK TABLES `medical_records` WRITE;
/*!40000 ALTER TABLE `medical_records` DISABLE KEYS */;
INSERT INTO `medical_records` VALUES (1,1,1,'Hypertension','Medication + Lifestyle','2025-01-15'),(2,2,2,'Eczema','Ointment + Tablets','2025-01-16');
/*!40000 ALTER TABLE `medical_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medication_inventory`
--

DROP TABLE IF EXISTS `medication_inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medication_inventory` (
  `med_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `expiry` date DEFAULT NULL,
  PRIMARY KEY (`med_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medication_inventory`
--

LOCK TABLES `medication_inventory` WRITE;
/*!40000 ALTER TABLE `medication_inventory` DISABLE KEYS */;
/*!40000 ALTER TABLE `medication_inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mental_health_record`
--

DROP TABLE IF EXISTS `mental_health_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mental_health_record` (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `diagnosis` text,
  `session_notes` text,
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mental_health_record`
--

LOCK TABLES `mental_health_record` WRITE;
/*!40000 ALTER TABLE `mental_health_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `mental_health_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_satisfaction_survey`
--

DROP TABLE IF EXISTS `patient_satisfaction_survey`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_satisfaction_survey` (
  `survey_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `comments` text,
  `survey_date` date DEFAULT NULL,
  PRIMARY KEY (`survey_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_satisfaction_survey`
--

LOCK TABLES `patient_satisfaction_survey` WRITE;
/*!40000 ALTER TABLE `patient_satisfaction_survey` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_satisfaction_survey` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_transport_record`
--

DROP TABLE IF EXISTS `patient_transport_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_transport_record` (
  `transport_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `vehicle` varchar(100) DEFAULT NULL,
  `date` date DEFAULT NULL,
  PRIMARY KEY (`transport_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_transport_record`
--

LOCK TABLES `patient_transport_record` WRITE;
/*!40000 ALTER TABLE `patient_transport_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_transport_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `first_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact_number` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `medical_history` text COLLATE utf8mb4_general_ci,
  `created_at` date DEFAULT NULL,
  `patient_id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`patient_id`),
  CONSTRAINT `patients_chk_1` CHECK ((`gender` in (_utf8mb4'M',_utf8mb4'F',_utf8mb4'O')))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES ('John','Doe','1985-05-15','M','555-1234','123 Elm St, Springfield, IL','john.doe@email.com','Hypertension',NULL,1),('Jane','Smith','1992-08-22','F','555-5678','456 Oak St, Springfield, IL','jane.smith@email.com','Asthma',NULL,2),('Michael','Johnson','1975-02-10','M','555-8765','789 Pine St, Springfield, IL','michael.johnson@email.com','Diabetes',NULL,3),('Emily','Davis','2000-11-30','F','555-4321','321 Birch St, Springfield, IL','emily.davis@email.com','None',NULL,4),('Daniel','Brown','1990-03-25','M','555-6543','654 Maple St, Springfield, IL','daniel.brown@email.com','Migraine',NULL,5),('Olivia','Martinez','1980-07-10','F','555-9876','987 Cedar St, Springfield, IL','olivia.martinez@email.com','Arthritis',NULL,6),('James','Wilson','1965-01-14','M','555-1357','159 Elm St, Springfield, IL','james.wilson@email.com','Heart disease',NULL,7),('Sophia','Moore','1995-04-05','F','555-2468','753 Oak St, Springfield, IL','sophia.moore@email.com','None',NULL,8),('David','Taylor','1983-09-20','M','555-3579','369 Pine St, Springfield, IL','david.taylor@email.com','High cholesterol',NULL,9),('Isabella','Anderson','2005-12-01','F','555-4680','741 Birch St, Springfield, IL','isabella.anderson@email.com','None',NULL,10),('John','Doe','1985-05-15','M','555-1234','123 Elm St, Springfield, IL','john.doe@email.com','Hypertension',NULL,11),('Jane','Smith','1992-08-22','F','555-5678','456 Oak St, Springfield, IL','jane.smith@email.com','Asthma',NULL,12),('Michael','Johnson','1975-02-10','M','555-8765','789 Pine St, Springfield, IL','michael.johnson@email.com','Diabetes',NULL,13),('Emily','Davis','2000-11-30','F','555-4321','321 Birch St, Springfield, IL','emily.davis@email.com','None',NULL,14),('Daniel','Brown','1990-03-25','M','555-6543','654 Maple St, Springfield, IL','daniel.brown@email.com','Migraine',NULL,15),('Olivia','Martinez','1980-07-10','F','555-9876','987 Cedar St, Springfield, IL','olivia.martinez@email.com','Arthritis',NULL,16),('James','Wilson','1965-01-14','M','555-1357','159 Elm St, Springfield, IL','james.wilson@email.com','Heart disease',NULL,17),('Sophia','Moore','1995-04-05','F','555-2468','753 Oak St, Springfield, IL','sophia.moore@email.com','None',NULL,18),('David','Taylor','1983-09-20','M','555-3579','369 Pine St, Springfield, IL','david.taylor@email.com','High cholesterol',NULL,19),('Isabella','Anderson','2005-12-01','F','555-4680','741 Birch St, Springfield, IL','isabella.anderson@email.com','None',NULL,20),('John','Doe','1985-05-15','M','555-1234','123 Elm St, Springfield, IL','john.doe@email.com','Hypertension',NULL,21),('Jane','Smith','1992-08-22','F','555-5678','456 Oak St, Springfield, IL','jane.smith@email.com','Asthma',NULL,22),('Michael','Johnson','1975-02-10','M','555-8765','789 Pine St, Springfield, IL','michael.johnson@email.com','Diabetes',NULL,23),('Emily','Davis','2000-11-30','F','555-4321','321 Birch St, Springfield, IL','emily.davis@email.com','None',NULL,24),('Daniel','Brown','1990-03-25','M','555-6543','654 Maple St, Springfield, IL','daniel.brown@email.com','Migraine',NULL,25),('Olivia','Martinez','1980-07-10','F','555-9876','987 Cedar St, Springfield, IL','olivia.martinez@email.com','Arthritis',NULL,26),('James','Wilson','1965-01-14','M','555-1357','159 Elm St, Springfield, IL','james.wilson@email.com','Heart disease',NULL,27),('Sophia','Moore','1995-04-05','F','555-2468','753 Oak St, Springfield, IL','sophia.moore@email.com','None',NULL,28),('David','Taylor','1983-09-20','M','555-3579','369 Pine St, Springfield, IL','david.taylor@email.com','High cholesterol',NULL,29),('Isabella','Anderson','2005-12-01','F','555-4680','741 Birch St, Springfield, IL','isabella.anderson@email.com','None',NULL,30);
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients_allergy_record`
--

DROP TABLE IF EXISTS `patients_allergy_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients_allergy_record` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `allergy_id` int DEFAULT NULL,
  `noted_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients_allergy_record`
--

LOCK TABLES `patients_allergy_record` WRITE;
/*!40000 ALTER TABLE `patients_allergy_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients_allergy_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients_care_plan`
--

DROP TABLE IF EXISTS `patients_care_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients_care_plan` (
  `careplan_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `careplan_title` varchar(200) NOT NULL,
  `diagnosis` varchar(250) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `careplan_status` enum('Active','Completed','Paused','Cancelled') DEFAULT 'Active',
  `goals` text,
  `interventions` text,
  `assigned_doctor` varchar(150) DEFAULT NULL,
  `assigned_nurse` varchar(150) DEFAULT NULL,
  `review_date` date DEFAULT NULL,
  `progress_notes` text,
  `last_updated` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`careplan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients_care_plan`
--

LOCK TABLES `patients_care_plan` WRITE;
/*!40000 ALTER TABLE `patients_care_plan` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients_care_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients_condition_monitor`
--

DROP TABLE IF EXISTS `patients_condition_monitor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients_condition_monitor` (
  `monitor_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `condition_details` text,
  `updated_at` date DEFAULT NULL,
  PRIMARY KEY (`monitor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients_condition_monitor`
--

LOCK TABLES `patients_condition_monitor` WRITE;
/*!40000 ALTER TABLE `patients_condition_monitor` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients_condition_monitor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients_genetic_info`
--

DROP TABLE IF EXISTS `patients_genetic_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients_genetic_info` (
  `genetic_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `genetic_condition` varchar(200) DEFAULT NULL,
  `test_date` date DEFAULT NULL,
  `risk_factor_level` enum('Low','Moderate','High') DEFAULT NULL,
  `genetic_report` text,
  PRIMARY KEY (`genetic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients_genetic_info`
--

LOCK TABLES `patients_genetic_info` WRITE;
/*!40000 ALTER TABLE `patients_genetic_info` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients_genetic_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients_lifestyle_habits`
--

DROP TABLE IF EXISTS `patients_lifestyle_habits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients_lifestyle_habits` (
  `lifestyle_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `smoking_status` enum('Never','Former','Current') DEFAULT 'Never',
  `alcohol_consumption` enum('None','Occasional','Regular') DEFAULT NULL,
  `exercise_frequency` enum('None','Low','Moderate','High') DEFAULT NULL,
  `diet_type` varchar(150) DEFAULT NULL,
  `sleep_hours` int DEFAULT NULL,
  `stress_level` enum('Low','Moderate','High') DEFAULT NULL,
  `notes` text,
  PRIMARY KEY (`lifestyle_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients_lifestyle_habits`
--

LOCK TABLES `patients_lifestyle_habits` WRITE;
/*!40000 ALTER TABLE `patients_lifestyle_habits` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients_lifestyle_habits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients_medication_adherence`
--

DROP TABLE IF EXISTS `patients_medication_adherence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients_medication_adherence` (
  `adherence_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `medication_name` varchar(150) NOT NULL,
  `prescribed_dosage` varchar(100) DEFAULT NULL,
  `adherence_level` enum('Poor','Moderate','Good','Excellent') NOT NULL,
  `last_checked_date` date DEFAULT NULL,
  `comments` text,
  PRIMARY KEY (`adherence_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients_medication_adherence`
--

LOCK TABLES `patients_medication_adherence` WRITE;
/*!40000 ALTER TABLE `patients_medication_adherence` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients_medication_adherence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients_referral_followup`
--

DROP TABLE IF EXISTS `patients_referral_followup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients_referral_followup` (
  `followup_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `referred_by` varchar(150) DEFAULT NULL,
  `referred_to` varchar(150) DEFAULT NULL,
  `referral_reason` text,
  `followup_date` date DEFAULT NULL,
  `followup_status` enum('Pending','Completed','Cancelled') DEFAULT 'Pending',
  `notes` text,
  PRIMARY KEY (`followup_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients_referral_followup`
--

LOCK TABLES `patients_referral_followup` WRITE;
/*!40000 ALTER TABLE `patients_referral_followup` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients_referral_followup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients_support_group`
--

DROP TABLE IF EXISTS `patients_support_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients_support_group` (
  `group_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `group_name` varchar(200) DEFAULT NULL,
  `joined_date` date DEFAULT NULL,
  PRIMARY KEY (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients_support_group`
--

LOCK TABLES `patients_support_group` WRITE;
/*!40000 ALTER TABLE `patients_support_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients_support_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_record`
--

DROP TABLE IF EXISTS `payment_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_record` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  PRIMARY KEY (`payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_record`
--

LOCK TABLES `payment_record` WRITE;
/*!40000 ALTER TABLE `payment_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pharmacy`
--

DROP TABLE IF EXISTS `pharmacy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pharmacy` (
  `pharmacy_id` int NOT NULL,
  `medicine_id` int DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `prescription_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pharmacy`
--

LOCK TABLES `pharmacy` WRITE;
/*!40000 ALTER TABLE `pharmacy` DISABLE KEYS */;
INSERT INTO `pharmacy` VALUES (1,1,1,10,'2024-10-11'),(2,2,3,15,'2024-10-10'),(3,3,5,5,'2024-10-09'),(4,4,2,20,'2024-10-08'),(5,5,4,30,'2024-10-07'),(6,6,6,25,'2024-10-06'),(7,7,7,10,'2024-10-05'),(8,8,8,50,'2024-10-04'),(9,9,9,100,'2024-10-03'),(10,10,10,30,'2024-10-02');
/*!40000 ALTER TABLE `pharmacy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `physio_session`
--

DROP TABLE IF EXISTS `physio_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `physio_session` (
  `session_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `therapist` varchar(150) DEFAULT NULL,
  `session_date` date DEFAULT NULL,
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `physio_session`
--

LOCK TABLES `physio_session` WRITE;
/*!40000 ALTER TABLE `physio_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `physio_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription`
--

DROP TABLE IF EXISTS `prescription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescription` (
  `prescription_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `prescription_date` date DEFAULT NULL,
  `medication_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dosage` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `frequency` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `duration` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `notes` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`prescription_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription`
--

LOCK TABLES `prescription` WRITE;
/*!40000 ALTER TABLE `prescription` DISABLE KEYS */;
INSERT INTO `prescription` VALUES (1,1,3,'2024-11-10','Paracetamol','500mg','Every 6 hours','5 days','For pain relief'),(2,2,4,'2024-11-11','Amoxicillin','250mg','Every 8 hours','7 days','For bacterial infection'),(3,3,2,'2024-11-12','Metformin','500mg','Twice daily','Indefinite','For diabetes management'),(4,4,5,'2024-11-13','Aspirin','75mg','Once daily','30 days','For blood thinning'),(5,5,1,'2024-11-14','Ibuprofen','200mg','Every 4 hours','3 days','For fever and pain'),(6,1,1,'2025-11-27','Test 1','dguheio','test 1','234','test 123');
/*!40000 ALTER TABLE `prescription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_order`
--

DROP TABLE IF EXISTS `purchase_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_order` (
  `po_id` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int DEFAULT NULL,
  `po_date` date DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT '0.00',
  `status` enum('Pending','Received','Cancelled') DEFAULT 'Pending',
  `remarks` text,
  PRIMARY KEY (`po_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `purchase_order_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`supplier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_order`
--

LOCK TABLES `purchase_order` WRITE;
/*!40000 ALTER TABLE `purchase_order` DISABLE KEYS */;
/*!40000 ALTER TABLE `purchase_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_order_items`
--

DROP TABLE IF EXISTS `purchase_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_order_items` (
  `po_item_id` int NOT NULL AUTO_INCREMENT,
  `po_id` int NOT NULL,
  `item_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`po_item_id`),
  KEY `po_id` (`po_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `purchase_order_items_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_order` (`po_id`),
  CONSTRAINT `purchase_order_items_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_order_items`
--

LOCK TABLES `purchase_order_items` WRITE;
/*!40000 ALTER TABLE `purchase_order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `purchase_order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `referral`
--

DROP TABLE IF EXISTS `referral`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `referral` (
  `referral_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `referred_to` varchar(150) DEFAULT NULL,
  `reason` text,
  `date` date DEFAULT NULL,
  PRIMARY KEY (`referral_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referral`
--

LOCK TABLES `referral` WRITE;
/*!40000 ALTER TABLE `referral` DISABLE KEYS */;
/*!40000 ALTER TABLE `referral` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rehabilitation_program`
--

DROP TABLE IF EXISTS `rehabilitation_program`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rehabilitation_program` (
  `rehab_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `program_type` varchar(150) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `therapist_name` varchar(150) DEFAULT NULL,
  `progress_notes` text,
  `status` enum('Ongoing','Completed','Dropped') DEFAULT 'Ongoing',
  PRIMARY KEY (`rehab_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rehabilitation_program`
--

LOCK TABLES `rehabilitation_program` WRITE;
/*!40000 ALTER TABLE `rehabilitation_program` DISABLE KEYS */;
/*!40000 ALTER TABLE `rehabilitation_program` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_assign`
--

DROP TABLE IF EXISTS `room_assign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_assign` (
  `assign_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `room_number` varchar(20) DEFAULT NULL,
  `assigned_date` date DEFAULT NULL,
  `discharge_date` date DEFAULT NULL,
  PRIMARY KEY (`assign_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_assign`
--

LOCK TABLES `room_assign` WRITE;
/*!40000 ALTER TABLE `room_assign` DISABLE KEYS */;
/*!40000 ALTER TABLE `room_assign` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_assignments`
--

DROP TABLE IF EXISTS `room_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_assignments` (
  `assignment_id` int NOT NULL,
  `room_id` int DEFAULT NULL,
  `staff_id` int DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `assignment_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `end_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_assignments`
--

LOCK TABLES `room_assignments` WRITE;
/*!40000 ALTER TABLE `room_assignments` DISABLE KEYS */;
INSERT INTO `room_assignments` VALUES (1,1,1,NULL,'2024-10-11 18:30:00','2025-05-08 10:45:30'),(2,2,NULL,1,'2024-10-10 18:30:00','2024-10-14 18:30:00'),(3,3,NULL,2,'2024-10-09 18:30:00','2024-10-11 18:30:00'),(4,4,3,NULL,'2024-10-09 18:30:00','2025-05-08 10:45:30'),(5,5,NULL,NULL,'2024-10-08 18:30:00','2025-05-08 10:45:30');
/*!40000 ALTER TABLE `room_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_types`
--

DROP TABLE IF EXISTS `room_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_types` (
  `room_type_id` int NOT NULL,
  `room_type_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_types`
--

LOCK TABLES `room_types` WRITE;
/*!40000 ALTER TABLE `room_types` DISABLE KEYS */;
INSERT INTO `room_types` VALUES (1,'ICU','ICU for critical care patients'),(2,'Laboratory','Laboratories for medical testing and diagnostics'),(3,'Cosmetic','Rooms for cosmetic surgeries and treatments'),(4,'Operating','Operating rooms for surgeries'),(5,'Staff','Staff rooms for hospital employees');
/*!40000 ALTER TABLE `room_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `room_id` int NOT NULL,
  `room_number` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `room_type_id` int DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_serviced` date DEFAULT NULL,
  CONSTRAINT `rooms_chk_1` CHECK ((`status` in (_utf8mb4'Available',_utf8mb4'Occupied',_utf8mb4'Under Maintenance')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,'ICU101',1,2,'Available','2024-10-01'),(2,'LAB201',2,4,'Occupied','2024-10-05'),(3,'COS301',3,1,'Under Maintenance','2024-10-10'),(4,'OPR401',4,2,'Available','2024-10-01'),(5,'STF501',5,3,'Occupied','2024-09-20');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shift`
--

DROP TABLE IF EXISTS `shift`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shift` (
  `shift_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int DEFAULT NULL,
  `shift_type` enum('Morning','Evening','Night') DEFAULT NULL,
  `shift_date` date DEFAULT NULL,
  PRIMARY KEY (`shift_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shift`
--

LOCK TABLES `shift` WRITE;
/*!40000 ALTER TABLE `shift` DISABLE KEYS */;
/*!40000 ALTER TABLE `shift` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shift_schedule`
--

DROP TABLE IF EXISTS `shift_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shift_schedule` (
  `schedule_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int DEFAULT NULL,
  `shift_type` varchar(50) DEFAULT NULL,
  `schedule_date` date DEFAULT NULL,
  PRIMARY KEY (`schedule_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shift_schedule`
--

LOCK TABLES `shift_schedule` WRITE;
/*!40000 ALTER TABLE `shift_schedule` DISABLE KEYS */;
/*!40000 ALTER TABLE `shift_schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `staff_id` int NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `department_id` int DEFAULT NULL,
  `contact_number` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_general_ci,
  `hire_date` date DEFAULT NULL,
  CONSTRAINT `staff_chk_1` CHECK ((`role` in (_utf8mb4'Nurse',_utf8mb4'Worker',_utf8mb4'Admin',_utf8mb4'Pharmacist',_utf8mb4'Technician',_utf8mb4'Lab Assistant',_utf8mb4'Driver')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Alice','Johnson','Nurse',1,'555-0100','alice.johnson@hospital.com','123 Elm St','2023-08-01'),(2,'Bob','Smith','Technician',2,'555-0101','bob.smith@hospital.com','456 Oak St','2022-07-15'),(3,'Charlie','Brown','Admin',3,'555-0102','charlie.brown@hospital.com','789 Pine St','2021-09-10'),(4,'David','Lee','Pharmacist',4,'555-0103','david.lee@hospital.com','321 Maple St','2020-12-05'),(5,'Eva','Davis','Worker',5,'555-0104','eva.davis@hospital.com','654 Birch St','2024-03-20'),(6,'Frank','Wilson','Nurse',1,'555-0105','frank.wilson@hospital.com','987 Cedar St','2022-02-25'),(7,'Grace','Moore','Technician',2,'555-0106','grace.moore@hospital.com','321 Oak St','2021-01-15'),(8,'Helen','Taylor','Admin',3,'555-0107','helen.taylor@hospital.com','654 Pine St','2020-08-30'),(9,'Ivy','Anderson','Pharmacist',4,'555-0108','ivy.anderson@hospital.com','123 Birch St','2023-06-25'),(10,'James','Thomas','Worker',5,'555-0109','james.thomas@hospital.com','432 Maple St','2024-09-10'),(11,'John','Doe','Driver',1,'555-0110','john.doe@hospital.com','123 Maple St','2024-04-01'),(12,'Sarah','Miller','Driver',2,'555-0111','sarah.miller@hospital.com','456 Oak St','2024-05-15'),(13,'Michael','Taylor','Driver',3,'555-0112','michael.taylor@hospital.com','789 Pine St','2024-06-10'),(14,'Olivia','Martinez','Driver',4,'555-0113','olivia.martinez@hospital.com','321 Birch St','2024-07-22'),(15,'David','Jackson','Driver',5,'555-0114','david.jackson@hospital.com','654 Cedar St','2024-08-01'),(1,'Alice','Johnson','Nurse',1,'555-0100','alice.johnson@hospital.com','123 Elm St','2023-08-01'),(2,'Bob','Smith','Technician',2,'555-0101','bob.smith@hospital.com','456 Oak St','2022-07-15'),(3,'Charlie','Brown','Admin',3,'555-0102','charlie.brown@hospital.com','789 Pine St','2021-09-10'),(4,'David','Lee','Pharmacist',4,'555-0103','david.lee@hospital.com','321 Maple St','2020-12-05'),(5,'Eva','Davis','Worker',5,'555-0104','eva.davis@hospital.com','654 Birch St','2024-03-20'),(6,'Frank','Wilson','Nurse',1,'555-0105','frank.wilson@hospital.com','987 Cedar St','2022-02-25'),(7,'Grace','Moore','Technician',2,'555-0106','grace.moore@hospital.com','321 Oak St','2021-01-15'),(8,'Helen','Taylor','Admin',3,'555-0107','helen.taylor@hospital.com','654 Pine St','2020-08-30'),(9,'Ivy','Anderson','Pharmacist',4,'555-0108','ivy.anderson@hospital.com','123 Birch St','2023-06-25'),(10,'James','Thomas','Worker',5,'555-0109','james.thomas@hospital.com','432 Maple St','2024-09-10'),(11,'John','Doe','Driver',1,'555-0110','john.doe@hospital.com','123 Maple St','2024-04-01'),(12,'Sarah','Miller','Driver',2,'555-0111','sarah.miller@hospital.com','456 Oak St','2024-05-15'),(13,'Michael','Taylor','Driver',3,'555-0112','michael.taylor@hospital.com','789 Pine St','2024-06-10'),(14,'Olivia','Martinez','Driver',4,'555-0113','olivia.martinez@hospital.com','321 Birch St','2024-07-22'),(15,'David','Jackson','Driver',5,'555-0114','david.jackson@hospital.com','654 Cedar St','2024-08-01');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff_attendance`
--

DROP TABLE IF EXISTS `staff_attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff_attendance` (
  `attendance_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int DEFAULT NULL,
  `date` date DEFAULT NULL,
  `status` enum('Present','Absent','Leave') DEFAULT NULL,
  PRIMARY KEY (`attendance_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_attendance`
--

LOCK TABLES `staff_attendance` WRITE;
/*!40000 ALTER TABLE `staff_attendance` DISABLE KEYS */;
/*!40000 ALTER TABLE `staff_attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_balance`
--

DROP TABLE IF EXISTS `stock_balance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_balance` (
  `item_id` int NOT NULL,
  `total_stock` int DEFAULT '0',
  `last_updated` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`item_id`),
  CONSTRAINT `stock_balance_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_balance`
--

LOCK TABLES `stock_balance` WRITE;
/*!40000 ALTER TABLE `stock_balance` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_balance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_entries`
--

DROP TABLE IF EXISTS `stock_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_entries` (
  `stock_entry_id` int NOT NULL AUTO_INCREMENT,
  `item_id` int NOT NULL,
  `po_id` int DEFAULT NULL,
  `batch_number` varchar(100) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `quantity_received` int NOT NULL,
  `purchase_price` decimal(10,2) DEFAULT NULL,
  `mrp_price` decimal(10,2) DEFAULT NULL,
  `gst_percent` decimal(5,2) DEFAULT NULL,
  `invoice_number` varchar(100) DEFAULT NULL,
  `received_date` date DEFAULT NULL,
  PRIMARY KEY (`stock_entry_id`),
  KEY `item_id` (`item_id`),
  KEY `po_id` (`po_id`),
  CONSTRAINT `stock_entries_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`),
  CONSTRAINT `stock_entries_ibfk_2` FOREIGN KEY (`po_id`) REFERENCES `purchase_order` (`po_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_entries`
--

LOCK TABLES `stock_entries` WRITE;
/*!40000 ALTER TABLE `stock_entries` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_entries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_in`
--

DROP TABLE IF EXISTS `stock_in`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_in` (
  `stock_in_id` int NOT NULL AUTO_INCREMENT,
  `item_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `purchase_price` decimal(10,2) DEFAULT NULL,
  `date_in` datetime DEFAULT NULL,
  `supplier_id` int DEFAULT NULL,
  PRIMARY KEY (`stock_in_id`),
  KEY `item_id` (`item_id`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `stock_in_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`),
  CONSTRAINT `stock_in_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_in`
--

LOCK TABLES `stock_in` WRITE;
/*!40000 ALTER TABLE `stock_in` DISABLE KEYS */;
INSERT INTO `stock_in` VALUES (1,1,50,45.00,'2025-01-01 10:00:00',1),(2,2,200,5.00,'2025-01-02 11:00:00',2);
/*!40000 ALTER TABLE `stock_in` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_issue`
--

DROP TABLE IF EXISTS `stock_issue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_issue` (
  `issue_id` int NOT NULL AUTO_INCREMENT,
  `item_id` int NOT NULL,
  `department_id` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `issued_to` varchar(100) DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  `remarks` text,
  PRIMARY KEY (`issue_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `stock_issue_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_issue`
--

LOCK TABLES `stock_issue` WRITE;
/*!40000 ALTER TABLE `stock_issue` DISABLE KEYS */;
INSERT INTO `stock_issue` VALUES (1,1,4,20,'Pharmacy Staff','2025-01-10','Daily medicine requirement'),(2,2,3,50,'Dr. Sharma','2025-01-12','Surgery consumables'),(3,3,1,30,'Nurse Team','2025-01-14','COVID precaution'),(4,4,2,2,'ICU Team','2025-01-15','Equipment check');
/*!40000 ALTER TABLE `stock_issue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_out`
--

DROP TABLE IF EXISTS `stock_out`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_out` (
  `stock_out_id` int NOT NULL AUTO_INCREMENT,
  `item_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `used_for` enum('Patient','Operation','Ward','General') DEFAULT 'General',
  `date_out` datetime DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`stock_out_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `stock_out_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_out`
--

LOCK TABLES `stock_out` WRITE;
/*!40000 ALTER TABLE `stock_out` DISABLE KEYS */;
INSERT INTO `stock_out` VALUES (1,1,10,'Patient','2025-01-05 14:00:00','Given to OPD patient'),(2,2,30,'Operation','2025-01-04 12:30:00','Used in surgery');
/*!40000 ALTER TABLE `stock_out` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_return`
--

DROP TABLE IF EXISTS `stock_return`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_return` (
  `return_id` int NOT NULL AUTO_INCREMENT,
  `item_id` int NOT NULL,
  `department_id` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `return_date` date DEFAULT NULL,
  `reason` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`return_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `stock_return_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `inventory_items` (`item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_return`
--

LOCK TABLES `stock_return` WRITE;
/*!40000 ALTER TABLE `stock_return` DISABLE KEYS */;
INSERT INTO `stock_return` VALUES (1,1,4,5,'2025-01-15','Excess stock'),(2,2,3,10,'2025-01-18','Unused after surgery'),(3,3,1,3,'2025-01-20','Not required'),(4,4,2,1,'2025-01-22','Faulty device');
/*!40000 ALTER TABLE `stock_return` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier`
--

DROP TABLE IF EXISTS `supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text,
  `gst_number` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`supplier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier`
--

LOCK TABLES `supplier` WRITE;
/*!40000 ALTER TABLE `supplier` DISABLE KEYS */;
/*!40000 ALTER TABLE `supplier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `suppliers`
--

LOCK TABLES `suppliers` WRITE;
/*!40000 ALTER TABLE `suppliers` DISABLE KEYS */;
INSERT INTO `suppliers` VALUES (1,'Medico Pharma','9876543210','contact@medico.com','Mumbai','2025-11-26 05:38:08'),(2,'SurgiWorld','9123456789','info@surgiworld.com','Pune','2025-11-26 05:38:08'),(3,'HealthCare Pharma','9876543210','contact@hcp.com','Mumbai','2025-12-10 06:23:08'),(4,'MedPlus Supplies','9123456780','sales@medplus.com','Pune','2025-12-10 06:23:08'),(5,'Surgical House','9988776655','info@surgicalhouse.com','Delhi','2025-12-10 06:23:08');
/*!40000 ALTER TABLE `suppliers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `surgery`
--

DROP TABLE IF EXISTS `surgery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `surgery` (
  `surgery_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `surgery_name` varchar(150) DEFAULT NULL,
  `surgery_date` date DEFAULT NULL,
  `surgeon` varchar(150) DEFAULT NULL,
  `notes` text,
  PRIMARY KEY (`surgery_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `surgery`
--

LOCK TABLES `surgery` WRITE;
/*!40000 ALTER TABLE `surgery` DISABLE KEYS */;
INSERT INTO `surgery` VALUES (1,1,'Appendix Removal','2024-12-20','Dr. Anil',NULL);
/*!40000 ALTER TABLE `surgery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `surgery_schedule`
--

DROP TABLE IF EXISTS `surgery_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `surgery_schedule` (
  `schedule_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `surgery_name` varchar(200) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `surgeon` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`schedule_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `surgery_schedule`
--

LOCK TABLES `surgery_schedule` WRITE;
/*!40000 ALTER TABLE `surgery_schedule` DISABLE KEYS */;
/*!40000 ALTER TABLE `surgery_schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `telehealth_appointment`
--

DROP TABLE IF EXISTS `telehealth_appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `telehealth_appointment` (
  `appointment_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `doctor` varchar(150) DEFAULT NULL,
  `date_time` datetime DEFAULT NULL,
  `mode` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`appointment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `telehealth_appointment`
--

LOCK TABLES `telehealth_appointment` WRITE;
/*!40000 ALTER TABLE `telehealth_appointment` DISABLE KEYS */;
/*!40000 ALTER TABLE `telehealth_appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visit_history`
--

DROP TABLE IF EXISTS `visit_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visit_history` (
  `visit_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `visit_date` date DEFAULT NULL,
  `doctor` varchar(150) DEFAULT NULL,
  `reason` text,
  PRIMARY KEY (`visit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visit_history`
--

LOCK TABLES `visit_history` WRITE;
/*!40000 ALTER TABLE `visit_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `visit_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vital_sign`
--

DROP TABLE IF EXISTS `vital_sign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vital_sign` (
  `vital_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `temperature` decimal(4,1) DEFAULT NULL,
  `pulse` int DEFAULT NULL,
  `bp` varchar(20) DEFAULT NULL,
  `recorded_date` date DEFAULT NULL,
  PRIMARY KEY (`vital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vital_sign`
--

LOCK TABLES `vital_sign` WRITE;
/*!40000 ALTER TABLE `vital_sign` DISABLE KEYS */;
/*!40000 ALTER TABLE `vital_sign` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workers`
--

DROP TABLE IF EXISTS `workers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workers` (
  `worker_id` int NOT NULL,
  `staff_id` int DEFAULT NULL,
  `job_title` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `work_schedule` text COLLATE utf8mb4_general_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workers`
--

LOCK TABLES `workers` WRITE;
/*!40000 ALTER TABLE `workers` DISABLE KEYS */;
INSERT INTO `workers` VALUES (1,1,'Cleaner','8:00 AM - 4:00 PM'),(2,2,'Security Guard','9:00 AM - 5:00 PM'),(3,3,'Janitor','10:00 AM - 6:00 PM'),(4,4,'Cook','7:00 AM - 3:00 PM'),(5,5,'Cleaner','6:00 AM - 2:00 PM'),(6,6,'Security Guard','11:00 AM - 7:00 PM'),(7,7,'Janitor','8:00 AM - 4:00 PM'),(8,8,'Cook','10:00 AM - 6:00 PM'),(9,9,'Cleaner','8:00 AM - 4:00 PM'),(10,10,'Security Guard','12:00 PM - 8:00 PM');
/*!40000 ALTER TABLE `workers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-13 18:35:51
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: newschema
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `ambulance`
--

DROP TABLE IF EXISTS `ambulance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ambulance` (
  `ambulance_id` int NOT NULL AUTO_INCREMENT,
  `ambulance_number` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `availability` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `driver_id` int DEFAULT NULL,
  `last_service_date` date DEFAULT NULL,
  PRIMARY KEY (`ambulance_id`),
  CONSTRAINT `ambulance_chk_1` CHECK ((`availability` in (_utf8mb4'Available',_utf8mb4'On Duty',_utf8mb4'Maintenance')))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ambulance`
--

LOCK TABLES `ambulance` WRITE;
/*!40000 ALTER TABLE `ambulance` DISABLE KEYS */;
INSERT INTO `ambulance` VALUES (1,'AMB001','Available',1,'2024-10-10'),(2,'AMB002','On Duty',2,'2024-10-08'),(3,'AMB003','Maintenance',3,'2024-09-20'),(4,'AMB004','Available',4,'2024-09-30'),(5,'AMB005','Available',5,'2024-10-05'),(6,'AMB006','On Duty',6,'2024-10-02'),(7,'AMB007','Maintenance',7,'2024-09-15'),(8,'AMB008','Available',8,'2024-10-01'),(9,'AMB009','On Duty',9,'2024-10-03'),(10,'AMB010','Maintenance',10,'2024-09-25');
/*!40000 ALTER TABLE `ambulance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ambulance_log`
--

DROP TABLE IF EXISTS `ambulance_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ambulance_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `ambulance_id` int DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `pickup_location` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dropoff_location` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pickup_time` datetime DEFAULT NULL,
  `dropoff_time` datetime DEFAULT NULL,
  `status` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  CONSTRAINT `ambulance_log_chk_1` CHECK ((`status` in (_utf8mb4'Completed',_utf8mb4'In Progress',_utf8mb4'Canceled')))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ambulance_log`
--

LOCK TABLES `ambulance_log` WRITE;
/*!40000 ALTER TABLE `ambulance_log` DISABLE KEYS */;
INSERT INTO `ambulance_log` VALUES (1,1,1,'123 Main St','City Hospital','2024-10-11 08:30:00','2024-10-11 09:00:00','Completed'),(2,2,3,'456 Elm St','County Clinic','2024-10-10 14:00:00','2024-10-10 14:30:00','Completed'),(3,3,4,'789 Oak St','General Hospital','2024-10-09 10:00:00','2024-10-09 10:30:00','In Progress'),(4,4,2,'321 Pine St','Downtown Medical Center','2024-10-08 12:00:00','2024-10-08 12:30:00','Canceled'),(5,5,5,'654 Maple St','State Hospital','2024-10-07 09:00:00','2024-10-07 09:30:00','Completed'),(6,6,7,'234 Birch St','City Hospital','2024-10-06 13:00:00','2024-10-06 13:45:00','Completed'),(7,7,6,'567 Cedar St','General Hospital','2024-10-05 15:30:00','2024-10-05 16:00:00','In Progress'),(8,8,8,'890 Willow St','Downtown Medical Center','2024-10-04 16:15:00','2024-10-04 16:45:00','Completed'),(9,9,9,'135 Ash St','County Clinic','2024-10-03 11:00:00','2024-10-03 11:30:00','Canceled'),(10,10,10,'246 Oak St','State Hospital','2024-10-02 17:00:00','2024-10-02 17:30:00','Completed');
/*!40000 ALTER TABLE `ambulance_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `appointment_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `doctor_id` int DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `purpose` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'Scheduled',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`appointment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,1,1,'2024-11-20','09:00:00','Heart checkup','Scheduled','2025-05-08 10:45:29'),(2,2,2,'2024-11-21','10:00:00','Neurology consultation','Scheduled','2025-05-08 10:45:29'),(3,3,3,'2024-11-22','11:00:00','Knee pain','Scheduled','2025-05-08 10:45:29'),(4,4,4,'2024-11-23','14:00:00','Skin rash','Scheduled','2025-05-08 10:45:29'),(5,5,5,'2024-11-24','15:00:00','Child vaccination','Scheduled','2025-05-08 10:45:29'),(6,6,6,'2024-11-25','16:00:00','Gallbladder surgery','Scheduled','2025-05-08 10:45:29'),(7,7,7,'2024-11-26','09:30:00','Gynecological checkup','Scheduled','2025-05-08 10:45:29'),(8,8,8,'2024-11-27','10:30:00','Mental health evaluation','Scheduled','2025-05-08 10:45:29'),(9,9,9,'2024-11-28','13:00:00','Eye checkup','Scheduled','2025-05-08 10:45:29'),(10,10,10,'2024-11-29','14:30:00','Ear examination','Scheduled','2025-05-08 10:45:29');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing`
--

DROP TABLE IF EXISTS `billing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing` (
  `bill_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `appointment_id` int DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_status` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `payment_date` date DEFAULT NULL,
  `insurance_provider` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`bill_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing`
--

LOCK TABLES `billing` WRITE;
/*!40000 ALTER TABLE `billing` DISABLE KEYS */;
INSERT INTO `billing` VALUES (1,1,1,100.00,'Pending',NULL,'Blue Cross','2025-05-08 10:45:29'),(2,2,2,150.00,'Paid','2024-11-21','Aetna','2025-05-08 10:45:29'),(3,3,3,200.00,'Pending',NULL,'Cigna','2025-05-08 10:45:29'),(4,4,4,120.00,'Paid','2024-11-22','UnitedHealthcare','2025-05-08 10:45:29'),(5,5,5,80.00,'Pending',NULL,'Blue Cross','2025-05-08 10:45:29'),(6,6,6,500.00,'Paid','2024-11-23','Aetna','2025-05-08 10:45:29'),(7,7,7,250.00,'Pending',NULL,'Cigna','2025-05-08 10:45:29'),(8,8,8,100.00,'Paid','2024-11-24','UnitedHealthcare','2025-05-08 10:45:29'),(9,9,9,150.00,'Pending',NULL,'Blue Cross','2025-05-08 10:45:29'),(10,10,10,130.00,'Paid','2024-11-25','Aetna','2025-05-08 10:45:29');
/*!40000 ALTER TABLE `billing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blood_bank`
--

DROP TABLE IF EXISTS `blood_bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blood_bank` (
  `blood_id` int NOT NULL AUTO_INCREMENT,
  `blood_type` varchar(3) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `stock_quantity` int DEFAULT NULL,
  `last_updated` date DEFAULT NULL,
  PRIMARY KEY (`blood_id`),
  CONSTRAINT `blood_bank_chk_1` CHECK ((`blood_type` in (_utf8mb4'A+',_utf8mb4'A-',_utf8mb4'B+',_utf8mb4'B-',_utf8mb4'AB+',_utf8mb4'AB-',_utf8mb4'O+',_utf8mb4'O-'))),
  CONSTRAINT `blood_bank_chk_2` CHECK ((`stock_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blood_bank`
--

LOCK TABLES `blood_bank` WRITE;
/*!40000 ALTER TABLE `blood_bank` DISABLE KEYS */;
INSERT INTO `blood_bank` VALUES (1,'A+',20,'2024-10-10'),(2,'A-',15,'2024-10-10'),(3,'B+',30,'2024-10-09'),(4,'B-',10,'2024-10-08'),(5,'AB+',25,'2024-10-07'),(6,'AB-',5,'2024-10-06'),(7,'O+',50,'2024-10-05'),(8,'O-',40,'2024-10-04'),(9,'A+',18,'2024-10-03'),(10,'B-',12,'2024-10-02');
/*!40000 ALTER TABLE `blood_bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cleaning_service`
--

DROP TABLE IF EXISTS `cleaning_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cleaning_service` (
  `service_id` int NOT NULL AUTO_INCREMENT,
  `room_id` int DEFAULT NULL,
  `service_date` date DEFAULT NULL,
  `service_time` time DEFAULT NULL,
  `staff_id` int DEFAULT NULL,
  `notes` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`service_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cleaning_service`
--

LOCK TABLES `cleaning_service` WRITE;
/*!40000 ALTER TABLE `cleaning_service` DISABLE KEYS */;
INSERT INTO `cleaning_service` VALUES (1,1,'2024-11-10','08:00:00',2,'Daily cleaning for ICU'),(2,3,'2024-11-11','09:00:00',4,'Post-surgery cleanup in Operating Room'),(3,5,'2024-11-12','10:30:00',3,'Routine cleaning of staff rooms'),(4,4,'2024-11-13','11:00:00',5,'Cleaning of Cosmetic Surgery room'),(5,2,'2024-11-14','12:00:00',6,'Routine cleaning of Laboratory');
/*!40000 ALTER TABLE `cleaning_service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `location` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Cardiology','2nd Floor'),(2,'Neurology','3rd Floor'),(3,'Orthopedics','4th Floor'),(4,'Dermatology','1st Floor'),(5,'Pediatrics','2nd Floor'),(6,'General Surgery','5th Floor'),(7,'Gynecology','3rd Floor'),(8,'Psychiatry','6th Floor'),(9,'Ophthalmology','4th Floor'),(10,'ENT','1st Floor');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_department`
--

DROP TABLE IF EXISTS `doctor_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_department` (
  `doctor_id` int NOT NULL AUTO_INCREMENT,
  `department_id` int DEFAULT NULL,
  PRIMARY KEY (`doctor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_department`
--

LOCK TABLES `doctor_department` WRITE;
/*!40000 ALTER TABLE `doctor_department` DISABLE KEYS */;
INSERT INTO `doctor_department` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10);
/*!40000 ALTER TABLE `doctor_department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `specialty` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact_number` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `available_schedule` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`doctor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Dr. Alice','Miller','Cardiology','555-1122','alice.miller@email.com','Mon-Wed 9AM-5PM','2025-05-08 10:40:26'),(2,'Dr. Bob','Williams','Neurology','555-2233','bob.williams@email.com','Tue-Thu 10AM-6PM','2025-05-08 10:40:26'),(3,'Dr. Charlie','Brown','Orthopedics','555-3344','charlie.brown@email.com','Mon-Fri 8AM-4PM','2025-05-08 10:40:26'),(4,'Dr. Diana','Jones','Dermatology','555-4455','diana.jones@email.com','Mon-Fri 9AM-5PM','2025-05-08 10:40:26'),(5,'Dr. Eva','Garcia','Pediatrics','555-5566','eva.garcia@email.com','Wed-Fri 10AM-6PM','2025-05-08 10:40:26'),(6,'Dr. Frank','Martinez','General Surgery','555-6677','frank.martinez@email.com','Mon-Tue 8AM-3PM','2025-05-08 10:40:26'),(7,'Dr. Grace','Rodriguez','Gynecology','555-7788','grace.rodriguez@email.com','Tue-Thu 9AM-5PM','2025-05-08 10:40:26'),(8,'Dr. Henry','Lee','Psychiatry','555-8899','henry.lee@email.com','Mon-Fri 9AM-4PM','2025-05-08 10:40:26'),(9,'Dr. Ivy','Lopez','Ophthalmology','555-9900','ivy.lopez@email.com','Mon-Wed 8AM-5PM','2025-05-08 10:40:26'),(10,'Dr. Jack','White','ENT','555-1010','jack.white@email.com','Tue-Fri 10AM-6PM','2025-05-08 10:40:26'),(11,'Dr. Alice','Miller','Cardiology','555-1122','alice.miller@email.com','Mon-Wed 9AM-5PM','2025-05-08 10:45:29'),(12,'Dr. Bob','Williams','Neurology','555-2233','bob.williams@email.com','Tue-Thu 10AM-6PM','2025-05-08 10:45:29'),(13,'Dr. Charlie','Brown','Orthopedics','555-3344','charlie.brown@email.com','Mon-Fri 8AM-4PM','2025-05-08 10:45:29'),(14,'Dr. Diana','Jones','Dermatology','555-4455','diana.jones@email.com','Mon-Fri 9AM-5PM','2025-05-08 10:45:29'),(15,'Dr. Eva','Garcia','Pediatrics','555-5566','eva.garcia@email.com','Wed-Fri 10AM-6PM','2025-05-08 10:45:29'),(16,'Dr. Frank','Martinez','General Surgery','555-6677','frank.martinez@email.com','Mon-Tue 8AM-3PM','2025-05-08 10:45:29'),(17,'Dr. Grace','Rodriguez','Gynecology','555-7788','grace.rodriguez@email.com','Tue-Thu 9AM-5PM','2025-05-08 10:45:29'),(18,'Dr. Henry','Lee','Psychiatry','555-8899','henry.lee@email.com','Mon-Fri 9AM-4PM','2025-05-08 10:45:29'),(19,'Dr. Ivy','Lopez','Ophthalmology','555-9900','ivy.lopez@email.com','Mon-Wed 8AM-5PM','2025-05-08 10:45:29'),(20,'Dr. Jack','White','ENT','555-1010','jack.white@email.com','Tue-Fri 10AM-6PM','2025-05-08 10:45:29');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medical_records`
--

DROP TABLE IF EXISTS `medical_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medical_records` (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `doctor_id` int DEFAULT NULL,
  `appointment_id` int DEFAULT NULL,
  `diagnosis` text COLLATE utf8mb4_general_ci,
  `treatment` text COLLATE utf8mb4_general_ci,
  `prescription` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medical_records`
--

LOCK TABLES `medical_records` WRITE;
/*!40000 ALTER TABLE `medical_records` DISABLE KEYS */;
INSERT INTO `medical_records` VALUES (1,1,1,1,'Hypertension','Lifestyle changes, medication','Lisinopril','2025-05-08 10:45:29'),(2,2,2,2,'Asthma','Inhalers, avoid triggers','Albuterol','2025-05-08 10:45:29'),(3,3,3,3,'Knee Osteoarthritis','Physical therapy, pain relief','Ibuprofen','2025-05-08 10:45:29'),(4,4,4,4,'Dermatitis','Topical corticosteroids','Hydrocortisone','2025-05-08 10:45:29'),(5,5,5,5,'Routine checkup','No issues found','None','2025-05-08 10:45:29'),(6,6,6,6,'Gallstones','Surgical removal','None','2025-05-08 10:45:29'),(7,7,7,7,'Pelvic Exam','Normal','None','2025-05-08 10:45:29'),(8,8,8,8,'Anxiety','Therapy, medication','Sertraline','2025-05-08 10:45:29'),(9,9,9,9,'Myopia','Eyeglasses','None','2025-05-08 10:45:29'),(10,10,10,10,'Ear Infection','Antibiotics','Amoxicillin','2025-05-08 10:45:29');
/*!40000 ALTER TABLE `medical_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medical_records_medicine`
--

DROP TABLE IF EXISTS `medical_records_medicine`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medical_records_medicine` (
  `record_id` int NOT NULL AUTO_INCREMENT,
  `medicine_id` int DEFAULT NULL,
  `dosage` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medical_records_medicine`
--

LOCK TABLES `medical_records_medicine` WRITE;
/*!40000 ALTER TABLE `medical_records_medicine` DISABLE KEYS */;
INSERT INTO `medical_records_medicine` VALUES (1,2,'500mg'),(2,3,'250mg'),(3,5,'10ml'),(4,1,'200mg'),(5,4,'5ml'),(6,7,'20mg'),(7,9,'1 Capsule'),(8,6,'100mg'),(9,8,'1 Tablet'),(10,10,'0.5mg');
/*!40000 ALTER TABLE `medical_records_medicine` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicine`
--

DROP TABLE IF EXISTS `medicine`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicine` (
  `medicine_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `brand` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `type` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dosage` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `stock_quantity` int DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`medicine_id`),
  CONSTRAINT `medicine_chk_1` CHECK ((`type` in (_utf8mb4'Tablet',_utf8mb4'Capsule',_utf8mb4'Liquid',_utf8mb4'Injection',_utf8mb4'Ointment'))),
  CONSTRAINT `medicine_chk_2` CHECK ((`stock_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicine`
--

LOCK TABLES `medicine` WRITE;
/*!40000 ALTER TABLE `medicine` DISABLE KEYS */;
INSERT INTO `medicine` VALUES (1,'Paracetamol','BrandA','Tablet','500mg',100,'2025-12-31','2025-05-08 10:45:30'),(2,'Ibuprofen','BrandB','Capsule','250mg',150,'2025-06-30','2025-05-08 10:45:30'),(3,'Cough Syrup','BrandC','Liquid','10ml',50,'2025-03-31','2025-05-08 10:45:30'),(4,'Amoxicillin','BrandD','Capsule','200mg',200,'2026-01-31','2025-05-08 10:45:30'),(5,'Aspirin','BrandE','Tablet','500mg',80,'2025-11-30','2025-05-08 10:45:30'),(6,'Ciprofloxacin','BrandF','Tablet','500mg',60,'2025-05-31','2025-05-08 10:45:30'),(7,'Vitamin C','BrandG','Capsule','20mg',120,'2024-12-31','2025-05-08 10:45:30'),(8,'Doxycycline','BrandH','Capsule','100mg',90,'2026-07-15','2025-05-08 10:45:30'),(9,'Metformin','BrandI','Tablet','500mg',200,'2026-02-28','2025-05-08 10:45:30'),(10,'Prednisone','BrandJ','Tablet','0.5mg',50,'2024-11-30','2025-05-08 10:45:30');
/*!40000 ALTER TABLE `medicine` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nurses`
--

DROP TABLE IF EXISTS `nurses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nurses` (
  `nurse_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int NOT NULL,
  `specialization` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `shift_hours` text COLLATE utf8mb4_general_ci,
  PRIMARY KEY (`nurse_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nurses`
--

LOCK TABLES `nurses` WRITE;
/*!40000 ALTER TABLE `nurses` DISABLE KEYS */;
INSERT INTO `nurses` VALUES (1,1,'Pediatrics','7:00 AM - 3:00 PM'),(2,2,'Cardiology','8:00 AM - 4:00 PM'),(3,3,'Orthopedics','9:00 AM - 5:00 PM'),(4,4,'Neonatology','10:00 AM - 6:00 PM'),(5,5,'Oncology','11:00 AM - 7:00 PM'),(6,6,'Emergency Care','7:00 AM - 7:00 PM'),(7,7,'General Surgery','8:00 AM - 4:00 PM'),(8,8,'Internal Medicine','9:00 AM - 5:00 PM'),(9,9,'Neurology','10:00 AM - 6:00 PM'),(10,10,'Dermatology','7:00 AM - 3:00 PM');
/*!40000 ALTER TABLE `nurses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `patient_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact_number` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `medical_history` text COLLATE utf8mb4_general_ci,
  `created_at` date DEFAULT NULL,
  PRIMARY KEY (`patient_id`),
  CONSTRAINT `patients_chk_1` CHECK ((`gender` in (_utf8mb4'M',_utf8mb4'F',_utf8mb4'O')))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'John','Doe','1985-05-15','M','555-1234','123 Elm St, Springfield, IL','john.doe@email.com','Hypertension',NULL),(2,'Jane','Smith','1992-08-22','F','555-5678','456 Oak St, Springfield, IL','jane.smith@email.com','Asthma',NULL),(3,'Michael','Johnson','1975-02-10','M','555-8765','789 Pine St, Springfield, IL','michael.johnson@email.com','Diabetes',NULL),(4,'Emily','Davis','2000-11-30','F','555-4321','321 Birch St, Springfield, IL','emily.davis@email.com','None',NULL),(5,'Daniel','Brown','1990-03-25','M','555-6543','654 Maple St, Springfield, IL','daniel.brown@email.com','Migraine',NULL),(6,'Olivia','Martinez','1980-07-10','F','555-9876','987 Cedar St, Springfield, IL','olivia.martinez@email.com','Arthritis',NULL),(7,'James','Wilson','1965-01-14','M','555-1357','159 Elm St, Springfield, IL','james.wilson@email.com','Heart disease',NULL),(8,'Sophia','Moore','1995-04-05','F','555-2468','753 Oak St, Springfield, IL','sophia.moore@email.com','None',NULL),(9,'David','Taylor','1983-09-20','M','555-3579','369 Pine St, Springfield, IL','david.taylor@email.com','High cholesterol',NULL),(10,'Isabella','Anderson','2005-12-01','F','555-4680','741 Birch St, Springfield, IL','isabella.anderson@email.com','None',NULL),(11,'John','Doe','1985-05-15','M','555-1234','123 Elm St, Springfield, IL','john.doe@email.com','Hypertension',NULL),(12,'Jane','Smith','1992-08-22','F','555-5678','456 Oak St, Springfield, IL','jane.smith@email.com','Asthma',NULL),(13,'Michael','Johnson','1975-02-10','M','555-8765','789 Pine St, Springfield, IL','michael.johnson@email.com','Diabetes',NULL),(14,'Emily','Davis','2000-11-30','F','555-4321','321 Birch St, Springfield, IL','emily.davis@email.com','None',NULL),(15,'Daniel','Brown','1990-03-25','M','555-6543','654 Maple St, Springfield, IL','daniel.brown@email.com','Migraine',NULL),(16,'Olivia','Martinez','1980-07-10','F','555-9876','987 Cedar St, Springfield, IL','olivia.martinez@email.com','Arthritis',NULL),(17,'James','Wilson','1965-01-14','M','555-1357','159 Elm St, Springfield, IL','james.wilson@email.com','Heart disease',NULL),(18,'Sophia','Moore','1995-04-05','F','555-2468','753 Oak St, Springfield, IL','sophia.moore@email.com','None',NULL),(19,'David','Taylor','1983-09-20','M','555-3579','369 Pine St, Springfield, IL','david.taylor@email.com','High cholesterol',NULL),(20,'Isabella','Anderson','2005-12-01','F','555-4680','741 Birch St, Springfield, IL','isabella.anderson@email.com','None',NULL),(21,'John','Doe','1985-05-15','M','555-1234','123 Elm St, Springfield, IL','john.doe@email.com','Hypertension',NULL),(22,'Jane','Smith','1992-08-22','F','555-5678','456 Oak St, Springfield, IL','jane.smith@email.com','Asthma',NULL),(23,'Michael','Johnson','1975-02-10','M','555-8765','789 Pine St, Springfield, IL','michael.johnson@email.com','Diabetes',NULL),(24,'Emily','Davis','2000-11-30','F','555-4321','321 Birch St, Springfield, IL','emily.davis@email.com','None',NULL),(25,'Daniel','Brown','1990-03-25','M','555-6543','654 Maple St, Springfield, IL','daniel.brown@email.com','Migraine',NULL),(26,'Olivia','Martinez','1980-07-10','F','555-9876','987 Cedar St, Springfield, IL','olivia.martinez@email.com','Arthritis',NULL),(27,'James','Wilson','1965-01-14','M','555-1357','159 Elm St, Springfield, IL','james.wilson@email.com','Heart disease',NULL),(28,'Sophia','Moore','1995-04-05','F','555-2468','753 Oak St, Springfield, IL','sophia.moore@email.com','None',NULL),(29,'David','Taylor','1983-09-20','M','555-3579','369 Pine St, Springfield, IL','david.taylor@email.com','High cholesterol',NULL),(30,'Isabella','Anderson','2005-12-01','F','555-4680','741 Birch St, Springfield, IL','isabella.anderson@email.com','None',NULL);
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pharmacy`
--

DROP TABLE IF EXISTS `pharmacy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pharmacy` (
  `pharmacy_id` int NOT NULL AUTO_INCREMENT,
  `medicine_id` int DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `prescription_date` date DEFAULT NULL,
  PRIMARY KEY (`pharmacy_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pharmacy`
--

LOCK TABLES `pharmacy` WRITE;
/*!40000 ALTER TABLE `pharmacy` DISABLE KEYS */;
INSERT INTO `pharmacy` VALUES (1,1,1,10,'2024-10-11'),(2,2,3,15,'2024-10-10'),(3,3,5,5,'2024-10-09'),(4,4,2,20,'2024-10-08'),(5,5,4,30,'2024-10-07'),(6,6,6,25,'2024-10-06'),(7,7,7,10,'2024-10-05'),(8,8,8,50,'2024-10-04'),(9,9,9,100,'2024-10-03'),(10,10,10,30,'2024-10-02');
/*!40000 ALTER TABLE `pharmacy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription`
--

DROP TABLE IF EXISTS `prescription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescription` (
  `prescription_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `doctor_id` int NOT NULL,
  `prescription_date` date DEFAULT NULL,
  `medication_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dosage` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `frequency` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `duration` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `notes` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`prescription_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription`
--

LOCK TABLES `prescription` WRITE;
/*!40000 ALTER TABLE `prescription` DISABLE KEYS */;
INSERT INTO `prescription` VALUES (1,1,3,'2024-11-10','Paracetamol','500mg','Every 6 hours','5 days','For pain relief'),(2,2,4,'2024-11-11','Amoxicillin','250mg','Every 8 hours','7 days','For bacterial infection'),(3,3,2,'2024-11-12','Metformin','500mg','Twice daily','Indefinite','For diabetes management'),(4,4,5,'2024-11-13','Aspirin','75mg','Once daily','30 days','For blood thinning'),(5,5,1,'2024-11-14','Ibuprofen','200mg','Every 4 hours','3 days','For fever and pain');
/*!40000 ALTER TABLE `prescription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_assignments`
--

DROP TABLE IF EXISTS `room_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_assignments` (
  `assignment_id` int NOT NULL AUTO_INCREMENT,
  `room_id` int DEFAULT NULL,
  `staff_id` int DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `assignment_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `end_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`assignment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_assignments`
--

LOCK TABLES `room_assignments` WRITE;
/*!40000 ALTER TABLE `room_assignments` DISABLE KEYS */;
INSERT INTO `room_assignments` VALUES (1,1,1,NULL,'2024-10-11 18:30:00','2025-05-08 10:45:30'),(2,2,NULL,1,'2024-10-10 18:30:00','2024-10-14 18:30:00'),(3,3,NULL,2,'2024-10-09 18:30:00','2024-10-11 18:30:00'),(4,4,3,NULL,'2024-10-09 18:30:00','2025-05-08 10:45:30'),(5,5,NULL,NULL,'2024-10-08 18:30:00','2025-05-08 10:45:30');
/*!40000 ALTER TABLE `room_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_types`
--

DROP TABLE IF EXISTS `room_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_types` (
  `room_type_id` int NOT NULL AUTO_INCREMENT,
  `room_type_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`room_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_types`
--

LOCK TABLES `room_types` WRITE;
/*!40000 ALTER TABLE `room_types` DISABLE KEYS */;
INSERT INTO `room_types` VALUES (1,'ICU','ICU for critical care patients'),(2,'Laboratory','Laboratories for medical testing and diagnostics'),(3,'Cosmetic','Rooms for cosmetic surgeries and treatments'),(4,'Operating','Operating rooms for surgeries'),(5,'Staff','Staff rooms for hospital employees');
/*!40000 ALTER TABLE `room_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `room_id` int NOT NULL AUTO_INCREMENT,
  `room_number` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `room_type_id` int DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_serviced` date DEFAULT NULL,
  PRIMARY KEY (`room_id`),
  CONSTRAINT `rooms_chk_1` CHECK ((`status` in (_utf8mb4'Available',_utf8mb4'Occupied',_utf8mb4'Under Maintenance')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,'ICU101',1,2,'Available','2024-10-01'),(2,'LAB201',2,4,'Occupied','2024-10-05'),(3,'COS301',3,1,'Under Maintenance','2024-10-10'),(4,'OPR401',4,2,'Available','2024-10-01'),(5,'STF501',5,3,'Occupied','2024-09-20');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `staff_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `department_id` int DEFAULT NULL,
  `contact_number` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_general_ci,
  `hire_date` date DEFAULT NULL,
  PRIMARY KEY (`staff_id`),
  CONSTRAINT `staff_chk_1` CHECK ((`role` in (_utf8mb4'Nurse',_utf8mb4'Worker',_utf8mb4'Admin',_utf8mb4'Pharmacist',_utf8mb4'Technician',_utf8mb4'Lab Assistant',_utf8mb4'Driver')))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Alice','Johnson','Nurse',1,'555-0100','alice.johnson@hospital.com','123 Elm St','2023-08-01'),(2,'Bob','Smith','Technician',2,'555-0101','bob.smith@hospital.com','456 Oak St','2022-07-15'),(3,'Charlie','Brown','Admin',3,'555-0102','charlie.brown@hospital.com','789 Pine St','2021-09-10'),(4,'David','Lee','Pharmacist',4,'555-0103','david.lee@hospital.com','321 Maple St','2020-12-05'),(5,'Eva','Davis','Worker',5,'555-0104','eva.davis@hospital.com','654 Birch St','2024-03-20'),(6,'Frank','Wilson','Nurse',1,'555-0105','frank.wilson@hospital.com','987 Cedar St','2022-02-25'),(7,'Grace','Moore','Technician',2,'555-0106','grace.moore@hospital.com','321 Oak St','2021-01-15'),(8,'Helen','Taylor','Admin',3,'555-0107','helen.taylor@hospital.com','654 Pine St','2020-08-30'),(9,'Ivy','Anderson','Pharmacist',4,'555-0108','ivy.anderson@hospital.com','123 Birch St','2023-06-25'),(10,'James','Thomas','Worker',5,'555-0109','james.thomas@hospital.com','432 Maple St','2024-09-10'),(11,'John','Doe','Driver',1,'555-0110','john.doe@hospital.com','123 Maple St','2024-04-01'),(12,'Sarah','Miller','Driver',2,'555-0111','sarah.miller@hospital.com','456 Oak St','2024-05-15'),(13,'Michael','Taylor','Driver',3,'555-0112','michael.taylor@hospital.com','789 Pine St','2024-06-10'),(14,'Olivia','Martinez','Driver',4,'555-0113','olivia.martinez@hospital.com','321 Birch St','2024-07-22'),(15,'David','Jackson','Driver',5,'555-0114','david.jackson@hospital.com','654 Cedar St','2024-08-01');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workers`
--

DROP TABLE IF EXISTS `workers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workers` (
  `worker_id` int NOT NULL AUTO_INCREMENT,
  `staff_id` int DEFAULT NULL,
  `job_title` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `work_schedule` text COLLATE utf8mb4_general_ci,
  PRIMARY KEY (`worker_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workers`
--

LOCK TABLES `workers` WRITE;
/*!40000 ALTER TABLE `workers` DISABLE KEYS */;
INSERT INTO `workers` VALUES (1,1,'Cleaner','8:00 AM - 4:00 PM'),(2,2,'Security Guard','9:00 AM - 5:00 PM'),(3,3,'Janitor','10:00 AM - 6:00 PM'),(4,4,'Cook','7:00 AM - 3:00 PM'),(5,5,'Cleaner','6:00 AM - 2:00 PM'),(6,6,'Security Guard','11:00 AM - 7:00 PM'),(7,7,'Janitor','8:00 AM - 4:00 PM'),(8,8,'Cook','10:00 AM - 6:00 PM'),(9,9,'Cleaner','8:00 AM - 4:00 PM'),(10,10,'Security Guard','12:00 PM - 8:00 PM');
/*!40000 ALTER TABLE `workers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-13 18:35:54
