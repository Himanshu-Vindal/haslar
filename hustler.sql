-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: hustler
-- ------------------------------------------------------
-- Server version	8.0.41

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
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add slider',7,'add_slider'),(26,'Can change slider',7,'change_slider'),(27,'Can delete slider',7,'delete_slider'),(28,'Can view slider',7,'view_slider'),(29,'Can add about',8,'add_about'),(30,'Can change about',8,'change_about'),(31,'Can delete about',8,'delete_about'),(32,'Can view about',8,'view_about'),(33,'Can add slider2',9,'add_slider2'),(34,'Can change slider2',9,'change_slider2'),(35,'Can delete slider2',9,'delete_slider2'),(36,'Can view slider2',9,'view_slider2'),(37,'Can add slider3',10,'add_slider3'),(38,'Can change slider3',10,'change_slider3'),(39,'Can delete slider3',10,'delete_slider3'),(40,'Can view slider3',10,'view_slider3'),(41,'Can add person',11,'add_person'),(42,'Can change person',11,'change_person'),(43,'Can delete person',11,'delete_person'),(44,'Can view person',11,'view_person'),(45,'Can add reservation',12,'add_reservation'),(46,'Can change reservation',12,'change_reservation'),(47,'Can delete reservation',12,'delete_reservation'),(48,'Can view reservation',12,'view_reservation'),(49,'Can add slider4',13,'add_slider4'),(50,'Can change slider4',13,'change_slider4'),(51,'Can delete slider4',13,'delete_slider4'),(52,'Can view slider4',13,'view_slider4'),(53,'Can add menu',14,'add_menu'),(54,'Can change menu',14,'change_menu'),(55,'Can delete menu',14,'delete_menu'),(56,'Can view menu',14,'view_menu'),(57,'Can add cool_drink',15,'add_cool_drink'),(58,'Can change cool_drink',15,'change_cool_drink'),(59,'Can delete cool_drink',15,'delete_cool_drink'),(60,'Can view cool_drink',15,'view_cool_drink'),(61,'Can add dinner',16,'add_dinner'),(62,'Can change dinner',16,'change_dinner'),(63,'Can delete dinner',16,'delete_dinner'),(64,'Can view dinner',16,'view_dinner'),(65,'Can add lunch',17,'add_lunch'),(66,'Can change lunch',17,'change_lunch'),(67,'Can delete lunch',17,'delete_lunch'),(68,'Can view lunch',17,'view_lunch'),(69,'Can add slider5',18,'add_slider5'),(70,'Can change slider5',18,'change_slider5'),(71,'Can delete slider5',18,'delete_slider5'),(72,'Can view slider5',18,'view_slider5');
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$870000$yO05RgTu6HS7EDJ7sX7I74$OFMgoaeLCzuUd9bzQ4Q60agVaYOxkymtIEPWHdGpoVM=','2025-07-24 14:00:38.855906',1,'admin','','','admin@gmail.com',1,1,'2025-05-09 09:20:53.118846');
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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-05-09 09:22:04.527844','1','about object (1)',1,'[{\"added\": {}}]',8,1),(2,'2025-05-09 09:23:30.612848','1','slider object (1)',1,'[{\"added\": {}}]',7,1),(3,'2025-05-09 09:25:06.799787','1','menu object (1)',1,'[{\"added\": {}}]',14,1),(4,'2025-05-09 09:25:50.695346','2','menu object (2)',1,'[{\"added\": {}}]',14,1),(5,'2025-05-09 09:26:30.046966','1','dinner object (1)',1,'[{\"added\": {}}]',16,1),(6,'2025-05-09 09:26:59.559079','2','dinner object (2)',1,'[{\"added\": {}}]',16,1),(7,'2025-05-09 09:27:21.601128','1','slider4 object (1)',1,'[{\"added\": {}}]',13,1),(8,'2025-05-09 09:27:33.404797','2','slider4 object (2)',1,'[{\"added\": {}}]',13,1),(9,'2025-05-09 09:27:42.374373','3','slider4 object (3)',1,'[{\"added\": {}}]',13,1),(10,'2025-05-09 09:27:53.928483','4','slider4 object (4)',1,'[{\"added\": {}}]',13,1),(11,'2025-05-09 09:28:06.833249','5','slider4 object (5)',1,'[{\"added\": {}}]',13,1),(12,'2025-05-09 09:28:33.378212','1','slider3 object (1)',1,'[{\"added\": {}}]',10,1),(13,'2025-05-09 09:28:39.712559','2','slider3 object (2)',1,'[{\"added\": {}}]',10,1),(14,'2025-05-09 09:28:48.148771','3','slider3 object (3)',1,'[{\"added\": {}}]',10,1),(15,'2025-05-09 09:28:55.618696','4','slider3 object (4)',1,'[{\"added\": {}}]',10,1),(16,'2025-05-09 09:29:00.520532','5','slider3 object (5)',1,'[{\"added\": {}}]',10,1),(17,'2025-05-09 09:29:13.409657','6','slider3 object (6)',1,'[{\"added\": {}}]',10,1),(18,'2025-05-09 09:29:43.527904','1','slider2 object (1)',1,'[{\"added\": {}}]',9,1),(19,'2025-05-09 09:29:52.520026','2','slider2 object (2)',1,'[{\"added\": {}}]',9,1),(20,'2025-05-09 09:30:14.616678','3','slider2 object (3)',1,'[{\"added\": {}}]',9,1),(21,'2025-05-09 09:30:27.219325','4','slider2 object (4)',1,'[{\"added\": {}}]',9,1),(22,'2025-05-09 10:21:00.917788','1','cool_drink object (1)',1,'[{\"added\": {}}]',15,1),(23,'2025-05-09 10:23:14.977520','2','cool_drink object (2)',1,'[{\"added\": {}}]',15,1),(24,'2025-05-09 10:26:03.289667','1','lunch object (1)',1,'[{\"added\": {}}]',17,1),(25,'2025-05-09 10:26:27.848805','2','lunch object (2)',1,'[{\"added\": {}}]',17,1);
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
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(6,'sessions','session'),(8,'web','about'),(15,'web','cool_drink'),(16,'web','dinner'),(17,'web','lunch'),(14,'web','menu'),(11,'web','person'),(12,'web','reservation'),(7,'web','slider'),(9,'web','slider2'),(10,'web','slider3'),(13,'web','slider4'),(18,'web','slider5');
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
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-05-09 09:18:33.600872'),(2,'auth','0001_initial','2025-05-09 09:18:36.850564'),(3,'admin','0001_initial','2025-05-09 09:18:37.651378'),(4,'admin','0002_logentry_remove_auto_add','2025-05-09 09:18:37.682631'),(5,'admin','0003_logentry_add_action_flag_choices','2025-05-09 09:18:37.722160'),(6,'contenttypes','0002_remove_content_type_name','2025-05-09 09:18:38.101681'),(7,'auth','0002_alter_permission_name_max_length','2025-05-09 09:18:38.333401'),(8,'auth','0003_alter_user_email_max_length','2025-05-09 09:18:38.451537'),(9,'auth','0004_alter_user_username_opts','2025-05-09 09:18:38.468677'),(10,'auth','0005_alter_user_last_login_null','2025-05-09 09:18:38.718364'),(11,'auth','0006_require_contenttypes_0002','2025-05-09 09:18:38.734804'),(12,'auth','0007_alter_validators_add_error_messages','2025-05-09 09:18:38.751916'),(13,'auth','0008_alter_user_username_max_length','2025-05-09 09:18:39.054799'),(14,'auth','0009_alter_user_last_name_max_length','2025-05-09 09:18:39.351728'),(15,'auth','0010_alter_group_name_max_length','2025-05-09 09:18:39.420773'),(16,'auth','0011_update_proxy_permissions','2025-05-09 09:18:39.448462'),(17,'auth','0012_alter_user_first_name_max_length','2025-05-09 09:18:39.702067'),(18,'sessions','0001_initial','2025-05-09 09:18:39.849967'),(19,'web','0001_initial','2025-05-09 09:18:39.935561'),(20,'web','0002_about_slider2_slider3','2025-05-09 09:18:40.184814'),(21,'web','0003_person_reservation','2025-05-09 09:18:40.396445'),(22,'web','0004_reservation_person','2025-05-09 09:18:40.655732'),(23,'web','0005_slider4','2025-05-09 09:18:40.753790'),(24,'web','0006_menu','2025-05-09 09:18:40.883196'),(25,'web','0007_cool_drink_dinner_lunch','2025-05-09 09:18:41.147396'),(26,'web','0008_alter_reservation_date','2025-05-09 09:18:41.469798'),(27,'web','0009_slider5','2025-05-09 11:52:11.467571');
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
INSERT INTO `django_session` VALUES ('5i5cdhh9g3afp2w0k3uegjm4x5t494ki','.eJxVjMEOwiAQRP-FsyHQXUE8eu83kF2gUjWQlPZk_Hdp0oPeJvPezFt42tbst5YWP0dxFVqcfjum8ExlB_FB5V5lqGVdZpa7Ig_a5Fhjet0O9-8gU8t9bbQFxjNossQR3KDMxA6VJmUGRFQXx8mSjgrJwhRd6MghGoAeyYrPF7ikNsg:1uZVkJ:8Jxh0Uau5DBFsgI0kh-tVRRMJVjdhiUl2i_gxIqA2IQ','2025-07-23 14:26:03.053358'),('d2k9lhfbfi0ncfx0trg50fxo3kewpjvp','.eJxVjMsOgjAQRf-la9MAU_tw6d5vIPPoWNRAQmFl_HchYaHbc869b9PjupR-rXnuBzEX05rTLyPkZx53IQ8c75PlaVzmgeye2MNWe5skv65H-3dQsJZtHRJ4F7BDarSNMVHyrBp542dQ4QDJtYQAStplZNdAygmVxHlhIPP5AuX4OKU:1uDLpK:_gBtVy0uh6RHmuFK4xfBHwGMDF1TpM78TXna7_ikXg0','2025-05-23 11:23:38.530862'),('mayodjj3wno4xx3reruybwnwos9mpjkn','.eJxVjMsOgjAQRf-la9MAU_tw6d5vIPPoWNRAQmFl_HchYaHbc869b9PjupR-rXnuBzEX05rTLyPkZx53IQ8c75PlaVzmgeye2MNWe5skv65H-3dQsJZtHRJ4F7BDarSNMVHyrBp542dQ4QDJtYQAStplZNdAygmVxHlhIPP5AuX4OKU:1uGBEw:Qxvc42SpS_AHRjnJkXYbYfhHqAHBhJQrfaw7JQievHE','2025-05-31 06:41:46.959619'),('oco73o76ibwoum3e188k2lubmytuffdp','.eJxVjMsOgjAQRf-la9MAU_tw6d5vIPPoWNRAQmFl_HchYaHbc869b9PjupR-rXnuBzEX05rTLyPkZx53IQ8c75PlaVzmgeye2MNWe5skv65H-3dQsJZtHRJ4F7BDarSNMVHyrBp542dQ4QDJtYQAStplZNdAygmVxHlhIPP5AuX4OKU:1uDJwc:SyzXIjfCFYdVFURoYhkIovEa6EftXsP-87-OjTBmzfQ','2025-05-23 09:23:02.834261'),('pbrwx9zsiywadnxa3l1vh6jbeblbn8zd','.eJxVjDsOwjAQBe_iGlk2-EtJzxmsXa8XB5AtxUmFuDtESgHtm5n3EgnWpaZ1lDlNJM5Ci8PvhpAfpW2A7tBuXebelnlCuSlyp0NeO5XnZXf_DiqM-q09kPfKazyR9RwDO6cQ4OgykUFkG2whYyHYoIgtx5wDI2sTdUDlULw_-Us4pw:1uGD00:xTSzTVg24inqmNdmZf81sxbAhaLqQzyZNKUMiPrKmbA','2025-05-31 08:34:28.603306'),('qtao9xljgzcqgos3tglvczoi3i8av19t','.eJxVjMEOwiAQRP-FsyHQXUE8eu83kF2gUjWQlPZk_Hdp0oPeJvPezFt42tbst5YWP0dxFVqcfjum8ExlB_FB5V5lqGVdZpa7Ig_a5Fhjet0O9-8gU8t9bbQFxjNossQR3KDMxA6VJmUGRFQXx8mSjgrJwhRd6MghGoAeyYrPF7ikNsg:1uchAy:UF3Fw0GLowiwUp8vi4q587LvKB7qjNNICDzcnWNqqHc','2025-08-01 09:14:44.973847'),('sbghvddsli1ea50ctt5c7m898pdrys6o','.eJxVjMEOwiAQRP-FsyHQXUE8eu83kF2gUjWQlPZk_Hdp0oPeJvPezFt42tbst5YWP0dxFVqcfjum8ExlB_FB5V5lqGVdZpa7Ig_a5Fhjet0O9-8gU8t9bbQFxjNossQR3KDMxA6VJmUGRFQXx8mSjgrJwhRd6MghGoAeyYrPF7ikNsg:1uZVkI:TV3SuI3yJaxC9LUODzctdg0NqeZQEyYL_vZPe5QEo8A','2025-07-23 14:26:02.159126'),('smx79ca6ph9kigzzvr14bui4611v8lcj','.eJxVjMEOwiAQRP-FsyHQXUE8eu83kF2gUjWQlPZk_Hdp0oPeJvPezFt42tbst5YWP0dxFVqcfjum8ExlB_FB5V5lqGVdZpa7Ig_a5Fhjet0O9-8gU8t9bbQFxjNossQR3KDMxA6VJmUGRFQXx8mSjgrJwhRd6MghGoAeyYrPF7ikNsg:1uZVjl:3mUL1ijx_v7kU-0-jodpZdXbH56CR7yWaca23nHYLDw','2025-07-23 14:25:29.468545');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_about`
--

DROP TABLE IF EXISTS `web_about`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_about` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `about_image` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_about`
--

LOCK TABLES `web_about` WRITE;
/*!40000 ALTER TABLE `web_about` DISABLE KEYS */;
INSERT INTO `web_about` VALUES (1,'about/aboutttm1_tf6Mz5I.jpg');
/*!40000 ALTER TABLE `web_about` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_cool_drink`
--

DROP TABLE IF EXISTS `web_cool_drink`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_cool_drink` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `diss_image` varchar(100) NOT NULL,
  `dis_name` varchar(500) NOT NULL,
  `dis_dic` longtext NOT NULL,
  `price1` decimal(10,2) NOT NULL,
  `price2` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_cool_drink`
--

LOCK TABLES `web_cool_drink` WRITE;
/*!40000 ALTER TABLE `web_cool_drink` DISABLE KEYS */;
INSERT INTO `web_cool_drink` VALUES (1,'WhatsApp_Image_2025-02-11_at_1.37.41_PM_c9KoOG4.jpeg','Cold coffee','ssssssssssssss',70.00,90.00),(2,'Black_and_Brown_Sand_Texture_New_Item_Instagram_Post__352_x_350_px_aydRdHX.jpg','Black Coffee','jcnsdkjfbjdb',110.00,130.00);
/*!40000 ALTER TABLE `web_cool_drink` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_dinner`
--

DROP TABLE IF EXISTS `web_dinner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_dinner` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `diss_image` varchar(100) NOT NULL,
  `dis_name` varchar(500) NOT NULL,
  `dis_dic` longtext NOT NULL,
  `price1` decimal(10,2) NOT NULL,
  `price2` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_dinner`
--

LOCK TABLES `web_dinner` WRITE;
/*!40000 ALTER TABLE `web_dinner` DISABLE KEYS */;
INSERT INTO `web_dinner` VALUES (1,'Black_and_Brown_Sand_Texture_New_Item_Instagram_Post__352_x_350_px_1.jpg','pis','eeeee',333.00,33.00),(2,'fress26.jpg','ee','rrrrrrrrrrrrr',77.00,99.00);
/*!40000 ALTER TABLE `web_dinner` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_lunch`
--

DROP TABLE IF EXISTS `web_lunch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_lunch` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `diss_image` varchar(100) NOT NULL,
  `dis_name` varchar(500) NOT NULL,
  `dis_dic` longtext NOT NULL,
  `price1` decimal(10,2) NOT NULL,
  `price2` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_lunch`
--

LOCK TABLES `web_lunch` WRITE;
/*!40000 ALTER TABLE `web_lunch` DISABLE KEYS */;
INSERT INTO `web_lunch` VALUES (1,'fress_k0UsBOi.jpg','pasta','eeeeeeeee',33.00,222.00),(2,'fress4.jpg','ee','eeeeeeee',343.00,380.00);
/*!40000 ALTER TABLE `web_lunch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_menu`
--

DROP TABLE IF EXISTS `web_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `diss_image` varchar(100) NOT NULL,
  `dis_name` varchar(500) NOT NULL,
  `dis_dic` longtext NOT NULL,
  `price1` decimal(10,2) NOT NULL,
  `price2` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_menu`
--

LOCK TABLES `web_menu` WRITE;
/*!40000 ALTER TABLE `web_menu` DISABLE KEYS */;
INSERT INTO `web_menu` VALUES (1,'st7.jpg','pis','sssssss',90.00,110.00),(2,'fress2.jpg','pasta','nndjn',70.00,90.00);
/*!40000 ALTER TABLE `web_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_person`
--

DROP TABLE IF EXISTS `web_person`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_person` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `person` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_person`
--

LOCK TABLES `web_person` WRITE;
/*!40000 ALTER TABLE `web_person` DISABLE KEYS */;
INSERT INTO `web_person` VALUES (1,'1 person'),(2,'2 Person'),(3,'3 Person'),(4,'more-than');
/*!40000 ALTER TABLE `web_person` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_reservation`
--

DROP TABLE IF EXISTS `web_reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_reservation` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `date` date NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `person_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `web_reservation_person_id_84d0bbe3_fk_web_person_id` (`person_id`),
  CONSTRAINT `web_reservation_person_id_84d0bbe3_fk_web_person_id` FOREIGN KEY (`person_id`) REFERENCES `web_person` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_reservation`
--

LOCK TABLES `web_reservation` WRITE;
/*!40000 ALTER TABLE `web_reservation` DISABLE KEYS */;
INSERT INTO `web_reservation` VALUES (1,'vishnu','7878612778','2025-05-18','2025-05-17 06:40:58.407163',2),(2,'jmjjjmjmj','8233268860','2025-07-23','2025-07-09 14:27:31.088798',3);
/*!40000 ALTER TABLE `web_reservation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_slider`
--

DROP TABLE IF EXISTS `web_slider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_slider` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `slider_image` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_slider`
--

LOCK TABLES `web_slider` WRITE;
/*!40000 ALTER TABLE `web_slider` DISABLE KEYS */;
INSERT INTO `web_slider` VALUES (1,'slider/banner23_7lz5soh.jpeg');
/*!40000 ALTER TABLE `web_slider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_slider2`
--

DROP TABLE IF EXISTS `web_slider2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_slider2` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `slider_image` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_slider2`
--

LOCK TABLES `web_slider2` WRITE;
/*!40000 ALTER TABLE `web_slider2` DISABLE KEYS */;
INSERT INTO `web_slider2` VALUES (2,'slider2/st10.jpg'),(3,'slider2/st13.jpg'),(4,'slider2/WhatsApp_Image_2025-02-11_at_1.38.11_PM.jpeg');
/*!40000 ALTER TABLE `web_slider2` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_slider3`
--

DROP TABLE IF EXISTS `web_slider3`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_slider3` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `slider_image` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_slider3`
--

LOCK TABLES `web_slider3` WRITE;
/*!40000 ALTER TABLE `web_slider3` DISABLE KEYS */;
INSERT INTO `web_slider3` VALUES (1,'slider3/fress_I1SHKLk.jpg'),(2,'slider3/fress2_cA3HoDw.jpg'),(3,'slider3/fress4_SXDdTS7.jpg'),(4,'slider3/fress5_fyz7vJl.jpg'),(6,'slider3/fress10.jpg');
/*!40000 ALTER TABLE `web_slider3` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_slider4`
--

DROP TABLE IF EXISTS `web_slider4`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_slider4` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `slider_image` varchar(100) DEFAULT NULL,
  `diss_name` varchar(200) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_slider4`
--

LOCK TABLES `web_slider4` WRITE;
/*!40000 ALTER TABLE `web_slider4` DISABLE KEYS */;
INSERT INTO `web_slider4` VALUES (1,'slider4/w7_ycDZlFP.jpg','SRMP'),(2,'slider4/w7_FvHWnxg.jpg','DSM'),(3,'slider4/w3.jpeg','TMP'),(4,'slider4/w5.jpeg','MRME'),(5,'slider4/w7.jpg','ERMU');
/*!40000 ALTER TABLE `web_slider4` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_slider5`
--

DROP TABLE IF EXISTS `web_slider5`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `web_slider5` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `slider_image` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_slider5`
--

LOCK TABLES `web_slider5` WRITE;
/*!40000 ALTER TABLE `web_slider5` DISABLE KEYS */;
INSERT INTO `web_slider5` VALUES (1,'slider5/WhatsApp_Image_2025-02-11_at_1.38.30_PM.jpeg'),(2,'slider5/WhatsApp_Image_2025-02-11_at_1.44.53_PM.jpeg'),(3,'slider5/WhatsApp_Image_2025-02-11_at_1.44.56_PM.jpeg'),(4,'slider5/WhatsApp_Image_2025-02-11_at_1.37.42_PM.jpeg');
/*!40000 ALTER TABLE `web_slider5` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-25 23:32:02
