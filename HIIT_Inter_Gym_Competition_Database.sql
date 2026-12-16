/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.7.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: bigdata final project
-- ------------------------------------------------------
-- Server version	13.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `athlete`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `athlete` (
  `athlete_id` int(11) NOT NULL AUTO_INCREMENT,
  `gym_id` int(11) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `experience_level` varchar(30) NOT NULL DEFAULT 'beginner',
  `fitness_category` varchar(30) DEFAULT 'general',
  PRIMARY KEY (`athlete_id`),
  UNIQUE KEY `email` (`email`),
  KEY `gym_id` (`gym_id`),
  CONSTRAINT `1` FOREIGN KEY (`gym_id`) REFERENCES `gym` (`gym_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `athlete`
--

LOCK TABLES `athlete` WRITE;
/*!40000 ALTER TABLE `athlete` DISABLE KEYS */;
INSERT INTO `athlete` VALUES
(1,1,'Brian','Kamau','brian.kamau01@gmail.com','advanced','strength'),
(2,1,'Faith','Wanjiku','faith.wanjiku02@gmail.com','intermediate','HIIT'),
(3,1,'Kevin','Otieno','kevin.otieno03@gmail.com','beginner','endurance'),
(4,1,'Sharon','Achieng','sharon.achieng04@gmail.com','advanced','cross-training'),
(5,1,'Daniel','Mwangi','daniel.mwangi05@gmail.com','intermediate','strength'),
(6,2,'Mary','Njeri','mary.njeri06@gmail.com','beginner','HIIT'),
(7,2,'Samuel','Kiptoo','samuel.kiptoo07@gmail.com','advanced','endurance'),
(8,2,'Esther','Wambui','esther.wambui08@gmail.com','intermediate','strength'),
(9,2,'Collins','Omondi','collins.omondi09@gmail.com','beginner','cross-training'),
(10,2,'Ann','Chebet','ann.chebet10@gmail.com','advanced','HIIT'),
(11,3,'Peter','Kibet','peter.kibet11@gmail.com','intermediate','endurance'),
(12,3,'Grace','Muthoni','grace.muthoni12@gmail.com','beginner','strength'),
(13,3,'David','Maina','david.maina13@gmail.com','advanced','HIIT'),
(14,3,'Lucy','Atieno','lucy.atieno14@gmail.com','intermediate','cross-training'),
(15,3,'Joseph','Mutua','joseph.mutua15@gmail.com','beginner','endurance'),
(16,4,'Victor','Barasa','victor.barasa16@gmail.com','advanced','strength'),
(17,4,'Mercy','Nyambura','mercy.nyambura17@gmail.com','intermediate','HIIT'),
(18,4,'Dennis','Kariuki','dennis.kariuki18@gmail.com','beginner','endurance'),
(19,4,'Cynthia','Wairimu','cynthia.wairimu19@gmail.com','advanced','cross-training'),
(20,4,'George','Odhiambo','george.odhiambo20@gmail.com','intermediate','strength'),
(21,5,'Alice','Jepkosgei','alice.jepkosgei21@gmail.com','beginner','HIIT'),
(22,5,'Mark','Karanja','mark.karanja22@gmail.com','advanced','strength'),
(23,5,'Diana','Akinyi','diana.akinyi23@gmail.com','intermediate','endurance'),
(24,5,'Felix','Musyoka','felix.musyoka24@gmail.com','beginner','cross-training'),
(25,5,'Janet','Wambua','janet.wambua25@gmail.com','advanced','HIIT'),
(26,6,'Eric','Njoroge','eric.njoroge26@gmail.com','intermediate','strength'),
(27,6,'Beatrice','Adhiambo','beatrice.adhiambo27@gmail.com','beginner','endurance'),
(28,6,'Alex','Muli','alex.muli28@gmail.com','advanced','cross-training'),
(29,6,'Christine','Wanjala','christine.wanjala29@gmail.com','intermediate','HIIT'),
(30,6,'Martin','Kipchoge','martin.kipchoge30@gmail.com','beginner','strength'),
(31,7,'Naomi','Cherono','naomi.cherono31@gmail.com','advanced','endurance'),
(32,7,'Patrick','Kimani','patrick.kimani32@gmail.com','intermediate','strength'),
(33,7,'Rose','Moraa','rose.moraa33@gmail.com','beginner','HIIT'),
(34,7,'Anthony','Owino','anthony.owino34@gmail.com','advanced','cross-training'),
(35,7,'Susan','Njoki','susan.njoki35@gmail.com','intermediate','endurance'),
(36,8,'Michael','Kiplagat','michael.kiplagat36@gmail.com','beginner','strength'),
(37,8,'Irene','Wangari','irene.wangari37@gmail.com','advanced','HIIT'),
(38,8,'Robert','Macharia','robert.macharia38@gmail.com','intermediate','cross-training'),
(39,8,'Gloria','Chepngeno','gloria.chepngeno39@gmail.com','beginner','endurance'),
(40,8,'Stephen','Mwende','stephen.mwende40@gmail.com','advanced','strength');
/*!40000 ALTER TABLE `athlete` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coach`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `coach` (
  `coach_id` int(11) NOT NULL AUTO_INCREMENT,
  `gym_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`coach_id`),
  UNIQUE KEY `email` (`email`),
  KEY `gym_id` (`gym_id`),
  CONSTRAINT `1` FOREIGN KEY (`gym_id`) REFERENCES `gym` (`gym_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coach`
--

LOCK TABLES `coach` WRITE;
/*!40000 ALTER TABLE `coach` DISABLE KEYS */;
/*!40000 ALTER TABLE `coach` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `competition_workout`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `competition_workout` (
  `competition_workout_id` int(11) NOT NULL AUTO_INCREMENT,
  `event_id` int(11) NOT NULL,
  `workout_id` int(11) NOT NULL,
  `workout_order` int(11) NOT NULL,
  PRIMARY KEY (`competition_workout_id`),
  UNIQUE KEY `event_id` (`event_id`,`workout_order`),
  UNIQUE KEY `event_id_2` (`event_id`,`workout_id`),
  KEY `workout_id` (`workout_id`),
  CONSTRAINT `1` FOREIGN KEY (`event_id`) REFERENCES `event` (`event_id`),
  CONSTRAINT `2` FOREIGN KEY (`workout_id`) REFERENCES `workout` (`workout_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `competition_workout`
--

LOCK TABLES `competition_workout` WRITE;
/*!40000 ALTER TABLE `competition_workout` DISABLE KEYS */;
INSERT INTO `competition_workout` VALUES
(1,1,1,1),
(2,1,2,2),
(3,1,3,3),
(4,1,4,4),
(5,1,5,5),
(6,1,6,6),
(7,1,7,7),
(8,1,8,8),
(9,1,9,9),
(10,1,10,10),
(11,1,11,11),
(12,1,12,12),
(13,1,13,13),
(14,1,14,14),
(15,1,15,15);
/*!40000 ALTER TABLE `competition_workout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `event` (
  `event_id` int(11) NOT NULL AUTO_INCREMENT,
  `organizer_id` int(11) NOT NULL,
  `venue_id` int(11) NOT NULL,
  `event_name` varchar(150) NOT NULL,
  `event_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `description` text DEFAULT NULL,
  `event_status` varchar(30) DEFAULT 'scheduled',
  PRIMARY KEY (`event_id`),
  KEY `organizer_id` (`organizer_id`),
  KEY `venue_id` (`venue_id`),
  CONSTRAINT `1` FOREIGN KEY (`organizer_id`) REFERENCES `organizer` (`organizer_id`),
  CONSTRAINT `2` FOREIGN KEY (`venue_id`) REFERENCES `venue` (`venue_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES
(1,1,1,'HIIT Inter-Gym Competition','2026-12-20','08:00:00','17:00:00','An inter-gym fitness competition bringing together athletes from eight Kenyan gyms to compete in different HIIT workouts.','Scheduled');
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gym`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gym` (
  `gym_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  PRIMARY KEY (`gym_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gym`
--

LOCK TABLES `gym` WRITE;
/*!40000 ALTER TABLE `gym` DISABLE KEYS */;
INSERT INTO `gym` VALUES
(1,'SmartGyms','Nairobi','Nairobi, Kenya','smartgyms@gmail.com'),
(2,'InShape Fitness','Mombasa','Meru Road, Behind Posta, Mombasa','inshape.fitness@gmail.com'),
(3,'AfroFit Kisumu','Kisumu','United Mall, Jomo Kenyatta Highway, Kisumu','afrofitkisumu@gmail.com'),
(4,'PowerHouse Fitness','Nakuru','Kenyatta Avenue, Nakuru, Kenya','powerhousefitness@gmail.com'),
(5,'Elite Fitness Club','Eldoret','Uganda Road, Eldoret, Kenya','elitefitnessclub@gmail.com'),
(6,'BodyWorks Gym','Nairobi','Westlands, Nairobi, Kenya','bodyworksgym@gmail.com'),
(7,'FitNation Gym','Thika','Kenyatta Highway, Thika, Kenya','fitnationgym@gmail.com'),
(8,'Titan Fitness Centre','Nyeri','Kimathi Way, Nyeri, Kenya','titanfitnesscentre@gmail.com');
/*!40000 ALTER TABLE `gym` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `judge`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `judge` (
  `judge_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `availability_status` varchar(30) DEFAULT 'available',
  PRIMARY KEY (`judge_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `judge`
--

LOCK TABLES `judge` WRITE;
/*!40000 ALTER TABLE `judge` DISABLE KEYS */;
INSERT INTO `judge` VALUES
(1,'Peter','Kariuki','peter.kariuki01@gmail.com','+254722345601','HIIT Training','available'),
(2,'Mercy','Wanjiru','mercy.wanjiru02@gmail.com','+254733456702','Strength Training','available'),
(3,'David','Omondi','david.omondi03@gmail.com','+254711567803','Endurance Training','available'),
(4,'Grace','Chebet','grace.chebet04@gmail.com','+254722678904','Functional Fitness','available'),
(5,'Brian','Mwangi','brian.mwangi05@gmail.com','+254733789015','Weightlifting','available'),
(6,'Faith','Achieng','faith.achieng06@gmail.com','+254711890126','HIIT Training','available'),
(7,'Joseph','Mutua','joseph.mutua07@gmail.com','+254722901237','Cardio Fitness','available'),
(8,'Lucy','Njeri','lucy.njeri08@gmail.com','+254733012348','Strength Training','available'),
(9,'Samuel','Kiptoo','samuel.kiptoo09@gmail.com','+254711123459','Cross Training','available'),
(10,'Ann','Wambui','ann.wambui10@gmail.com','+254722234560','Functional Fitness','available');
/*!40000 ALTER TABLE `judge` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `judge_assignment`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `judge_assignment` (
  `assignment_id` int(11) NOT NULL AUTO_INCREMENT,
  `judge_id` int(11) NOT NULL,
  `competition_workout_id` int(11) NOT NULL,
  `assignment_date` date NOT NULL,
  `assignment_status` varchar(30) DEFAULT 'assigned',
  PRIMARY KEY (`assignment_id`),
  UNIQUE KEY `judge_id` (`judge_id`,`competition_workout_id`),
  KEY `competition_workout_id` (`competition_workout_id`),
  CONSTRAINT `1` FOREIGN KEY (`judge_id`) REFERENCES `judge` (`judge_id`),
  CONSTRAINT `2` FOREIGN KEY (`competition_workout_id`) REFERENCES `competition_workout` (`competition_workout_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `judge_assignment`
--

LOCK TABLES `judge_assignment` WRITE;
/*!40000 ALTER TABLE `judge_assignment` DISABLE KEYS */;
INSERT INTO `judge_assignment` VALUES
(1,1,1,'2026-12-13','assigned'),
(2,2,2,'2026-12-13','assigned'),
(3,3,3,'2026-12-13','assigned'),
(4,4,4,'2026-12-13','assigned'),
(5,5,5,'2026-12-13','assigned'),
(6,6,6,'2026-12-13','assigned'),
(7,7,7,'2026-12-13','assigned'),
(8,8,8,'2026-12-13','assigned'),
(9,9,9,'2026-12-13','assigned'),
(10,10,10,'2026-12-13','assigned'),
(11,1,11,'2026-12-13','assigned'),
(12,2,12,'2026-12-13','assigned'),
(13,3,13,'2026-12-13','assigned'),
(14,4,14,'2026-12-13','assigned'),
(15,5,15,'2026-12-13','assigned');
/*!40000 ALTER TABLE `judge_assignment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification` (
  `notification_id` int(11) NOT NULL AUTO_INCREMENT,
  `athlete_id` int(11) NOT NULL,
  `notification_type` varchar(50) NOT NULL,
  `message` text NOT NULL,
  `sent_date` datetime DEFAULT current_timestamp(),
  `notification_status` varchar(30) DEFAULT 'pending',
  PRIMARY KEY (`notification_id`),
  KEY `athlete_id` (`athlete_id`),
  CONSTRAINT `1` FOREIGN KEY (`athlete_id`) REFERENCES `athlete` (`athlete_id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification`
--

LOCK TABLES `notification` WRITE;
/*!40000 ALTER TABLE `notification` DISABLE KEYS */;
INSERT INTO `notification` VALUES
(1,1,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(2,2,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(3,3,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(4,4,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(5,5,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(6,6,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(7,7,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(8,8,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(9,9,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(10,10,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(11,11,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(12,12,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(13,13,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(14,14,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(15,15,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(16,16,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(17,17,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(18,18,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(19,19,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(20,20,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(21,21,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(22,22,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(23,23,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(24,24,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(25,25,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(26,26,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(27,27,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(28,28,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(29,29,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(30,30,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(31,31,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(32,32,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(33,33,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(34,34,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(35,35,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(36,36,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(37,37,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(38,38,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(39,39,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent'),
(40,40,'Competition Update','Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!','2026-12-16 16:57:40','sent');
/*!40000 ALTER TABLE `notification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organizer`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `organizer` (
  `organizer_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`organizer_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organizer`
--

LOCK TABLES `organizer` WRITE;
/*!40000 ALTER TABLE `organizer` DISABLE KEYS */;
INSERT INTO `organizer` VALUES
(1,'Amelia','Tarus','amelia.tarus@gmail.com','0712345678');
/*!40000 ALTER TABLE `organizer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registration`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `registration` (
  `registration_id` int(11) NOT NULL AUTO_INCREMENT,
  `event_id` int(11) NOT NULL,
  `athlete_id` int(11) NOT NULL,
  `registration_date` date NOT NULL,
  `registration_type` varchar(30) DEFAULT 'individual',
  `registration_status` varchar(30) DEFAULT 'confirmed',
  PRIMARY KEY (`registration_id`),
  KEY `event_id` (`event_id`),
  KEY `athlete_id` (`athlete_id`),
  CONSTRAINT `1` FOREIGN KEY (`event_id`) REFERENCES `event` (`event_id`),
  CONSTRAINT `2` FOREIGN KEY (`athlete_id`) REFERENCES `athlete` (`athlete_id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registration`
--

LOCK TABLES `registration` WRITE;
/*!40000 ALTER TABLE `registration` DISABLE KEYS */;
INSERT INTO `registration` VALUES
(1,1,1,'2026-12-13','individual','confirmed'),
(2,1,2,'2026-12-13','individual','confirmed'),
(3,1,3,'2026-12-13','individual','confirmed'),
(4,1,4,'2026-12-13','individual','confirmed'),
(5,1,5,'2026-12-13','individual','confirmed'),
(6,1,6,'2026-12-13','individual','confirmed'),
(7,1,7,'2026-12-13','individual','confirmed'),
(8,1,8,'2026-12-13','individual','confirmed'),
(9,1,9,'2026-12-13','individual','confirmed'),
(10,1,10,'2026-12-13','individual','confirmed'),
(11,1,11,'2026-12-13','individual','confirmed'),
(12,1,12,'2026-12-13','individual','confirmed'),
(13,1,13,'2026-12-13','individual','confirmed'),
(14,1,14,'2026-12-13','individual','confirmed'),
(15,1,15,'2026-12-13','individual','confirmed'),
(16,1,16,'2026-12-13','individual','confirmed'),
(17,1,17,'2026-12-13','individual','confirmed'),
(18,1,18,'2026-12-13','individual','confirmed'),
(19,1,19,'2026-12-13','individual','confirmed'),
(20,1,20,'2026-12-13','individual','confirmed'),
(21,1,21,'2026-12-13','individual','confirmed'),
(22,1,22,'2026-12-13','individual','confirmed'),
(23,1,23,'2026-12-13','individual','confirmed'),
(24,1,24,'2026-12-13','individual','confirmed'),
(25,1,25,'2026-12-13','individual','confirmed'),
(26,1,26,'2026-12-13','individual','confirmed'),
(27,1,27,'2026-12-13','individual','confirmed'),
(28,1,28,'2026-12-13','individual','confirmed'),
(29,1,29,'2026-12-13','individual','confirmed'),
(30,1,30,'2026-12-13','individual','confirmed'),
(31,1,31,'2026-12-13','individual','confirmed'),
(32,1,32,'2026-12-13','individual','confirmed'),
(33,1,33,'2026-12-13','individual','confirmed'),
(34,1,34,'2026-12-13','individual','confirmed'),
(35,1,35,'2026-12-13','individual','confirmed'),
(36,1,36,'2026-12-13','individual','confirmed'),
(37,1,37,'2026-12-13','individual','confirmed'),
(38,1,38,'2026-12-13','individual','confirmed'),
(39,1,39,'2026-12-13','individual','confirmed'),
(40,1,40,'2026-12-13','individual','confirmed');
/*!40000 ALTER TABLE `registration` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_after_registration
AFTER INSERT ON registration
FOR EACH ROW
BEGIN
    INSERT INTO notification (
        athlete_id,
        notification_type,
        message
    )
    VALUES (
        NEW.athlete_id,
        'Registration',
        CONCAT(
            'Your registration ID ',
            NEW.registration_id,
            ' for event ID ',
            NEW.event_id,
            ' has been received successfully.'
        )
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `result`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `result` (
  `result_id` int(11) NOT NULL AUTO_INCREMENT,
  `competition_workout_id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `judge_id` int(11) NOT NULL,
  `score` decimal(5,2) NOT NULL,
  `position` int(11) NOT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `result_date` date NOT NULL,
  PRIMARY KEY (`result_id`),
  UNIQUE KEY `competition_workout_id` (`competition_workout_id`,`team_id`),
  KEY `team_id` (`team_id`),
  KEY `judge_id` (`judge_id`),
  CONSTRAINT `1` FOREIGN KEY (`competition_workout_id`) REFERENCES `competition_workout` (`competition_workout_id`),
  CONSTRAINT `2` FOREIGN KEY (`team_id`) REFERENCES `team` (`team_id`),
  CONSTRAINT `3` FOREIGN KEY (`judge_id`) REFERENCES `judge` (`judge_id`)
) ENGINE=InnoDB AUTO_INCREMENT=128 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `result`
--

LOCK TABLES `result` WRITE;
/*!40000 ALTER TABLE `result` DISABLE KEYS */;
INSERT INTO `result` VALUES
(1,1,8,8,71.47,1,'Excellent performance','2026-12-13'),
(2,1,7,7,71.30,2,'Very strong performance','2026-12-13'),
(3,1,6,6,71.13,3,'Good technique and teamwork','2026-12-13'),
(4,1,5,5,70.96,4,'Good overall performance','2026-12-13'),
(5,1,4,4,70.79,5,'Good overall performance','2026-12-13'),
(6,1,3,3,70.62,6,'Needs improvement in speed and endurance','2026-12-13'),
(7,1,2,2,70.45,7,'Needs improvement in speed and endurance','2026-12-13'),
(8,1,1,1,70.28,8,'Needs improvement in speed and endurance','2026-12-13'),
(9,2,8,9,71.58,1,'Excellent performance','2026-12-13'),
(10,2,7,8,71.41,2,'Very strong performance','2026-12-13'),
(11,2,6,7,71.24,3,'Good technique and teamwork','2026-12-13'),
(12,2,5,6,71.07,4,'Good overall performance','2026-12-13'),
(13,2,4,5,70.90,5,'Good overall performance','2026-12-13'),
(14,2,3,4,70.73,6,'Needs improvement in speed and endurance','2026-12-13'),
(15,2,2,3,70.56,7,'Needs improvement in speed and endurance','2026-12-13'),
(16,2,1,2,70.39,8,'Needs improvement in speed and endurance','2026-12-13'),
(17,3,8,10,71.69,1,'Excellent performance','2026-12-13'),
(18,3,7,9,71.52,2,'Very strong performance','2026-12-13'),
(19,3,6,8,71.35,3,'Good technique and teamwork','2026-12-13'),
(20,3,5,7,71.18,4,'Good overall performance','2026-12-13'),
(21,3,4,6,71.01,5,'Good overall performance','2026-12-13'),
(22,3,3,5,70.84,6,'Needs improvement in speed and endurance','2026-12-13'),
(23,3,2,4,70.67,7,'Needs improvement in speed and endurance','2026-12-13'),
(24,3,1,3,70.50,8,'Needs improvement in speed and endurance','2026-12-13'),
(25,4,8,1,71.80,1,'Excellent performance','2026-12-13'),
(26,4,7,10,71.63,2,'Very strong performance','2026-12-13'),
(27,4,6,9,71.46,3,'Good technique and teamwork','2026-12-13'),
(28,4,5,8,71.29,4,'Good overall performance','2026-12-13'),
(29,4,4,7,71.12,5,'Good overall performance','2026-12-13'),
(30,4,3,6,70.95,6,'Needs improvement in speed and endurance','2026-12-13'),
(31,4,2,5,70.78,7,'Needs improvement in speed and endurance','2026-12-13'),
(32,4,1,4,70.61,8,'Needs improvement in speed and endurance','2026-12-13'),
(33,5,8,2,71.91,1,'Excellent performance','2026-12-13'),
(34,5,7,1,71.74,2,'Very strong performance','2026-12-13'),
(35,5,6,10,71.57,3,'Good technique and teamwork','2026-12-13'),
(36,5,5,9,71.40,4,'Good overall performance','2026-12-13'),
(37,5,4,8,71.23,5,'Good overall performance','2026-12-13'),
(38,5,3,7,71.06,6,'Needs improvement in speed and endurance','2026-12-13'),
(39,5,2,6,70.89,7,'Needs improvement in speed and endurance','2026-12-13'),
(40,5,1,5,70.72,8,'Needs improvement in speed and endurance','2026-12-13'),
(41,6,8,3,72.02,1,'Excellent performance','2026-12-13'),
(42,6,7,2,71.85,2,'Very strong performance','2026-12-13'),
(43,6,6,1,71.68,3,'Good technique and teamwork','2026-12-13'),
(44,6,5,10,71.51,4,'Good overall performance','2026-12-13'),
(45,6,4,9,71.34,5,'Good overall performance','2026-12-13'),
(46,6,3,8,71.17,6,'Needs improvement in speed and endurance','2026-12-13'),
(47,6,2,7,71.00,7,'Needs improvement in speed and endurance','2026-12-13'),
(48,6,1,6,70.83,8,'Needs improvement in speed and endurance','2026-12-13'),
(49,7,8,4,72.13,1,'Excellent performance','2026-12-13'),
(50,7,7,3,71.96,2,'Very strong performance','2026-12-13'),
(51,7,6,2,71.79,3,'Good technique and teamwork','2026-12-13'),
(52,7,5,1,71.62,4,'Good overall performance','2026-12-13'),
(53,7,4,10,71.45,5,'Good overall performance','2026-12-13'),
(54,7,3,9,71.28,6,'Needs improvement in speed and endurance','2026-12-13'),
(55,7,2,8,71.11,7,'Needs improvement in speed and endurance','2026-12-13'),
(56,7,1,7,70.94,8,'Needs improvement in speed and endurance','2026-12-13'),
(57,8,8,5,72.24,1,'Excellent performance','2026-12-13'),
(58,8,7,4,72.07,2,'Very strong performance','2026-12-13'),
(59,8,6,3,71.90,3,'Good technique and teamwork','2026-12-13'),
(60,8,5,2,71.73,4,'Good overall performance','2026-12-13'),
(61,8,4,1,71.56,5,'Good overall performance','2026-12-13'),
(62,8,3,10,71.39,6,'Needs improvement in speed and endurance','2026-12-13'),
(63,8,2,9,71.22,7,'Needs improvement in speed and endurance','2026-12-13'),
(64,8,1,8,71.05,8,'Needs improvement in speed and endurance','2026-12-13'),
(65,9,8,6,72.35,1,'Excellent performance','2026-12-13'),
(66,9,7,5,72.18,2,'Very strong performance','2026-12-13'),
(67,9,6,4,72.01,3,'Good technique and teamwork','2026-12-13'),
(68,9,5,3,71.84,4,'Good overall performance','2026-12-13'),
(69,9,4,2,71.67,5,'Good overall performance','2026-12-13'),
(70,9,3,1,71.50,6,'Needs improvement in speed and endurance','2026-12-13'),
(71,9,2,10,71.33,7,'Needs improvement in speed and endurance','2026-12-13'),
(72,9,1,9,71.16,8,'Needs improvement in speed and endurance','2026-12-13'),
(73,10,8,7,72.46,1,'Excellent performance','2026-12-13'),
(74,10,7,6,72.29,2,'Very strong performance','2026-12-13'),
(75,10,6,5,72.12,3,'Good technique and teamwork','2026-12-13'),
(76,10,5,4,71.95,4,'Good overall performance','2026-12-13'),
(77,10,4,3,71.78,5,'Good overall performance','2026-12-13'),
(78,10,3,2,71.61,6,'Needs improvement in speed and endurance','2026-12-13'),
(79,10,2,1,71.44,7,'Needs improvement in speed and endurance','2026-12-13'),
(80,10,1,10,71.27,8,'Needs improvement in speed and endurance','2026-12-13'),
(81,11,8,8,72.57,1,'Excellent performance','2026-12-13'),
(82,11,7,7,72.40,2,'Very strong performance','2026-12-13'),
(83,11,6,6,72.23,3,'Good technique and teamwork','2026-12-13'),
(84,11,5,5,72.06,4,'Good overall performance','2026-12-13'),
(85,11,4,4,71.89,5,'Good overall performance','2026-12-13'),
(86,11,3,3,71.72,6,'Needs improvement in speed and endurance','2026-12-13'),
(87,11,2,2,71.55,7,'Needs improvement in speed and endurance','2026-12-13'),
(88,11,1,1,71.38,8,'Needs improvement in speed and endurance','2026-12-13'),
(89,12,8,9,72.68,1,'Excellent performance','2026-12-13'),
(90,12,7,8,72.51,2,'Very strong performance','2026-12-13'),
(91,12,6,7,72.34,3,'Good technique and teamwork','2026-12-13'),
(92,12,5,6,72.17,4,'Good overall performance','2026-12-13'),
(93,12,4,5,72.00,5,'Good overall performance','2026-12-13'),
(94,12,3,4,71.83,6,'Needs improvement in speed and endurance','2026-12-13'),
(95,12,2,3,71.66,7,'Needs improvement in speed and endurance','2026-12-13'),
(96,12,1,2,71.49,8,'Needs improvement in speed and endurance','2026-12-13'),
(97,13,8,10,72.79,1,'Excellent performance','2026-12-13'),
(98,13,7,9,72.62,2,'Very strong performance','2026-12-13'),
(99,13,6,8,72.45,3,'Good technique and teamwork','2026-12-13'),
(100,13,5,7,72.28,4,'Good overall performance','2026-12-13'),
(101,13,4,6,72.11,5,'Good overall performance','2026-12-13'),
(102,13,3,5,71.94,6,'Needs improvement in speed and endurance','2026-12-13'),
(103,13,2,4,71.77,7,'Needs improvement in speed and endurance','2026-12-13'),
(104,13,1,3,71.60,8,'Needs improvement in speed and endurance','2026-12-13'),
(105,14,8,1,72.90,1,'Excellent performance','2026-12-13'),
(106,14,7,10,72.73,2,'Very strong performance','2026-12-13'),
(107,14,6,9,72.56,3,'Good technique and teamwork','2026-12-13'),
(108,14,5,8,72.39,4,'Good overall performance','2026-12-13'),
(109,14,4,7,72.22,5,'Good overall performance','2026-12-13'),
(110,14,3,6,72.05,6,'Needs improvement in speed and endurance','2026-12-13'),
(111,14,2,5,71.88,7,'Needs improvement in speed and endurance','2026-12-13'),
(112,14,1,4,71.71,8,'Needs improvement in speed and endurance','2026-12-13'),
(113,15,8,2,73.01,1,'Excellent performance','2026-12-13'),
(114,15,7,1,72.84,2,'Very strong performance','2026-12-13'),
(115,15,6,10,72.67,3,'Good technique and teamwork','2026-12-13'),
(116,15,5,9,72.50,4,'Good overall performance','2026-12-13'),
(117,15,4,8,72.33,5,'Good overall performance','2026-12-13'),
(118,15,3,7,72.16,6,'Needs improvement in speed and endurance','2026-12-13'),
(119,15,2,6,71.99,7,'Needs improvement in speed and endurance','2026-12-13'),
(120,15,1,5,71.82,8,'Needs improvement in speed and endurance','2026-12-13');
/*!40000 ALTER TABLE `result` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `team` (
  `team_id` int(11) NOT NULL AUTO_INCREMENT,
  `event_id` int(11) NOT NULL,
  `team_name` varchar(100) NOT NULL,
  `team_status` varchar(30) DEFAULT 'forming',
  PRIMARY KEY (`team_id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `1` FOREIGN KEY (`event_id`) REFERENCES `event` (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team`
--

LOCK TABLES `team` WRITE;
/*!40000 ALTER TABLE `team` DISABLE KEYS */;
INSERT INTO `team` VALUES
(1,1,'Nairobi Power Squad','ready'),
(2,1,'Coastal Warriors','ready'),
(3,1,'Kisumu Titans','ready'),
(4,1,'Nakuru Strength Crew','ready'),
(5,1,'Eldoret Champions','ready'),
(6,1,'Nairobi Fitness Rebels','ready'),
(7,1,'Thika Thunder','ready'),
(8,1,'Nyeri Elite Squad','active');
/*!40000 ALTER TABLE `team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team_member`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `team_member` (
  `team_member_id` int(11) NOT NULL AUTO_INCREMENT,
  `team_id` int(11) NOT NULL,
  `registration_id` int(11) NOT NULL,
  `date_assigned` date NOT NULL,
  `assignment_method` varchar(30) DEFAULT 'automatic',
  PRIMARY KEY (`team_member_id`),
  UNIQUE KEY `registration_id` (`registration_id`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `1` FOREIGN KEY (`team_id`) REFERENCES `team` (`team_id`),
  CONSTRAINT `2` FOREIGN KEY (`registration_id`) REFERENCES `registration` (`registration_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team_member`
--

LOCK TABLES `team_member` WRITE;
/*!40000 ALTER TABLE `team_member` DISABLE KEYS */;
INSERT INTO `team_member` VALUES
(1,1,1,'2026-12-13','automatic'),
(2,1,2,'2026-12-13','automatic'),
(3,1,3,'2026-12-13','automatic'),
(4,1,4,'2026-12-13','automatic'),
(5,1,5,'2026-12-13','automatic'),
(6,2,6,'2026-12-13','automatic'),
(7,2,7,'2026-12-13','automatic'),
(8,2,8,'2026-12-13','automatic'),
(9,2,9,'2026-12-13','automatic'),
(10,2,10,'2026-12-13','automatic'),
(11,3,11,'2026-12-13','automatic'),
(12,3,12,'2026-12-13','automatic'),
(13,3,13,'2026-12-13','automatic'),
(14,3,14,'2026-12-13','automatic'),
(15,3,15,'2026-12-13','automatic'),
(16,4,16,'2026-12-13','automatic'),
(17,4,17,'2026-12-13','automatic'),
(18,4,18,'2026-12-13','automatic'),
(19,4,19,'2026-12-13','automatic'),
(20,4,20,'2026-12-13','automatic'),
(21,5,21,'2026-12-13','automatic'),
(22,5,22,'2026-12-13','automatic'),
(23,5,23,'2026-12-13','automatic'),
(24,5,24,'2026-12-13','automatic'),
(25,5,25,'2026-12-13','automatic'),
(26,6,26,'2026-12-13','automatic'),
(27,6,27,'2026-12-13','automatic'),
(28,6,28,'2026-12-13','automatic'),
(29,6,29,'2026-12-13','automatic'),
(30,6,30,'2026-12-13','automatic'),
(31,7,31,'2026-12-13','automatic'),
(32,7,32,'2026-12-13','automatic'),
(33,7,33,'2026-12-13','automatic'),
(34,7,34,'2026-12-13','automatic'),
(35,7,35,'2026-12-13','automatic'),
(36,8,36,'2026-12-13','automatic'),
(37,8,37,'2026-12-13','automatic'),
(38,8,38,'2026-12-13','automatic'),
(39,8,39,'2026-12-13','automatic'),
(40,8,40,'2026-12-13','automatic');
/*!40000 ALTER TABLE `team_member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venue`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `venue` (
  `venue_id` int(11) NOT NULL AUTO_INCREMENT,
  `venue_name` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `capacity` int(11) NOT NULL,
  PRIMARY KEY (`venue_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venue`
--

LOCK TABLES `venue` WRITE;
/*!40000 ALTER TABLE `venue` DISABLE KEYS */;
INSERT INTO `venue` VALUES
(1,'SmartGyms','Nairobi','Nairobi, Kenya',500);
/*!40000 ALTER TABLE `venue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workout`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `workout` (
  `workout_id` int(11) NOT NULL AUTO_INCREMENT,
  `workout_name` varchar(100) NOT NULL,
  `workout_description` text DEFAULT NULL,
  `difficulty_level` varchar(30) DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  PRIMARY KEY (`workout_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workout`
--

LOCK TABLES `workout` WRITE;
/*!40000 ALTER TABLE `workout` DISABLE KEYS */;
INSERT INTO `workout` VALUES
(1,'Burpees','Full body exercise combining a squat, push up and jump.','Advanced',10),
(2,'Box Jumps','Explosive jumps onto a raised platform to improve power.','Intermediate',8),
(3,'Kettlebell Swings','Hip driven movement using a kettlebell to build strength.','Intermediate',10),
(4,'Mountain Climbers','Core exercise involving alternating knee drives.','Beginner',5),
(5,'Jump Squats','Squats followed by an explosive vertical jump.','Intermediate',8),
(6,'Battle Ropes','High intensity rope exercise for endurance and strength.','Advanced',10),
(7,'Push Ups','Upper body exercise targeting chest, shoulders and arms.','Beginner',5),
(8,'Wall Balls','Squat and throw a medicine ball towards a target.','Intermediate',8),
(9,'High Knees','Fast running movement performed while lifting knees.','Beginner',5),
(10,'Thrusters','Combination of a front squat and overhead press.','Advanced',10),
(11,'Lunges','Alternating leg movements to develop lower body strength.','Beginner',6),
(12,'Plank Hold','Core stability exercise maintaining a straight body position.','Beginner',5),
(13,'Jump Rope','Cardiovascular exercise using a skipping rope.','Intermediate',8),
(14,'Sprints','Short bursts of maximum running speed.','Advanced',10),
(15,'Russian Twists','Rotational abdominal exercise targeting the core.','Intermediate',6);
/*!40000 ALTER TABLE `workout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'bigdata final project'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_uca1400_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_event_leaderboard`(IN p_event_id INT)
BEGIN

    SELECT
        RANK() OVER (ORDER BY SUM(r.score) DESC) AS leaderboard_rank,
        t.team_id,
        t.team_name,
        COUNT(r.competition_workout_id) AS workouts_scored,
        ROUND(SUM(r.score), 2) AS total_score,
        ROUND(AVG(r.score), 2) AS avg_score,
        SUM(CASE WHEN r.position = 1 THEN 1 ELSE 0 END) AS first_place_wins

    FROM team t

    JOIN result r
        ON t.team_id = r.team_id

    JOIN competition_workout cw
        ON r.competition_workout_id = cw.competition_workout_id

    WHERE cw.event_id = p_event_id

    GROUP BY t.team_id, t.team_name

    ORDER BY total_score DESC;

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
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-16 20:11:04
