-- MySQL dump 10.13  Distrib 9.5.0, for macos15 (x86_64)
--
-- Host: localhost    Database: userdb
-- ------------------------------------------------------
-- Server version	9.5.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'dea2d1ee-b426-11f0-86d8-c130abcbf97d:1-179';

--
-- Table structure for table `event_attendees`
--

DROP TABLE IF EXISTS `event_attendees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_attendees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `event_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `role` enum('organizer','attendee','collaborator') NOT NULL DEFAULT 'attendee',
  `status` enum('going','maybe','not_going','invited') NOT NULL DEFAULT 'invited',
  `invited_by` int DEFAULT NULL,
  `responded_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_event_user_id` (`event_id`,`user_id`),
  UNIQUE KEY `uq_event_email` (`event_id`,`email`),
  KEY `idx_event_id` (`event_id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `fk_attendees_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_event_attendees_event` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_attendees`
--

LOCK TABLES `event_attendees` WRITE;
/*!40000 ALTER TABLE `event_attendees` DISABLE KEYS */;
INSERT INTO `event_attendees` VALUES (1,1,48,NULL,'organizer','going',48,NULL,'2025-11-26 20:30:50'),(3,3,50,NULL,'organizer','going',50,NULL,'2025-11-26 21:55:41'),(4,4,51,NULL,'organizer','going',51,NULL,'2025-11-26 22:14:51'),(7,7,55,NULL,'organizer','going',55,NULL,'2025-11-27 23:43:29'),(8,8,56,NULL,'organizer','going',56,NULL,'2025-11-28 11:31:40'),(9,9,57,NULL,'organizer','going',57,NULL,'2025-11-28 11:46:03'),(10,10,58,NULL,'organizer','going',58,NULL,'2025-11-28 12:49:16'),(11,11,58,NULL,'organizer','going',58,NULL,'2025-11-28 16:44:13'),(12,12,58,NULL,'organizer','going',58,NULL,'2025-11-28 18:27:14'),(13,13,58,NULL,'organizer','going',58,NULL,'2025-11-28 18:30:32'),(14,14,59,NULL,'organizer','going',59,NULL,'2025-11-30 00:18:42'),(16,16,60,NULL,'organizer','going',60,NULL,'2025-11-30 11:47:54'),(17,17,61,NULL,'organizer','going',61,NULL,'2025-11-30 11:59:40'),(18,18,62,NULL,'organizer','going',62,NULL,'2025-12-05 21:06:18'),(19,18,60,NULL,'attendee','maybe',62,'2025-12-05 21:08:40','2025-12-05 21:07:33'),(20,18,58,NULL,'attendee','maybe',62,'2025-12-06 14:43:22','2025-12-05 21:38:30'),(21,19,62,NULL,'organizer','going',62,NULL,'2025-12-05 22:22:26'),(22,20,58,NULL,'organizer','going',58,NULL,'2025-12-06 00:18:59'),(23,21,64,NULL,'organizer','going',64,NULL,'2025-12-06 09:06:48'),(25,23,58,NULL,'organizer','going',58,NULL,'2025-12-06 10:58:19'),(26,23,75,NULL,'attendee','maybe',58,'2025-12-06 12:56:11','2025-12-06 12:55:33'),(27,13,60,NULL,'attendee','maybe',58,'2025-12-06 13:05:52','2025-12-06 13:02:05'),(28,23,76,NULL,'organizer','going',58,'2025-12-06 13:29:53','2025-12-06 13:28:46'),(29,23,78,NULL,'attendee','invited',58,NULL,'2025-12-06 15:46:06'),(30,20,75,NULL,'attendee','invited',58,NULL,'2025-12-06 18:37:26');
/*!40000 ALTER TABLE `event_attendees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text,
  `location` varchar(255) DEFAULT NULL,
  `start_datetime` datetime NOT NULL,
  `end_datetime` datetime DEFAULT NULL,
  `created_by` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_start_datetime` (`start_datetime`),
  KEY `idx_created_by` (`created_by`),
  FULLTEXT KEY `ft_title_desc` (`title`,`description`),
  CONSTRAINT `fk_events_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (1,'Birthday Party Updated','Fun event with cake!','Cairo','2025-11-27 18:00:00','2025-11-27 22:00:00',48,'2025-11-26 20:30:50','2025-11-26 21:14:36'),(3,'Fara7 Habiba','Fara7 m3 dawry el Abtal','Cairo','2025-11-27 18:00:00','2025-11-27 22:00:00',50,'2025-11-26 21:55:41','2025-11-26 21:56:48'),(4,'DreamPark','le3b','Cairo','2025-11-27 18:00:00','2025-11-27 22:00:00',51,'2025-11-26 22:14:51','2025-11-26 22:16:11'),(7,'Cooking ','Lunch -- Kofta','House ','2004-08-10 14:00:00','2004-08-10 14:30:00',55,'2025-11-27 23:43:29','2025-11-27 23:44:28'),(8,'hello','i am','home','2025-02-12 12:01:00','2026-02-12 12:02:00',56,'2025-11-28 11:31:40','2025-11-28 11:37:57'),(9,'birthday party','reem\'s birthday','at home','2025-12-09 14:00:00','2025-12-09 17:00:00',57,'2025-11-28 11:46:03','2025-11-28 11:46:20'),(10,'yarab nekhlas','tools project','FCAI','2025-11-28 14:49:00','2025-11-28 23:59:00',58,'2025-11-28 12:49:16','2025-11-28 12:49:16'),(11,'wedding','mine','nadi','2028-10-02 14:30:00','2028-10-02 14:30:00',58,'2025-11-28 16:44:13','2025-12-06 10:55:13'),(12,'wedding','reem\'s','october','2026-09-20 19:00:00','2026-09-21 12:00:00',58,'2025-11-28 18:27:14','2025-11-28 18:27:14'),(13,'New Event ','event for recording','el sala','2025-11-28 18:30:00','2025-11-28 18:35:00',58,'2025-11-28 18:30:32','2025-11-28 18:30:47'),(14,'Eid milad sarah','F July','masr el gdeeda','2004-07-13 00:30:00','2004-07-13 01:00:00',59,'2025-11-30 00:18:42','2025-11-30 00:18:56'),(16,'mohamed birthday','safria le japan ','3al bahr','2026-11-24 06:00:00','2026-11-27 06:00:00',60,'2025-11-30 11:47:54','2025-11-30 11:48:46'),(17,'New event','Discussion','FCAI','2025-11-30 11:09:00','2025-11-30 11:20:00',61,'2025-11-30 11:59:40','2025-11-30 12:00:12'),(18,'Hangout','Abu Raya','6th of October','2025-12-05 12:00:00','2025-12-06 13:00:00',62,'2025-12-05 21:06:18','2025-12-05 21:06:18'),(19,'new event','with new ui','home','2025-12-06 00:22:00','2025-12-06 00:22:00',62,'2025-12-05 22:22:26','2025-12-05 22:22:26'),(20,'ai haga','','house','2025-12-06 02:18:00','2025-12-06 02:18:00',58,'2025-12-06 00:18:59','2025-12-06 00:18:59'),(21,'New Event 612','anything','sala','2025-12-06 11:06:00','2025-12-06 11:06:00',64,'2025-12-06 09:06:48','2025-12-06 09:06:48'),(23,'Grad','FINALLY GRADUATED','FCAI','2026-06-26 18:00:00','2026-06-26 18:00:00',58,'2025-12-06 10:58:19','2025-12-06 10:58:30');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tasks` (
  `task_id` int NOT NULL AUTO_INCREMENT,
  `event_id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `due_date` date DEFAULT NULL,
  `assigned_to` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`task_id`),
  KEY `event_id` (`event_id`),
  KEY `assigned_to` (`assigned_to`),
  CONSTRAINT `tasks_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`),
  CONSTRAINT `tasks_ibfk_2` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
INSERT INTO `tasks` VALUES (5,3,'Bride Mirror','Mirror','2025-11-18',3,'2025-11-26 22:08:02'),(6,3,'Outfit','Pink','2025-11-20',3,'2025-11-26 22:16:41'),(8,4,'Shopping','Get outfit for birthday','2025-11-20',3,'2025-11-27 21:45:37'),(9,10,'Last task','Search and Filter','2025-11-28',4,'2025-11-28 12:49:46'),(10,10,'New Task','Trial','2004-12-30',4,'2025-11-28 12:57:32'),(11,10,'new thing','burger','2009-12-28',4,'2025-11-28 13:19:57'),(13,10,'wedding ','fara7y b ezn allah ','2027-10-23',4,'2025-11-28 15:20:11'),(16,10,'ai haga','laptop','2009-02-01',3,'2025-11-28 15:21:11'),(17,13,'New task','task for recording ','2025-11-28',4,'2025-11-28 18:31:06'),(18,14,'ai haga','nemt','2003-07-10',4,'2025-11-30 00:21:03'),(19,16,'Lunch ','Pizza','2026-11-24',4,'2025-11-30 11:50:28'),(20,17,'cookies','food','2025-11-19',60,'2025-11-30 12:01:05'),(21,23,'dress after edit','dress after edit','2025-12-05',58,'2025-12-06 12:41:17'),(24,23,'new task','new task','2025-12-05',76,'2025-12-06 15:46:20');
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'attendee',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (3,'rahaf','r@gmail.com','$2b$08$Z93CmPHFBd.l63z0tHEsrey917eTuk0GCYQeMkTvc1NPfb6kerlnS','attendee'),(4,'habiba','habub@gmail.com','$2b$08$cCcia0ICNsJKgVbZDr40CuiSgmCJ5dzWBYZripjz2.SgtYSKz2q6m','attendee'),(6,'habiba','h@gmail.com','$2b$08$N3WxT4glYAEglBGzjGWAA.0IrsstxD4CZwoKZsKueDMeMWWXrYkXi','attendee'),(19,'reem','re@gmail.com','$2b$08$HG0k31Vu6/qLcF49qjgXSu4aCkWMZKUIZUuNxgsCuK480NBB23XJ6','attendee'),(26,'habiba','ha@gmail.com','$2b$08$KA3rpLUxldDMDBaLU/i0zuAbw6oZQZQv8vRbSpS78/GLDl/HaX4Wy','attendee'),(28,'ahmad','a@gmail.com','$2b$08$igLZUzHGL8.i4K42jqUxHunXToaaVP8D..L3FmvD2r9ubLXxh36t.','attendee'),(29,'yasser','ysr@gmail.com','$2b$08$/fDxPIRoRQ0bkEEKHzlri.kU5S2SWA63Dgu8SJVUKpjwzmuMwInR2','attendee'),(34,'habuba','habiba@gmail.com','$2b$08$VPObclOBFUeRgoJHV2DbKOlZJTrmB8tmU7m5oR6Q7hl.R/K0TJinq','attendee'),(35,'habibabassel','bassel@gmail.com','$2b$08$mqR2vIkVegodFMTcHK6SceMzC5Pr540HqPYH./PSzjstHpd13iYl.','attendee'),(38,'ra','rahaf@gmail.com','$2b$08$7CSKP1d5zjpy9S8AmltPHeV0eafkQCJqzdakXYBeF5mNSwvXiX4MK','attendee'),(47,'halla','halla@gmail.com','$2b$08$Glv.nvSSC7x0Q0LJ068bGe0kBySGXP26ZoR8pdi/AQFdN/Mx2SXwG','attendee'),(48,'reem','ree@gmail.com','$2b$08$e6zXtEmtmETDhOkPEglnIeeLspU6SDZPusahn53evMzjygcCnKLOG','attendee'),(49,'hallayaman','loza@gmail.com','$2b$08$UVDZywiyXpU5hglFpr6n1eMqemyCULuqKhNqvFw5CK6AKK0cIzRo.','attendee'),(50,'Younis','y@gmail.com','$2b$08$KaB8zMi3gwdz3Lc8Q8s0deRAMI86yUEAlTAmcW.Sf5cHs1DG3GqLy','attendee'),(51,'Loza','hallayman@gmail.com','$2b$08$Cgw7RfTqKk5iaKprvi4ZZeK7bLwh5D1L1Cz6DSZi4MjZhzQHix.dG','attendee'),(52,'filo','fola@gmail.com','$2b$08$JdXvdGJO0tSWmtD1krbwze2bnJ.yD3.ss/H//ulQdIws.KE8oDqWW','attendee'),(54,'habiba','habuba@gmail.com','$2b$08$B7nnGd0/ANFMOw1J4uKMqujIkDg3Pn52KCKSJVi2KuDn9rqp8oMIy','attendee'),(55,'eman hussein','lamona@gmail.com','$2b$08$n4zF1DJgD0LKMTBd0bndrO7ThtsmEMME6E9jGv7hxdf6AbooXx3S.','attendee'),(56,'halla','loz@gmail.com','$2b$08$iHsZPYAUadiA8VZEbMSKC.8o41d8IjMPVE.iNUCuABwzwg3.gJ6Ha','attendee'),(57,'reem ','deer.deer@gmaio.com','$2b$08$4ZwLc4.Y8rGftlgoAjwSOuBysfWmeMY5PktB6d.rHP7k3bhmOl7iO','attendee'),(58,'rahaf yasser','ryasser@gmail.com','$2b$08$KK89PQN72C0PJRlJIgqAvuSW1wFwGYNnGLoSCe3wlTgVUbGYJYX.q','Attendee'),(59,'sarah','s.elwy@gmail.com','$2b$08$tnxanzPTOtkzQcmV.iVHHePqJ81Hg2czEFxBVwjfL3Zh.UlP0mOUa','attendee'),(60,'mohamed mohsen ','mmohsen@gmail.com','$2b$08$FIFWtIgudnghwt44kWtnP.pIIYDPIKSDMmFtGi6xZvbJSLrAEgvqO','Attendee'),(61,'marwa ahmed','mahmed@gmail.com','$2b$08$qKPEToP/JfEMRQ5N.ftzmeW9BFGUW.ux5PlM/Egebjo4l9L.r/muO','attendee'),(62,'ahmad','ahmad@gmail.com','$2b$08$1Z/kgpgWJy/E8e/2DYMziOJyONft8/u800W/Fyy2vcxmaUxrEXjKu','Organizer'),(63,'ahmad','ahmadnew@gmail.com','$2b$08$f5q58L7fN3TibAVZZpt/TuRd79L/Yn6.UXqz4Ee3Aw3gEFOFcqwJ6','Organizer'),(64,'new','n@gmail.com','$2b$08$QXAaMWkuI8.H3fgpqxboKe0wkSEFdemZk8TkTgTbvPu02Me3PcR5m','Organizer'),(66,'new','us@gmail.com','$2b$08$qucAENtEqO.iPt5wO9ySs.PmVvN6uMKw4B8e452uph6zO6Ew5/UIK','Organizer'),(68,'te','t@gmail.com','$2b$08$N7nd/9iusVwSnKnipzDTO.D3cu9yJJHw7Y17Zar8PZR2mxba99xNe','Organizer'),(71,'new','new@gmail.com','$2b$08$SgSa6FNBCK9l2wH2/b8D0.d0WD5bXrBPkOHIREhuTN4OvJsV4VGPC','Organizer'),(72,'new','newuser@gmail.com','$2b$08$/JRttIEeUYDcGVqYmVXIteP364st4DgrgewkuTeLFge6arJBeD/4S','Organizer'),(74,'habua','hab@gmail.com','$2b$08$i7OekyP8u9VmFVyqBBSbDO7tSTwILk2haVW0XTxOa4ioXeRysOZAK','Organizer'),(75,'laptop','l@gmail.com','$2b$08$GwUEl.xjaXo3bhQ9vOYQpeQa/kyNrxd4WZmofcneD0DIMsnAE2wZK','Attendee'),(76,'yasser','yasser@gmail.com','$2b$08$6ntk/NLBuz3NlQRy9SXOp.omX7qEEwO86Q3J.2eQKZoNRHfQMVlma','Attendee'),(78,'remote','remore@gmail.com','$2b$08$uVoIMqs.Nb0.JGLG0jiQbe5qR6JjylDwlSLfNY0e/tI7Df4PJelxe','Organizer'),(82,'habiba','makhada@gmail.com','$2b$08$69s5r.Z3HpP2w8Fl5MXAb.HIZZEVWy3p4aDr26Z4YJQdfcExaLEzq','Organizer');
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

-- Dump completed on 2025-12-06 23:04:33
