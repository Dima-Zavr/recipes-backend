-- MySQL dump 10.13  Distrib 8.0.39, for Win64 (x86_64)
--
-- Host: localhost    Database: recipes_db
-- ------------------------------------------------------
-- Server version	8.0.39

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
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',3,'add_permission'),(6,'Can change permission',3,'change_permission'),(7,'Can delete permission',3,'delete_permission'),(8,'Can view permission',3,'view_permission'),(9,'Can add group',2,'add_group'),(10,'Can change group',2,'change_group'),(11,'Can delete group',2,'delete_group'),(12,'Can view group',2,'view_group'),(13,'Can add content type',4,'add_contenttype'),(14,'Can change content type',4,'change_contenttype'),(15,'Can delete content type',4,'delete_contenttype'),(16,'Can view content type',4,'view_contenttype'),(17,'Can add session',5,'add_session'),(18,'Can change session',5,'change_session'),(19,'Can delete session',5,'delete_session'),(20,'Can view session',5,'view_session'),(21,'Can add equipment',8,'add_equipment'),(22,'Can change equipment',8,'change_equipment'),(23,'Can delete equipment',8,'delete_equipment'),(24,'Can view equipment',8,'view_equipment'),(25,'Can add ingredient',9,'add_ingredient'),(26,'Can change ingredient',9,'change_ingredient'),(27,'Can delete ingredient',9,'delete_ingredient'),(28,'Can view ingredient',9,'view_ingredient'),(29,'Can add user',12,'add_user'),(30,'Can change user',12,'change_user'),(31,'Can delete user',12,'delete_user'),(32,'Can view user',12,'view_user'),(33,'Can add recipe',11,'add_recipe'),(34,'Can change recipe',11,'change_recipe'),(35,'Can delete recipe',11,'delete_recipe'),(36,'Can view recipe',11,'view_recipe'),(37,'Can add photo',10,'add_photo'),(38,'Can change photo',10,'change_photo'),(39,'Can delete photo',10,'delete_photo'),(40,'Can view photo',10,'view_photo'),(41,'Can add comment',7,'add_comment'),(42,'Can change comment',7,'change_comment'),(43,'Can delete comment',7,'delete_comment'),(44,'Can view comment',7,'view_comment'),(45,'Can add admin comment',6,'add_admincomment'),(46,'Can change admin comment',6,'change_admincomment'),(47,'Can delete admin comment',6,'delete_admincomment'),(48,'Can view admin comment',6,'view_admincomment'),(49,'Can add dish type',13,'add_dishtype'),(50,'Can change dish type',13,'change_dishtype'),(51,'Can delete dish type',13,'delete_dishtype'),(52,'Can view dish type',13,'view_dishtype'),(53,'Can add Token',14,'add_token'),(54,'Can change Token',14,'change_token'),(55,'Can delete Token',14,'delete_token'),(56,'Can view Token',14,'view_token'),(57,'Can add Token',15,'add_tokenproxy'),(58,'Can change Token',15,'change_tokenproxy'),(59,'Can delete Token',15,'delete_tokenproxy'),(60,'Can view Token',15,'view_tokenproxy');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `authtoken_token`
--

DROP TABLE IF EXISTS `authtoken_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `authtoken_token` (
  `key` varchar(40) NOT NULL,
  `created` datetime(6) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`key`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `authtoken_token_user_id_35299eff_fk_recipes_user_id` FOREIGN KEY (`user_id`) REFERENCES `recipes_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authtoken_token`
--

LOCK TABLES `authtoken_token` WRITE;
/*!40000 ALTER TABLE `authtoken_token` DISABLE KEYS */;
INSERT INTO `authtoken_token` VALUES ('3aa19b58e2b3e7d03d28a3f413a51268270ec276','2026-06-04 03:32:13.769799',1),('7ed54ee0e43b29f489bebae1e267a3a7cc035af4','2026-06-04 04:11:45.259946',2),('fc8742c8d0492b0710c9c0b66dec8b5dd088340c','2026-06-04 04:12:30.183232',3);
/*!40000 ALTER TABLE `authtoken_token` ENABLE KEYS */;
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
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_recipes_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_recipes_user_id` FOREIGN KEY (`user_id`) REFERENCES `recipes_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2026-06-01 14:15:53.188210','2','@dima_zavr1',1,'[{\"added\": {}}]',12,1),(2,'2026-06-01 14:16:21.028417','3','Ivan',1,'[{\"added\": {}}]',12,1);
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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(2,'auth','group'),(3,'auth','permission'),(14,'authtoken','token'),(15,'authtoken','tokenproxy'),(4,'contenttypes','contenttype'),(6,'recipes','admincomment'),(7,'recipes','comment'),(13,'recipes','dishtype'),(8,'recipes','equipment'),(9,'recipes','ingredient'),(10,'recipes','photo'),(11,'recipes','recipe'),(12,'recipes','user'),(5,'sessions','session');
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
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-05-15 10:07:07.414075'),(2,'contenttypes','0002_remove_content_type_name','2026-05-15 10:07:07.529377'),(3,'auth','0001_initial','2026-05-15 10:07:08.068227'),(4,'auth','0002_alter_permission_name_max_length','2026-05-15 10:07:08.197199'),(5,'auth','0003_alter_user_email_max_length','2026-05-15 10:07:08.208021'),(6,'auth','0004_alter_user_username_opts','2026-05-15 10:07:08.219163'),(7,'auth','0005_alter_user_last_login_null','2026-05-15 10:07:08.230972'),(8,'auth','0006_require_contenttypes_0002','2026-05-15 10:07:08.236272'),(9,'auth','0007_alter_validators_add_error_messages','2026-05-15 10:07:08.246029'),(10,'auth','0008_alter_user_username_max_length','2026-05-15 10:07:08.256808'),(11,'auth','0009_alter_user_last_name_max_length','2026-05-15 10:07:08.266290'),(12,'auth','0010_alter_group_name_max_length','2026-05-15 10:07:08.293689'),(13,'auth','0011_update_proxy_permissions','2026-05-15 10:07:08.300433'),(14,'auth','0012_alter_user_first_name_max_length','2026-05-15 10:07:08.310854'),(19,'sessions','0001_initial','2026-05-15 10:07:11.189302'),(20,'recipes','0001_initial','2026-06-01 13:34:12.820139'),(21,'recipes','0002_remove_recipe_favorite_by','2026-06-01 13:42:20.248151'),(22,'recipes','0003_rename_dish_types_recipe_dishtypes','2026-06-01 13:48:33.240393'),(23,'admin','0001_initial','2026-06-01 14:14:00.246487'),(24,'admin','0002_logentry_remove_auto_add','2026-06-01 14:14:00.254978'),(25,'admin','0003_logentry_add_action_flag_choices','2026-06-01 14:14:00.271145'),(26,'authtoken','0001_initial','2026-06-04 03:31:27.026783'),(27,'authtoken','0002_auto_20160226_1747','2026-06-04 03:31:27.063540'),(28,'authtoken','0003_tokenproxy','2026-06-04 03:31:27.066826'),(29,'authtoken','0004_alter_tokenproxy_options','2026-06-04 03:31:27.075457'),(30,'recipes','0004_user_refresh_token','2026-06-04 04:53:39.951170'),(31,'recipes','0005_rename_cooking_steps_recipe_cook_steps_and_more','2026-06-04 10:28:12.438221'),(32,'recipes','0006_recipe_cooking_steps_json','2026-06-05 09:23:28.614652'),(33,'recipes','0007_rename_cook_steps_recipe_cooking_steps','2026-06-05 09:26:22.780165'),(34,'recipes','0008_remove_recipe_cooking_steps','2026-06-05 09:29:06.302702'),(35,'recipes','0009_rename_cooking_steps_json_recipe_cook_steps','2026-06-05 09:29:31.105318');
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
INSERT INTO `django_session` VALUES ('0zkt74952rmwfoy9j1knux2jr0jqqnsz','.eJxVjDsOwjAQBe_iOrK8juMPJT1nsHb9wQFkS3FSIe4OkVKQ9s3MezOP21r81tPi58guDNjwvxGGZ6o7iA-s98ZDq-syE98VftDOby2m1_VwTwcFe_nVFlCT1UkJR0pkRGsRybgclAOSMhDoOIUR8kg6GSmFMNJpNDRBzsaxzxfpRzfP:1xNoTG:3I-gY5Xt4g-ln4T6PwlPPReNII5xYmwB6bmk7czbAXA','2026-11-16 09:36:54.785182'),('r91vod2gkvu8uxwyp7z3ve3zjlbd3fla','.eJxVjDsOwjAQBe_iOrK8juMPJT1nsHb9wQFkS3FSIe4OkVKQ9s3MezOP21r81tPi58guDNjwvxGGZ6o7iA-s98ZDq-syE98VftDOby2m1_VwTwcFe_nVFlCT1UkJR0pkRGsRybgclAOSMhDoOIUR8kg6GSmFMNJpNDRBzsaxzxfpRzfP:1wU3Mf:FcpYD5ZwsBxbZPYIqa7BqlRASYfksXlc3sT55_kcTJg','2026-06-15 14:11:37.131426'),('sklwbpdbbjqmre6l9nerszh7du7vciqk','.eJxVjMsOwiAQRf-FtSFAgQGX7v0GMsNDqgaS0q6M_65NutDtPefcFwu4rTVsIy9hTuzMJDv9boTxkdsO0h3brfPY27rMxHeFH3Twa0_5eTncv4OKo35rlRQRThNAVB5JRSPAgNKSIDptARyYooEoFQuOTPFO2AJeKi9QC2LvD9BhNyQ:1wNpTS:1FphW1CdN_T0g-00NMEqPzWiRnk01-Ag1hUDliWYGNA','2026-05-29 10:08:54.937905');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_admincomment`
--

DROP TABLE IF EXISTS `recipes_admincomment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_admincomment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `admin_id` bigint NOT NULL,
  `recipe_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `recipes_admincomment_admin_id_61137b25_fk_recipes_user_id` (`admin_id`),
  KEY `recipes_admincomment_recipe_id_02e502bd_fk_recipes_recipe_id` (`recipe_id`),
  CONSTRAINT `recipes_admincomment_admin_id_61137b25_fk_recipes_user_id` FOREIGN KEY (`admin_id`) REFERENCES `recipes_user` (`id`),
  CONSTRAINT `recipes_admincomment_recipe_id_02e502bd_fk_recipes_recipe_id` FOREIGN KEY (`recipe_id`) REFERENCES `recipes_recipe` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_admincomment`
--

LOCK TABLES `recipes_admincomment` WRITE;
/*!40000 ALTER TABLE `recipes_admincomment` DISABLE KEYS */;
/*!40000 ALTER TABLE `recipes_admincomment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_comment`
--

DROP TABLE IF EXISTS `recipes_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_comment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rating` smallint unsigned NOT NULL,
  `content` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` bigint NOT NULL,
  `recipe_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `recipes_comment_user_id_a283f2b7_fk_recipes_user_id` (`user_id`),
  KEY `recipes_comment_recipe_id_251ae78a_fk_recipes_recipe_id` (`recipe_id`),
  CONSTRAINT `recipes_comment_recipe_id_251ae78a_fk_recipes_recipe_id` FOREIGN KEY (`recipe_id`) REFERENCES `recipes_recipe` (`id`),
  CONSTRAINT `recipes_comment_user_id_a283f2b7_fk_recipes_user_id` FOREIGN KEY (`user_id`) REFERENCES `recipes_user` (`id`),
  CONSTRAINT `recipes_comment_chk_1` CHECK ((`rating` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_comment`
--

LOCK TABLES `recipes_comment` WRITE;
/*!40000 ALTER TABLE `recipes_comment` DISABLE KEYS */;
/*!40000 ALTER TABLE `recipes_comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_dishtype`
--

DROP TABLE IF EXISTS `recipes_dishtype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_dishtype` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_dishtype`
--

LOCK TABLES `recipes_dishtype` WRITE;
/*!40000 ALTER TABLE `recipes_dishtype` DISABLE KEYS */;
INSERT INTO `recipes_dishtype` VALUES (5,'╨┤╨╡╤Б╨╡╤А╤В'),(7,'╨┤╤А╤Г╨│╨╛╨╡'),(2,'╨╖╨░╨▓╤В╤А╨░╨║'),(4,'╨║╨╛╨╜╨┤╨╕╤В╨╡╤А╤Б╨║╨╕╨╡ ╨╕╨╖╨┤╨╡╨╗╨╕╤П'),(6,'╨╜╨░╨┐╨╕╤В╨╛╨║'),(3,'╨╛╨▒╨╡╨┤'),(1,'╤Г╨╢╨╕╨╜');
/*!40000 ALTER TABLE `recipes_dishtype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_equipment`
--

DROP TABLE IF EXISTS `recipes_equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_equipment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_equipment`
--

LOCK TABLES `recipes_equipment` WRITE;
/*!40000 ALTER TABLE `recipes_equipment` DISABLE KEYS */;
INSERT INTO `recipes_equipment` VALUES (33,'╨░╨╗╤О╨╝╨╕╨╜╨╕╨╡╨▓╤Л╨╡ ╤Д╨╛╤А╨╝╨╛╤З╨║╨╕'),(16,'╨▒╨╗╨╡╨╜╨┤╨╡╤А'),(20,'╨▒╤Г╨╝╨░╨╢╨╜╨╛╨╡ ╨┐╨╛╨╗╨╛╤В╨╡╨╜╤Ж╨╡'),(7,'╨▓╨╡╨╜╤З╨╕╨║'),(39,'╨▓╤Л╤Б╨╛╨║╨╕╨╣ ╨▒╨╛╨║╨░╨╗'),(27,'╨│╨╛╤А╨╡╨╗╨║╨░'),(1,'╨┤╨╛╤Б╨║╨░ ╤А╨░╨╖╨┤╨╡╨╗╨╛╤З╨╜╨░╤П'),(35,'╨╢╨░╤А╨╛╨┐╤А╨╛╤З╨╜╤Л╨╣ ╨║╨╛╨▓╤А╨╕╨║'),(3,'╨║╨░╤Б╤В╤А╤О╨╗╤П'),(41,'╨║╨╕╤Б╤В╨╛╤З╨║╨░ ╨║╤Г╨╗╨╕╨╜╨░╤А╨╜╨░╤П'),(22,'╨║╨╛╨║╨╛╤В╨╜╨╕╤Ж╨░'),(34,'╨║╨╛╨╜╨┤╨╕╤В╨╡╤А╤Б╨║╨╕╨╣ ╨╝╨╡╤И╨╛╨║'),(17,'╨║╤Г╨╗╨╕╨╜╨░╤А╨╜╨╛╨╡ ╨║╨╛╨╗╤М╤Ж╨╛'),(9,'╨║╤Г╨╗╨╕╨╜╨░╤А╨╜╤Л╨╡ ╨▓╨╡╤Б╤Л'),(42,'╨╗╨╛╨╢╨║╨░'),(8,'╨╗╨╛╨┐╨░╤В╨║╨░'),(30,'╨╝╨╕╨║╤Б╨╡╤А'),(4,'╨╝╨╕╤Б╨║╨░'),(2,'╨╜╨╛╨╢'),(15,'╨╜╨╛╨╢╨╜╨╕╤Ж╤Л'),(43,'╨╛╨▓╨╛╤Й╨╡╤З╨╕╤Б╤В╨║╨░'),(31,'╨┐╨╡╤А╨│╨░╨╝╨╡╨╜╤В╨╜╨░╤П ╨▒╤Г╨╝╨░╨│╨░'),(36,'╨┐╨╕╤Й╨╡╨▓╨░╤П ╨┐╨╗╨╡╨╜╨║╨░'),(23,'╨┐╨╛╨│╤А╤Г╨╢╨╜╨╛╨╣ ╨▒╨╗╨╡╨╜╨┤╨╡╤А'),(6,'╨┐╨╛╨╗╨╛╨▓╨╜╨╕╨║'),(32,'╨┐╤А╨╛╤В╨╕╨▓╨╡╨╜╤М'),(12,'╤Б╨╕╨╗╨╕╨║╨╛╨╜╨╛╨▓╨░╤П ╨╗╨╛╨┐╨░╤В╨║╨░'),(25,'╤Б╨╕╤В╨╛'),(29,'╤Б╨║╨░╨╗╨║╨░'),(10,'╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨░'),(5,'╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨░ ╨▒╨╗╨╕╨╜╨╜╨░╤П'),(21,'╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║'),(11,'╤В╨╡╤А╨║╨░'),(38,'╤В╤А╤Г╨▒╨╛╤З╨║╨░'),(26,'╤В╤Г╤А╨║╨░'),(19,'╤Д╨╛╨╗╤М╨│╨░ ╨░╨╗╤О╨╝╨╕╨╜╨╕╨╡╨▓╨░╤П'),(18,'╤Д╨╛╤А╨╝╨░ ╨┤╨╗╤П ╨╖╨░╨┐╨╡╨║╨░╨╜╨╕╤П'),(40,'╤Д╨╛╤А╨╝╨░ ╨┤╨╗╤П ╨┐╨╕╤А╨╛╨│╨░'),(14,'╤Д╨╛╤А╨╝╨░ ╨╕╨╖ ╤Д╨╛╨╗╤М╨│╨╕ ╨┤╨╗╤П ╨╖╨░╨┐╨╡╨║╨░╨╜╨╕╤П'),(37,'╤Д╨╛╤А╨╝╨░ ╨║╨╡╤А╨░╨╝╨╕╤З╨╡╤Б╨║╨░╤П'),(28,'╤Д╨╛╤А╨╝╨╛╤З╨║╨╕ ╤Д╨╕╨│╤Г╤А╨╜╤Л╨╡ ╤Б╨╡╤А╨┤╨╡╤З╨║╨╛'),(24,'╤И╨┐╨░╨╢╨║╨╕'),(13,'╤Й╨╕╨┐╤Ж╤Л ╨║╤Г╨╗╨╕╨╜╨░╤А╨╜╤Л╨╡');
/*!40000 ALTER TABLE `recipes_equipment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_ingredient`
--

DROP TABLE IF EXISTS `recipes_ingredient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_ingredient` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=131 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_ingredient`
--

LOCK TABLES `recipes_ingredient` WRITE;
/*!40000 ALTER TABLE `recipes_ingredient` DISABLE KEYS */;
INSERT INTO `recipes_ingredient` VALUES (93,'╨░╨▓╨╛╨║╨░╨┤╨╛'),(78,'╨░╨╜╤З╨╛╤Г╤Б╤Л'),(64,'╨░╨┐╨╡╨╗╤М╤Б╨╕╨╜'),(123,'╨░╤А╨░╤Е╨╕╤Б╨╛╨▓╨░╤П ╨┐╨░╤Б╤В╨░'),(45,'╨▒╨░╨║╨╗╨░╨╢╨░╨╜'),(122,'╨▒╨╡╨║╨╛╨╜'),(39,'╨▒╨╡╨╗╨╛╨╡ ╤Б╤Г╤Е╨╛╨╡ ╨▓╨╕╨╜╨╛'),(125,'╨▒╨╡╨╗╤Л╨╣ ╤Е╨╗╨╡╨▒'),(7,'╨▒╤Г╨╗╤М╨╛╨╜ ╨║╤Г╤А╨╕╨╜╨╜╤Л╨╣'),(84,'╨▓╨░╨╜╨╕╨╗╨╕╨╜'),(90,'╨▓╨░╨╜╨╕╨╗╤М ╤Б╤В╤А╤Г╤З╨║╨╛╨▓╨░╤П'),(8,'╨▓╨╡╤В╨╛╤З╨║╨░ ╤Г╨║╤А╨╛╨┐╨░'),(12,'╨▓╨╛╨┤╨░'),(79,'╨▓╤Г╤Б╤В╨╡╤А╤И╨╕╤А╤Б╨║╨╕╨╣ ╤Б╨╛╤Г╤Б'),(105,'╨│╨╛╨▓╤П╨┤╨╕╨╜╨░ (╨▓╤Л╤А╨╡╨╖╨║╨░)'),(23,'╨│╨╛╨▓╤П╨┤╨╕╨╜╨░ ╨╛╤В╨▓╨░╤А╨╜╨░╤П'),(21,'╨│╨╛╨▓╤П╨╢╨╕╨╣ ╨▒╤Г╨╗╤М╨╛╨╜'),(77,'╨│╨╛╤А╤З╨╕╤Ж╨░ ╤Б╤В╨╛╨╗╨╛╨▓╨░╤П'),(124,'╨┤╨╢╨╡╨╝'),(88,'╨┤╨╢╨╡╨╝ ╨║╤А╨░╤Б╨╜╤Л╨╣ ╤П╨│╨╛╨┤╨╜╤Л╨╣'),(66,'╨┤╨╕╨╢╨╛╨╜╤Б╨║╨░╤П ╨│╨╛╤А╤З╨╕╤Ж╨░'),(89,'╨╢╨╡╨╗╨░╤В╨╕╨╜ ╨╗╨╕╤Б╤В╨╛╨▓╨╛╨╣'),(16,'╨╖╨╡╨╗╨╡╨╜╤Л╨╣ ╨╗╤Г╨║'),(108,'╨╖╨╕╤А╨░'),(57,'╨╕╨║╤А╨░ ╨║╤А╨░╤Б╨╜╨░╤П'),(85,'╨║╨░╨║╨░╨╛ ╨┐╨╛╤А╨╛╤И╨╛╨║'),(29,'╨║╨░╨┐╤Г╤Б╤В╨░ ╨▒╨╡╨╗╨╛╨║╨░╤З╨░╨╜╨╜╨░╤П'),(130,'╨║╨░╤А╨░╨╝╨╡╨╗╤М╨╜╤Л╨╣ ╤Б╨╕╤А╨╛╨┐'),(22,'╨║╨░╤А╤В╨╛╤Д╨╡╨╗╤М'),(55,'╨║╨╕╨╜╨╖╨░'),(104,'╨║╨╗╤О╨║╨▓╨░'),(59,'╨║╨╛╨╜╤М╤П╨║'),(111,'╨║╨╛╨┐╤З╨╡╨╜╨░╤П ╨┐╨░╨┐╤А╨╕╨║╨░'),(63,'╨║╨╛╤А╨╡╨╜╤М ╨╕╨╝╨▒╨╕╤А╤П'),(28,'╨║╤А╨░╤Б╨╜╤Л╨╣ ╨▓╨╕╨╜╨╜╤Л╨╣ ╤Г╨║╤Б╤Г╤Б'),(36,'╨║╤А╨░╤Б╨╜╤Л╨╣ ╨╗╤Г╨║'),(33,'╨║╤А╨╡╨▓╨╡╤В╨║╨╕ ╨╛╤З╨╕╤Й╨╡╨╜╨╜╤Л╨╡'),(110,'╨║╤А╤Г╨┐╨░ ╨╝╨░╨╜╨╜╨░╤П'),(87,'╨║╤Г╨║╤Г╤А╤Г╨╖╨╜╤Л╨╣ ╨║╤А╨░╤Е╨╝╨░╨╗'),(20,'╨║╤Г╨╜╨╢╤Г╤В'),(97,'╨║╤Г╨╜╨╢╤Г╤В ╤З╨╡╤А╨╜╤Л╨╣ ╨╕ ╨▒╨╡╨╗╤Л╨╣'),(114,'╨║╤Г╤А╨╕╨╜╨░╤П ╨│╤А╤Г╨┤╨║╨░'),(71,'╨║╤Г╤А╨╕╨╜╨╛╨╡ ╤Д╨╕╨╗╨╡'),(24,'╨╗╨░╨▓╤А╨╛╨▓╤Л╨╣ ╨╗╨╕╤Б╤В'),(92,'╨╗╨░╨╣╨╝'),(99,'╨╗╨╡╨┤'),(119,'╨╗╨╕╤Б╤В ╤Б╨░╨╗╨░╤В╨╜╤Л╨╣'),(107,'╨╗╤Г╨║ ╨┐╨╛╤А╨╡╨╣'),(1,'╨╗╤Г╨║ ╤А╨╡╨┐╤З╨░╤В╤Л╨╣'),(32,'╨╝╨░╨║╨░╤А╨╛╨╜╤Л'),(52,'╨╝╨░╤А╨╕╨╜╨╛╨▓╨░╨╜╨╜╤Л╨╣ ╨╕╨╝╨▒╨╕╤А╤М'),(61,'╨╝╨░╤А╨╕╨╜╨╛╨▓╨░╨╜╨╜╤Л╨╣ ╨┐╨╡╤А╨╡╤Ж ╤Ж╨╕╤Ж╨░╨║'),(86,'╨╝╨░╤А╤И╨╝╨╡╨╗╨╗╨╛╤Г'),(40,'╨╝╨░╤Б╨╗╨╛'),(94,'╨╝╨░╤Б╨╗╨╛  ╨║╤Г╨╜╨╢╤Г╤В╨╜╨╛╨╡'),(68,'╨╝╨░╤Б╨╗╨╛ ╨╛╨╗╨╕╨▓╨║╨╛╨▓╨╛╨╡'),(6,'╨╝╨░╤Б╨╗╨╛ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡'),(46,'╨╝╨░╤Б╨╗╨╛ ╤Б╨╗╨╕╨▓╨╛╤З╨╜╨╛╨╡'),(60,'╨╝╨░╤Б╨╗╨╛ ╤В╨╛╨┐╨╗╨╡╨╜╨╛╨╡'),(53,'╨╝╨▓╤Б╨╗╨╛ ╨║╤Г╨╜╨╢╤Г╤В╨╜╨╛╨╡'),(67,'╨╝╨╡╨┤'),(56,'╨╝╨╕╨║╤А╨╛╨╖╨╡╨╗╨╡╨╜╤М'),(11,'╨╝╨╛╨╗╨╛╨║╨╛'),(2,'╨╝╨╛╤А╨║╨╛╨▓╤М'),(14,'╨╝╤Г╨║╨░ ╨┐╤И╨╡╨╜╨╕╤З╨╜╨░╤П'),(81,'╨╝╤П╤В╨░'),(126,'╨╛╨▓╤Б╤П╨╜╨░╤П ╨╝╤Г╨║╨░'),(112,'╨╛╨▓╤Б╤П╨╜╤Л╨╡ ╤Е╨╗╨╛╨┐╤М╤П'),(116,'╨╛╨│╤Г╤А╨╡╤Ж'),(51,'╨╛╨╗╨╕╨▓╨║╨╕ ╨▒╨╡╨╖ ╨║╨╛╤Б╤В╨╛╤З╨╡╨║'),(37,'╨╛╤А╨╡╨│╨░╨╜╨╛'),(62,'╨┐╨░╨┐╤А╨╕╨║╨░'),(4,'╨┐╨╡╤А╨╡╨┐╨╡╨╗╨╕╨╜╨╜╤Л╨╡ ╤П╨╣╤Ж╨░'),(43,'╨┐╨╡╤А╨╡╤Ж ╤Б╨╗╨░╨┤╨║╨╕╨╣'),(25,'╨┐╨╡╤А╨╡╤Ж ╤З╨╡╤А╨╜╤Л╨╣ ╨│╨╛╤А╨╛╤И╨╡╨║'),(10,'╨┐╨╡╤А╨╡╤Ж ╤З╨╡╤А╨╜╤Л╨╣ ╨╝╨╛╨╗╨╛╤В╤Л╨╣'),(117,'╨┐╨╡╤А╨╡╤Ж ╤З╨╕╨╗╨╕'),(44,'╨┐╨╡╤В╤А╤Г╤И╨║╨░'),(75,'╨┐╤И╨╡╨╜╨╕╤З╨╜╤Л╨╣ ╨▒╨░╨│╨╡╤В'),(128,'╤А╨░╨╖╤А╤Л╤Е╨╗╨╕╤В╨╡╨╗╤М'),(102,'╤А╨░╤Б╤В╨▓╨╛╤А╨╕╨╝╤Л╨╣ ╨║╨╛╤Д╨╡'),(18,'╤А╨╕╤Б ╨╢╨░╤Б╨╝╨╕╨╜ ╨╛╤В╨▓╨░╤А╨╜╨╛╨╣'),(65,'╤А╨╛╨╖╨╝╨░╤А╨╕╨╜'),(35,'╤А╤Г╨║╨║╨╛╨╗╨░'),(95,'╤Б╨░╨╗╨░╤В ╨░╨╣╤Б╨▒╨╡╤А╨│'),(74,'╤Б╨░╨╗╨░╤В ╤А╨╛╨╝╨░╨╜╨╛'),(15,'╤Б╨░╤Е╨░╤А'),(82,'╤Б╨░╤Е╨░╤А╨╜╨░╤П ╨┐╤Г╨┤╤А╨░'),(91,'╤Б╨▓╨╡╨╢╨░╤П ╨│╨╛╨╗╤Г╨▒╨╕╨║╨░'),(80,'╤Б╨▓╨╡╨╢╨░╤П ╨║╨╗╤Г╨▒╨╜╨╕╨║╨░'),(41,'╤Б╨▓╨╡╨╢╨╕╨╣ ╨▒╨░╨╖╨╕╨╗╨╕╨║'),(26,'╤Б╨▓╨╡╨║╨╗╨░'),(47,'╤Б╨╗╨╕╨▓╨║╨╕'),(103,'╤Б╨╗╨╕╨▓╨║╨╕ ╨▓╨╖╨▒╨╕╤В╤Л╨╡'),(109,'╤Б╨╗╨╛╨╡╨╜╨╛╨╡ ╤В╨╡╤Б╤В╨╛'),(30,'╤Б╨╝╨╡╤В╨░╨╜╨░'),(19,'╤Б╨╛╨╡╨▓╤Л╨╣ ╤Б╨╛╤Г╤Б'),(76,'╤Б╨╛╨║ ╨╗╨╕╨╝╨╛╨╜╨░'),(9,'╤Б╨╛╨╗╤М'),(115,'╤Б╨╛╤Г╤Б ╨▒╨░╤А╨▒╨╡╨║╤О'),(3,'╤Б╤В╨╡╨▒╨╡╨╗╤М ╤Б╨╡╨╗╤М╨┤╨╡╤А╨╡╤П'),(72,'╤Б╤Г╤И╨╡╨╜╤Л╨╡ ╨│╤А╨╕╨▒╤Л'),(38,'╤Б╤Л╤А ╨┐╨░╤А╨╝╨╡╨╖╨░╨╜'),(73,'╤Б╤Л╤А ╤В╨▓╨╡╤А╨┤╤Л╨╣'),(83,'╤В╨▓╨╛╤А╨╛╨│'),(106,'╤В╨╡╨╝╨╜╨╛╨╡ ╨┐╨╕╨▓╨╛'),(5,'╤В╨╡╤Б╤В╨╛ ╨┤╨╗╤П ╨╗╨░╨┐╤И╨╕'),(50,'╤В╨╕╨╝╤М╤П╨╜'),(54,'╤В╨╛╨╝╨░╤В ╨╢╨╡╨╗╤В╤Л╨╣'),(34,'╤В╨╛╨╝╨░╤В ╨║╤А╨░╤Б╨╜╤Л╨╣'),(27,'╤В╨╛╨╝╨░╤В╨╜╨░╤П ╨┐╨░╤Б╤В╨░'),(49,'╤В╨╛╨╝╨░╤В╤Л ╤З╨╡╤А╤А╨╕'),(96,'╤В╤Г╨╜╨╡╤Ж'),(31,'╤Г╨║╤А╨╛╨┐'),(58,'╤Д╨░╤А╤И ╨│╨╛╨▓╤П╨╢╨╕╨╣'),(120,'╤Д╨░╤А╤И ╨╝╤П╤Б╨╜╨╛╨╣'),(48,'╤Д╨╕╨╗╨╡ ╨╗╨╛╤Б╨╛╤Б╤П'),(42,'╤Е╨╗╨╡╨▒ ╨┐╤И╨╡╨╜╨╕╤З╨╜╤Л╨╣'),(121,'╤Е╨╗╨╡╨▒ ╤В╨╛╤Б╤В╨╛╨▓╤Л╨╣'),(69,'╤Ж╤Л╨┐╨╗╨╡╨╜╨╛╨║'),(17,'╤З╨╡╤Б╨╜╨╛╨║'),(70,'╤И╨░╨╝╨┐╨╕╨╜╤М╨╛╨╜╤Л'),(98,'╤И╨╛╨║╨╛╨╗╨░╨┤'),(101,'╤И╨╛╨║╨╛╨╗╨░╨┤╨╜╤Л╨╣ ╤Б╨╕╤А╨╛╨┐'),(100,'╤Н╤Б╨┐╤А╨╡╤Б╤Б╨╛'),(129,'╤П╨▒╨╗╨╛╨║╨╛'),(113,'╤П╨│╨╛╨┤╤Л ╤Б╨▓╨╡╨╢╨╕╨╡'),(13,'╤П╨╣╤Ж╨╛ c1'),(127,'╤П╨╣╤Ж╨╛ ╤Б1'),(118,'╤П╨┐╨╛╨╜╤Б╨║╨╕╨╣ ╨╝╨░╨╣╨╛╨╜╨╡╨╖');
/*!40000 ALTER TABLE `recipes_ingredient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_photo`
--

DROP TABLE IF EXISTS `recipes_photo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_photo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `image_url` varchar(200) NOT NULL,
  `recipe_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `recipes_photo_recipe_id_b4e6c7ac_fk_recipes_recipe_id` (`recipe_id`),
  CONSTRAINT `recipes_photo_recipe_id_b4e6c7ac_fk_recipes_recipe_id` FOREIGN KEY (`recipe_id`) REFERENCES `recipes_recipe` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=166 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_photo`
--

LOCK TABLES `recipes_photo` WRITE;
/*!40000 ALTER TABLE `recipes_photo` DISABLE KEYS */;
INSERT INTO `recipes_photo` VALUES (1,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7813f67d-d637-4da1-9e76-9aa08d0b02ae.webp',1),(2,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7813f67d-d637-4da1-9e76-9aa08d0b02ae.webp',1),(3,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7813f67d-d637-4da1-9e76-9aa08d0b02ae.webp',1),(4,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7813f67d-d637-4da1-9e76-9aa08d0b02ae.webp',1),(5,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7813f67d-d637-4da1-9e76-9aa08d0b02ae.webp',1),(6,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dc5c6931-bdc1-4442-8cc3-91bf958fc45f.webp',2),(7,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dc5c6931-bdc1-4442-8cc3-91bf958fc45f.webp',2),(8,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dc5c6931-bdc1-4442-8cc3-91bf958fc45f.webp',2),(9,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dc5c6931-bdc1-4442-8cc3-91bf958fc45f.webp',2),(10,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dc5c6931-bdc1-4442-8cc3-91bf958fc45f.webp',2),(11,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ab08e314-bd52-472f-9188-c7e22868d1aa.webp',3),(12,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ab08e314-bd52-472f-9188-c7e22868d1aa.webp',3),(13,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ab08e314-bd52-472f-9188-c7e22868d1aa.webp',3),(14,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ab08e314-bd52-472f-9188-c7e22868d1aa.webp',3),(15,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ab08e314-bd52-472f-9188-c7e22868d1aa.webp',3),(16,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a78801c8-9a6e-4d12-9be2-f2fe6afc196a.webp',4),(17,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a78801c8-9a6e-4d12-9be2-f2fe6afc196a.webp',4),(18,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a78801c8-9a6e-4d12-9be2-f2fe6afc196a.webp',4),(19,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a78801c8-9a6e-4d12-9be2-f2fe6afc196a.webp',4),(20,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a78801c8-9a6e-4d12-9be2-f2fe6afc196a.webp',4),(21,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b4a5cdfd-b341-4cf6-b26a-773d4726289d.webp',5),(22,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b4a5cdfd-b341-4cf6-b26a-773d4726289d.webp',5),(23,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b4a5cdfd-b341-4cf6-b26a-773d4726289d.webp',5),(24,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b4a5cdfd-b341-4cf6-b26a-773d4726289d.webp',5),(25,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b4a5cdfd-b341-4cf6-b26a-773d4726289d.webp',5),(26,'https://cdn.xn--j1agri5c.xn--p1ai/preview/4f5f813f-8ff9-4f4c-b616-b0a31fa45aef.webp',6),(27,'https://cdn.xn--j1agri5c.xn--p1ai/preview/4f5f813f-8ff9-4f4c-b616-b0a31fa45aef.webp',6),(28,'https://cdn.xn--j1agri5c.xn--p1ai/preview/4f5f813f-8ff9-4f4c-b616-b0a31fa45aef.webp',6),(29,'https://cdn.xn--j1agri5c.xn--p1ai/preview/4f5f813f-8ff9-4f4c-b616-b0a31fa45aef.webp',6),(30,'https://cdn.xn--j1agri5c.xn--p1ai/preview/4f5f813f-8ff9-4f4c-b616-b0a31fa45aef.webp',6),(31,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b999e9fc-7892-4388-94dc-ccfbcd199b12.webp',7),(32,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b999e9fc-7892-4388-94dc-ccfbcd199b12.webp',7),(33,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b999e9fc-7892-4388-94dc-ccfbcd199b12.webp',7),(34,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b999e9fc-7892-4388-94dc-ccfbcd199b12.webp',7),(35,'https://cdn.xn--j1agri5c.xn--p1ai/preview/b999e9fc-7892-4388-94dc-ccfbcd199b12.webp',7),(36,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a3505ce1-e4ce-4ce9-80d5-c24b768cd770.webp',8),(37,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a3505ce1-e4ce-4ce9-80d5-c24b768cd770.webp',8),(38,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a3505ce1-e4ce-4ce9-80d5-c24b768cd770.webp',8),(39,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a3505ce1-e4ce-4ce9-80d5-c24b768cd770.webp',8),(40,'https://cdn.xn--j1agri5c.xn--p1ai/preview/a3505ce1-e4ce-4ce9-80d5-c24b768cd770.webp',8),(41,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2d6adc62-2aaf-45ff-ba8b-5953080982bd.webp',9),(42,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2d6adc62-2aaf-45ff-ba8b-5953080982bd.webp',9),(43,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2d6adc62-2aaf-45ff-ba8b-5953080982bd.webp',9),(44,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2d6adc62-2aaf-45ff-ba8b-5953080982bd.webp',9),(45,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2d6adc62-2aaf-45ff-ba8b-5953080982bd.webp',9),(46,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7848fc2b-38e4-409d-b659-818d5949f2e9.webp',10),(47,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7848fc2b-38e4-409d-b659-818d5949f2e9.webp',10),(48,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7848fc2b-38e4-409d-b659-818d5949f2e9.webp',10),(49,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7848fc2b-38e4-409d-b659-818d5949f2e9.webp',10),(50,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7848fc2b-38e4-409d-b659-818d5949f2e9.webp',10),(51,'https://cdn.xn--j1agri5c.xn--p1ai/preview/3ddbb35f-958c-4c21-935f-40b36ffa7e0d.webp',11),(52,'https://cdn.xn--j1agri5c.xn--p1ai/preview/3ddbb35f-958c-4c21-935f-40b36ffa7e0d.webp',11),(53,'https://cdn.xn--j1agri5c.xn--p1ai/preview/3ddbb35f-958c-4c21-935f-40b36ffa7e0d.webp',11),(54,'https://cdn.xn--j1agri5c.xn--p1ai/preview/3ddbb35f-958c-4c21-935f-40b36ffa7e0d.webp',11),(55,'https://cdn.xn--j1agri5c.xn--p1ai/preview/3ddbb35f-958c-4c21-935f-40b36ffa7e0d.webp',11),(56,'https://cdn.xn--j1agri5c.xn--p1ai/preview/912d0b21-1249-4430-b7d1-a20ee0ecf05c.webp',12),(57,'https://cdn.xn--j1agri5c.xn--p1ai/preview/912d0b21-1249-4430-b7d1-a20ee0ecf05c.webp',12),(58,'https://cdn.xn--j1agri5c.xn--p1ai/preview/912d0b21-1249-4430-b7d1-a20ee0ecf05c.webp',12),(59,'https://cdn.xn--j1agri5c.xn--p1ai/preview/912d0b21-1249-4430-b7d1-a20ee0ecf05c.webp',12),(60,'https://cdn.xn--j1agri5c.xn--p1ai/preview/912d0b21-1249-4430-b7d1-a20ee0ecf05c.webp',12),(61,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dfc9fea2-f7b6-4d61-bca0-3c835239ffc0.webp',13),(62,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dfc9fea2-f7b6-4d61-bca0-3c835239ffc0.webp',13),(63,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dfc9fea2-f7b6-4d61-bca0-3c835239ffc0.webp',13),(64,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dfc9fea2-f7b6-4d61-bca0-3c835239ffc0.webp',13),(65,'https://cdn.xn--j1agri5c.xn--p1ai/preview/dfc9fea2-f7b6-4d61-bca0-3c835239ffc0.webp',13),(66,'https://cdn.xn--j1agri5c.xn--p1ai/preview/cd387977-8ab0-4379-8029-f6621bdd9fe2.webp',14),(67,'https://cdn.xn--j1agri5c.xn--p1ai/preview/cd387977-8ab0-4379-8029-f6621bdd9fe2.webp',14),(68,'https://cdn.xn--j1agri5c.xn--p1ai/preview/cd387977-8ab0-4379-8029-f6621bdd9fe2.webp',14),(69,'https://cdn.xn--j1agri5c.xn--p1ai/preview/cd387977-8ab0-4379-8029-f6621bdd9fe2.webp',14),(70,'https://cdn.xn--j1agri5c.xn--p1ai/preview/cd387977-8ab0-4379-8029-f6621bdd9fe2.webp',14),(71,'https://cdn.xn--j1agri5c.xn--p1ai/preview/13faaa24-96e4-4c64-91cc-97f396b41efa.webp',15),(72,'https://cdn.xn--j1agri5c.xn--p1ai/preview/13faaa24-96e4-4c64-91cc-97f396b41efa.webp',15),(73,'https://cdn.xn--j1agri5c.xn--p1ai/preview/13faaa24-96e4-4c64-91cc-97f396b41efa.webp',15),(74,'https://cdn.xn--j1agri5c.xn--p1ai/preview/13faaa24-96e4-4c64-91cc-97f396b41efa.webp',15),(75,'https://cdn.xn--j1agri5c.xn--p1ai/preview/13faaa24-96e4-4c64-91cc-97f396b41efa.webp',15),(76,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7984e11d-21d1-4711-9eb7-c5400ca4157b.webp',16),(77,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7984e11d-21d1-4711-9eb7-c5400ca4157b.webp',16),(78,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7984e11d-21d1-4711-9eb7-c5400ca4157b.webp',16),(79,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7984e11d-21d1-4711-9eb7-c5400ca4157b.webp',16),(80,'https://cdn.xn--j1agri5c.xn--p1ai/preview/7984e11d-21d1-4711-9eb7-c5400ca4157b.webp',16),(81,'https://cdn.xn--j1agri5c.xn--p1ai/preview/07acfbb6-59dc-47b3-ba08-6c306329913d.webp',17),(82,'https://cdn.xn--j1agri5c.xn--p1ai/preview/07acfbb6-59dc-47b3-ba08-6c306329913d.webp',17),(83,'https://cdn.xn--j1agri5c.xn--p1ai/preview/07acfbb6-59dc-47b3-ba08-6c306329913d.webp',17),(84,'https://cdn.xn--j1agri5c.xn--p1ai/preview/07acfbb6-59dc-47b3-ba08-6c306329913d.webp',17),(85,'https://cdn.xn--j1agri5c.xn--p1ai/preview/07acfbb6-59dc-47b3-ba08-6c306329913d.webp',17),(86,'https://cdn.xn--j1agri5c.xn--p1ai/preview/86160761-84dd-4fa8-8d70-c6627cba39e9.webp',18),(87,'https://cdn.xn--j1agri5c.xn--p1ai/preview/86160761-84dd-4fa8-8d70-c6627cba39e9.webp',18),(88,'https://cdn.xn--j1agri5c.xn--p1ai/preview/86160761-84dd-4fa8-8d70-c6627cba39e9.webp',18),(89,'https://cdn.xn--j1agri5c.xn--p1ai/preview/86160761-84dd-4fa8-8d70-c6627cba39e9.webp',18),(90,'https://cdn.xn--j1agri5c.xn--p1ai/preview/86160761-84dd-4fa8-8d70-c6627cba39e9.webp',18),(91,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2fa1275d-a560-4549-96f1-5c9d6894d2cf.webp',19),(92,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2fa1275d-a560-4549-96f1-5c9d6894d2cf.webp',19),(93,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2fa1275d-a560-4549-96f1-5c9d6894d2cf.webp',19),(94,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2fa1275d-a560-4549-96f1-5c9d6894d2cf.webp',19),(95,'https://cdn.xn--j1agri5c.xn--p1ai/preview/2fa1275d-a560-4549-96f1-5c9d6894d2cf.webp',19),(96,'https://cdn.xn--j1agri5c.xn--p1ai/preview/eb0c7cd4-b243-44c3-a33f-14b34cd7b6e5.webp',20),(97,'https://cdn.xn--j1agri5c.xn--p1ai/preview/eb0c7cd4-b243-44c3-a33f-14b34cd7b6e5.webp',20),(98,'https://cdn.xn--j1agri5c.xn--p1ai/preview/eb0c7cd4-b243-44c3-a33f-14b34cd7b6e5.webp',20),(99,'https://cdn.xn--j1agri5c.xn--p1ai/preview/eb0c7cd4-b243-44c3-a33f-14b34cd7b6e5.webp',20),(100,'https://cdn.xn--j1agri5c.xn--p1ai/preview/eb0c7cd4-b243-44c3-a33f-14b34cd7b6e5.webp',20),(101,'https://cdn.xn--j1agri5c.xn--p1ai/preview/f8de4b52-83e0-4ffe-b64c-3c6b80ab17ba.webp',21),(102,'https://cdn.xn--j1agri5c.xn--p1ai/preview/f8de4b52-83e0-4ffe-b64c-3c6b80ab17ba.webp',21),(103,'https://cdn.xn--j1agri5c.xn--p1ai/preview/f8de4b52-83e0-4ffe-b64c-3c6b80ab17ba.webp',21),(104,'https://cdn.xn--j1agri5c.xn--p1ai/preview/f8de4b52-83e0-4ffe-b64c-3c6b80ab17ba.webp',21),(105,'https://cdn.xn--j1agri5c.xn--p1ai/preview/f8de4b52-83e0-4ffe-b64c-3c6b80ab17ba.webp',21),(111,'https://cdn.xn--j1agri5c.xn--p1ai/preview/df614d0a-af1d-43c1-a8c7-1415855170d4.webp',23),(112,'https://cdn.xn--j1agri5c.xn--p1ai/preview/df614d0a-af1d-43c1-a8c7-1415855170d4.webp',23),(113,'https://cdn.xn--j1agri5c.xn--p1ai/preview/df614d0a-af1d-43c1-a8c7-1415855170d4.webp',23),(114,'https://cdn.xn--j1agri5c.xn--p1ai/preview/df614d0a-af1d-43c1-a8c7-1415855170d4.webp',23),(115,'https://cdn.xn--j1agri5c.xn--p1ai/preview/df614d0a-af1d-43c1-a8c7-1415855170d4.webp',23),(116,'https://esagro.ru/d/hinkali_2.jpg',24),(117,'https://esagro.ru/d/hinkali_2.jpg',24),(118,'https://esagro.ru/d/hinkali_2.jpg',24),(119,'https://esagro.ru/d/hinkali_2.jpg',24),(120,'https://esagro.ru/d/hinkali_2.jpg',24),(121,'https://cdn.xn--j1agri5c.xn--p1ai/preview/468733f1-fd44-42ee-9b46-34bddf8810b6.webp',25),(122,'https://cdn.xn--j1agri5c.xn--p1ai/preview/468733f1-fd44-42ee-9b46-34bddf8810b6.webp',25),(123,'https://cdn.xn--j1agri5c.xn--p1ai/preview/468733f1-fd44-42ee-9b46-34bddf8810b6.webp',25),(124,'https://cdn.xn--j1agri5c.xn--p1ai/preview/468733f1-fd44-42ee-9b46-34bddf8810b6.webp',25),(125,'https://cdn.xn--j1agri5c.xn--p1ai/preview/468733f1-fd44-42ee-9b46-34bddf8810b6.webp',25),(126,'https://cdn.xn--j1agri5c.xn--p1ai/preview/37e98c2d-191c-43e8-8c3a-6d9fe7bb0c32.webp',26),(127,'https://cdn.xn--j1agri5c.xn--p1ai/preview/37e98c2d-191c-43e8-8c3a-6d9fe7bb0c32.webp',26),(128,'https://cdn.xn--j1agri5c.xn--p1ai/preview/37e98c2d-191c-43e8-8c3a-6d9fe7bb0c32.webp',26),(129,'https://cdn.xn--j1agri5c.xn--p1ai/preview/37e98c2d-191c-43e8-8c3a-6d9fe7bb0c32.webp',26),(130,'https://cdn.xn--j1agri5c.xn--p1ai/preview/37e98c2d-191c-43e8-8c3a-6d9fe7bb0c32.webp',26),(146,'https://cdn.xn--j1agri5c.xn--p1ai/preview/838d7c16-df01-4972-aa8d-d5eceea848cf.webp',22),(147,'https://cdn.xn--j1agri5c.xn--p1ai/preview/838d7c16-df01-4972-aa8d-d5eceea848cf.webp',22),(148,'https://cdn.xn--j1agri5c.xn--p1ai/preview/838d7c16-df01-4972-aa8d-d5eceea848cf.webp',22),(149,'https://cdn.xn--j1agri5c.xn--p1ai/preview/838d7c16-df01-4972-aa8d-d5eceea848cf.webp',22),(150,'https://cdn.xn--j1agri5c.xn--p1ai/preview/838d7c16-df01-4972-aa8d-d5eceea848cf.webp',22),(161,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ca561421-3a68-465b-9efc-c3058ef8cfbe.webp',27),(162,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ca561421-3a68-465b-9efc-c3058ef8cfbe.webp',27),(163,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ca561421-3a68-465b-9efc-c3058ef8cfbe.webp',27),(164,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ca561421-3a68-465b-9efc-c3058ef8cfbe.webp',27),(165,'https://cdn.xn--j1agri5c.xn--p1ai/preview/ca561421-3a68-465b-9efc-c3058ef8cfbe.webp',27);
/*!40000 ALTER TABLE `recipes_photo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_recipe`
--

DROP TABLE IF EXISTS `recipes_recipe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_recipe` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `cook_time` int unsigned NOT NULL,
  `calories` int unsigned NOT NULL,
  `state` varchar(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `author_id` bigint NOT NULL,
  `cook_steps` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recipes_recipe_author_id_7274f74b_fk_recipes_user_id` (`author_id`),
  CONSTRAINT `recipes_recipe_author_id_7274f74b_fk_recipes_user_id` FOREIGN KEY (`author_id`) REFERENCES `recipes_user` (`id`),
  CONSTRAINT `recipes_recipe_chk_2` CHECK ((`calories` >= 0)),
  CONSTRAINT `recipes_recipe_cook_time_80c22a2d_check` CHECK ((`cook_time` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_recipe`
--

LOCK TABLES `recipes_recipe` WRITE;
/*!40000 ALTER TABLE `recipes_recipe` DISABLE KEYS */;
INSERT INTO `recipes_recipe` VALUES (1,'╨Ъ╤Г╤А╨╕╨╜╨╜╨░╤П ╨╗╨░╨┐╤И╨░','',30,43,'published','2025-02-14 15:31:30.658000','2026-06-05 09:26:39.740452',2,'[\"╨Ы╤Г╨║ ╨╜╨░╤А╤Г╨▒╨╕╤В╨╡ ╤В╨╛╨╜╨║╨╕╨╝╨╕ ╨┐╨╡╤А╤М╤П╨╝╨╕.\", \"╨Ь╨╛╤А╨║╨╛╨▓╤М ╨╕ ╤Б╨╡╨╗╤М╨┤╨╡╤А╨╡╨╣ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤Б╨╛╨╗╨╛╨╝╨║╨╛╨╣.\", \"╨Ю╤В╨┤╨╡╨╗╨╕╤В╨╡ ╨▓╨░╤А╤С╨╜╨╛╨╡ ╨║╤Г╤А╨╕╨╜╨╛╨╡ ╨╝╤П╤Б╨╛ ╨╛╤В ╨║╨╛╤Б╤В╨╡╨╣ ╨╕ ╨║╨╛╨╢╨╕.\", \"╨Ю╤В╨▓╨░╤А╨╜╤Л╨╡ ╨┐╨╡╤А╨╡╨┐╨╡╨╗╨╕╨╜╤Л╨╡ ╤П╨╣╤Ж╨░ ╨┐╨╛╤З╨╕╤Б╤В╨╕╤В╨╡ ╨╕ ╤А╨░╨╖╤А╨╡╨╢╤М╤В╨╡ ╨┐╨╛╨┐╨╛╨╗╨░╨╝.\", \"╨а╨░╤Б╨║╨░╤В╨░╨╣╤В╨╡ ╤В╨╡╤Б╤В╨╛ ╨┤╨╗╤П ╨╗╨░╨┐╤И╨╕ ╨▓ ╨┐╨╗╨░╤Б╤В ╤В╨╛╨╗╤Й╨╕╨╜╨╛╨╣ 3╨╝╨╝, ╤Б╨▓╨╡╤А╨╜╨╕╤В╨╡ ╨▓ ╤А╤Г╨╗╨╡╤В╨╕╨║ ╨╕ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨▓ ╨╗╨░╨┐╤И╤Г ╤В╨╛╨╗╤Й╨╕╨╜╨╛╨╣ 3╨╝╨╝.\", \"╨Т ╨║╨░╤Б╤В╤А╤О╨╗╤О ╨╜╨░╨╗╨╡╨╣╤В╨╡ ╨╕ ╤А╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛. ╨Ю╨▒╨╢╨░╤А╤М╤В╨╡ ╨╜╨░ ╤Б╤А╨╡╨┤╨╜╨╡╨╝ ╨╛╨│╨╜╨╡ ╨╗╤Г╨║, ╨╖╨░╤В╨╡╨╝ ╨╝╨╛╤А╨║╨╛╨▓╤М ╨╕ ╤Б╨╡╨╗╤М╨┤╨╡╤А╨╡╨╣. ╨Я╨╛╤Б╤В╨╛╤П╨╜╨╜╨╛ ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╨╣╤В╨╡.\", \"╨Т╨╗╨╡╨╣╤В╨╡ ╨║ ╨╛╨▓╨╛╤Й╨░╨╝ ╨▒╤Г╨╗╤М╨╛╨╜, ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╨┤╨╛ ╨║╨╕╨┐╨╡╨╜╨╕╤П.\", \"╨Ь╨╡╨╗╨║╨╛ ╨┐╨╛╤А╤Г╨▒╨╕╤В╨╡ ╤Г╨║╤А╨╛╨┐.\", \"╨Т ╨▒╤Г╨╗╤М╨╛╨╜ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨║╤Г╤А╨╕╤Ж╤Г, ╨┐╨╛╤Б╨╛╨╗╨╕╤В╨╡. ╨Р╨║╨║╤Г╤А╨░╤В╨╜╨╛ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╗╨░╨┐╤И╤Г ╨▓ ╨▒╤Г╨╗╤М╨╛╨╜ ╨╕ ╨▓╨░╤А╨╕╤В╨╡ 2 ╨╝╨╕╨╜╤Г╤В╤Л. ╨Т╤Б╤Л╨┐╤М╤В╨╡ ╤Г╨║╤А╨╛╨┐ ╨╕ ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡.\", \"╨Я╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨▒╤Г╨╗╤М╨╛╨╜ ╨┐╨╛╤А╤Ж╨╕╨╛╨╜╨╜╨╛, ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╨┐╨╡╤А╨╡╨┐╨╡╨╗╨╕╨╜╤Л╨╝╨╕ ╤П╨╣╤Ж╨░╨╝╨╕.\"]'),(2,'╨Ъ╨╗╨░╤Б╤Б╨╕╤З╨╡╤Б╨║╨╕╨╡ ╨▒╨╗╨╕╨╜╤Л','',25,217,'published','2025-02-14 15:39:47.193000','2026-06-05 09:26:39.752039',2,'[\"╨а╨░╨╖╨▒╨╡╨╣╤В╨╡ ╤П╨╣╤Ж╨░ ╨▓ ╨│╨╗╤Г╨▒╨╛╨║╨╛╨╣ ╨╝╨╕╤Б╨║╨╡. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╤Б╨░╤Е╨░╤А, ╤Б╨╛╨╗╤М, ╨▓╨╛╨┤╤Г ╨╕ ╨▓╨╖╨▒╨╕╨▓╨░╨╣╤В╨╡ ╨┐╨╛╨╗╤Г╤З╨╕╨▓╤И╤Г╤О╤Б╤П ╨╝╨░╤Б╤Б╤Г ╨▓╨╡╨╜╤З╨╕╨║╨╛╨╝.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╝╤Г╨║╤Г.\", \"╨Т ╤В╤Г ╨╢╨╡ ╨╝╨╕╤Б╨║╤Г ╨╖╨░╨╗╨╡╨╣╤В╨╡ ╨╝╨╛╨╗╨╛╨║╨╛ ╨╕ ╨╝╨░╤Б╨╗╨╛. ╨а╨░╨╖╨╝╨╡╤И╨╕╨▓╨░╨╣╤В╨╡ ╨┤╨╛ ╨┐╨╛╨╗╤Г╤З╨╡╨╜╨╕╤П ╨╛╨┤╨╜╨╛╤А╨╛╨┤╨╜╨╛╨╣ ╨╝╨░╤Б╤Б╤Л.\", \"╨а╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╤Г ╨╜╨░ ╤Б╤А╨╡╨┤╨╜╨╡╨╝ ╨╛╨│╨╜╨╡. ╨Я╨╡╤А╨╡╨┤ ╨╢╨░╤А╨║╨╛╨╣ ╨┐╨╡╤А╨▓╨╛╨│╨╛ ╨▒╨╗╨╕╨╜╨░ ╤Б╨╝╨░╨╢╤М╤В╨╡ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╤Г ╨╜╨╡╨▒╨╛╨╗╤М╤И╨╕╨╝ ╨║╨╛╨╗╨╕╤З╨╡╤Б╤В╨▓╨╛╨╝ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨│╨╛ ╨╝╨░╤Б╨╗╨░. ╨Ц╨░╤А╤М╤В╨╡ ╨▒╨╗╨╕╨╜╤З╨╕╨║╨╕ ╨┤╨╛ ╨┐╨╛╨╗╤Г╤З╨╡╨╜╨╕╤П ╤А╤Г╨╝╤П╨╜╨╛╨│╨╛ ╤Ж╨▓╨╡╤В╨░ ╤Б ╨╛╨▒╨╡╨╕╤Е ╤Б╤В╨╛╤А╨╛╨╜.\", \"╨Я╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨▒╨╗╨╕╨╜╤З╨╕╨║╨╕ ╤Б╨╛ ╤Б╨╝╨╡╤В╨░╨╜╨╛╨╣ ╨╕ ╨▓╨░╤А╨╡╨╜╤М╨╡╨╝ ╨╕╨╗╨╕ ╨╗╤О╨▒╨╛╨╣ ╨┤╤А╤Г╨│╨╛╨╣ ╨╗╤О╨▒╨╕╨╝╨╛╨╣ ╨▓╨░╨╝╨╕ ╨┤╨╛╨▒╨░╨▓╨║╨╛╨╣. ╨Я╨╛ ╨╢╨╡╨╗╨░╨╜╨╕╤О ╨╕╤Е ╤В╨░╨║╨╢╨╡ ╨╝╨╛╨╢╨╜╨╛ ╤Г╨║╤А╨░╤Б╨╕╤В╤М ╤Б╨░╤Е╨░╤А╨╜╨╛╨╣ ╨┐╤Г╨┤╤А╨╛╨╣.\"]'),(3,'╨Ц╨░╤А╨╡╨╜╤Л╨╣ ╤А╨╕╤Б ╤Б ╤П╨╣╤Ж╨╛╨╝','',30,156,'published','2025-02-14 15:42:08.555000','2026-06-05 09:26:39.759606',3,'[\"╨а╨╡╨┐╤З╨░╤В╤Л╨╣ ╨╗╤Г╨║ ╨╕ ╨╝╨╛╤А╨║╨╛╨▓╤М ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╝╨╡╨╗╨║╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝.\", \"╨Я╨╡╤А╤М╤П ╨╗╤Г╨║╨░ ╨╝╨╡╨╗╨║╨╛ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡. ╨з╨╡╤Б╨╜╨╛╨║ ╤А╨░╨╖╨┤╨░╨▓╨╕╤В╨╡ ╨┐╨╗╨╛╤Б╨║╨╛╨╣ ╤З╨░╤Б╤В╤М╤О ╨╜╨╛╨╢╨░ ╨╕ ╨╝╨╡╨╗╨║╨╛ ╨╜╨░╤А╤Г╨▒╨╕╤В╨╡.\", \"╨Э╨░ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╤А╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤П╨╣╤Ж╨░ ╨╕, ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤П, ╨╛╨▒╨╢╨░╤А╤М╤В╨╡.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║ ╤П╨╣╤Ж╨░╨╝ ╤А╨╡╨┐╤З╨░╤В╤Л╨╣ ╨╗╤Г╨║, ╨╝╨╛╤А╨║╨╛╨▓╤М, ╨┐╤А╨╛╨┤╨╛╨╗╨╢╨░╨╣╤В╨╡ ╨╛╨▒╨╢╨░╤А╨╕╨▓╨░╤В╤М. ╨Я╨╛╤Б╨╗╨╡ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤З╨╡╤Б╨╜╨╛╨║, ╤А╨╕╤Б ╨╕ ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡. ╨Ю╨▒╨╢╨░╤А╨╕╨▓╨░╨╣╤В╨╡ 2 ╨╝╨╕╨╜╤Г╤В╤Л, ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤П.\", \"╨Т╨╗╨╡╨╣╤В╨╡ ╨▓ ╤А╨╕╤Б ╤Б╨╛╨╡╨▓╤Л╨╣ ╤Б╨╛╤Г╤Б ╨╕ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Г ╨╖╨╡╨╗╤С╨╜╨╛╨│╨╛ ╨╗╤Г╨║╨░.\", \"╨У╨╛╤В╨╛╨▓╤Л╨╣ ╤А╨╕╤Б ╨┐╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨│╨╛╤А╤П╤З╨╕╨╝, ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╨╖╨╡╨╗╤С╨╜╤Л╨╝ ╨╗╤Г╨║╨╛╨╝ ╨╕ ╨║╤Г╨╜╨╢╤Г╤В╨╛╨╝.\"]'),(4,'╨С╨╛╤А╤Й ╤Б ╨│╨╛╨▓╤П╨┤╨╕╨╜╨╛╨╣','',45,33,'published','2025-02-14 15:42:29.527000','2026-06-05 09:26:39.768773',3,'[\"╨Э╨░╨╗╨╡╨╣╤В╨╡ ╨▒╤Г╨╗╤М╨╛╨╜ ╨▓ ╨║╨░╤Б╤В╤А╤О╨╗╤О, ╨┐╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╜╨░ ╨╜╨╡╨▒╨╛╨╗╤М╤И╨╛╨╣ ╨╛╨│╨╛╨╜╤М. ╨Ъ╨░╤А╤В╨╛╤Д╨╡╨╗╤М ╨╕ ╨│╨╛╨▓╤П╨┤╨╕╨╜╤Г ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╜╨╡╨▒╨╛╨╗╤М╤И╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝.\", \"╨Ь╨╛╤А╨║╨╛╨▓╤М ╨╕ ╤Б╨▓╨╡╨║╨╗╤Г ╨╜╨░╤В╤А╨╕╤В╨╡ ╨╜╨░ ╨║╤А╤Г╨┐╨╜╨╛╨╣ ╤В╤С╤А╨║╨╡. ╨Ы╤Г╨║ ╨╜╨░╤И╨╕╨╜╨║╤Г╨╣╤В╨╡ ╨╜╨░ ╨╝╨╡╨╗╨║╨╕╨╣ ╨║╤Г╨▒╨╕╨║.\", \"╨Т ╨╖╨░╨║╨╕╨┐╨╡╨▓╤И╨╕╨╣ ╨▒╤Г╨╗╤М╨╛╨╜ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨┐╨╡╤А╨╡╤Ж, ╨╗╨░╨▓╤А╨╛╨▓╤Л╨╣ ╨╗╨╕╤Б╤В, ╨║╨░╤А╤В╨╛╤Д╨╡╨╗╤М ╨╕ ╨╝╤П╤Б╨╛.\", \"╨Э╨░ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╤Г ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛. ╨Я╨╛╨║╨░ ╨╝╨░╤Б╨╗╨╛ ╨╜╨░╨│╤А╨╡╨▓╨░╨╡╤В╤Б╤П, ╨╜╨░╤В╤А╨╕╤В╨╡ ╨╖╤Г╨▒╤З╨╕╨║ ╤З╨╡╤Б╨╜╨╛╨║╨░ ╨╜╨░ ╨╝╨╡╨╗╨║╨╛╨╣ ╤В╤С╤А╨║╨╡. ╨Ю╨▒╨╢╨░╤А╤М╤В╨╡ ╨╝╨╛╤А╨║╨╛╨▓╤М, ╤З╨╡╤Б╨╜╨╛╨║ ╨╕ ╨╗╤Г╨║ ╨┤╨╛ ╨╖╨╛╨╗╨╛╤В╨╕╤Б╤В╨╛╤Б╤В╨╕. ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡ ╨╕ ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡ ╨┐╨╛ ╨▓╨║╤Г╤Б╤Г. ╨Ч╨░╨╢╨░╤А╨║╤Г ╨╕╨╖ ╨╝╨╛╤А╨║╨╛╨▓╨╕ ╨╕ ╤З╨╡╤Б╨╜╨╛╨║╨░ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨▓ ╨▒╤Г╨╗╤М╨╛╨╜.\", \"╨Ю╤В╨┤╨╡╨╗╤М╨╜╨╛ ╨╛╨▒╨╢╨░╤А╤М╤В╨╡ ╤Б╨▓╨╡╨║╨╗╤Г ╨╜╨░ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╝ ╨╝╨░╤Б╨╗╨╡, ╤Б ╨┤╨╛╨▒╨░╨▓╨╗╨╡╨╜╨╕╨╡╨╝ ╤Г╨║╤Б╤Г╤Б╨░, ╤З╤В╨╛╨▒╤Л ╨╜╨╡ ╨┐╨╛╤В╨╡╤А╤П╨╗╤Б╤П ╤Б╨▓╨╡╨║╨╛╨╗╤М╨╜╤Л╨╣ ╤Ж╨▓╨╡╤В. ╨Ъ╨░╨┐╤Г╤Б╤В╤Г ╤В╨╛╨╜╨║╨╛ ╨╜╨░╤И╨╕╨╜╨║╤Г╨╣╤В╨╡. ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡, ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡ ╤Б╨▓╨╡╨║╨╗╤Г, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤В╨╛╨╝╨░╤В╨╜╤Г╤О ╨┐╨░╤Б╤В╤Г ╨╕ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╤Б╨╝╨╡╤Б╤М ╨▓ ╨║╨░╤Б╤В╤А╤О╨╗╤О. ╨Ъ╨░╨┐╤Г╤Б╤В╤Г ╨║╨╗╨░╨┤╨╕╤В╨╡ ╨▓ ╨▒╨╛╤А╤Й ╨▓ ╨┐╨╛╤Б╨╗╨╡╨┤╨╜╤О╤О ╨╛╤З╨╡╤А╨╡╨┤╤М. ╨Я╨╛╤Б╨╗╨╡ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤Б╨░╤Е╨░╤А ╨╕ ╤Б╨╛╨╗╤М ╨╕ ╨▓╨░╤А╨╕╤В╨╡ ╤Б╤Г╨┐ ╨╜╨░ ╨╜╨╡╨▒╨╛╨╗╤М╤И╨╛╨╝ ╨╛╨│╨╜╨╡ 1 ╤З╨░╤Б.\", \"╨У╨╛╤В╨╛╨▓╤Л╨╣ ╤Б╤Г╨┐ ╨┐╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨┐╨╛╤А╤Ж╨╕╨╛╨╜╨╜╨╛, ╤Б╨╛ ╤Б╨╝╨╡╤В╨░╨╜╨╛╨╣ (╤А╨╡╨║╨╛╨╝╨╡╨╜╨┤╤Г╨╡╤В╤Б╤П ╨╕╤Б╨┐╨╛╨╗╤М╨╖╨╛╨▓╨░╤В╤М ╤Б╨╝╨╡╤В╨░╨╜╤Г ╨╢╨╕╤А╨╜╨╛╤Б╤В╤М╤О 20%) ╨╕ ╨▓╨╡╤В╨╛╤З╨║╨╛╨╣ ╤Г╨║╤А╨╛╨┐╨░.\"]'),(5,'╨Я╨░╤Б╤В╨░ ╤Б ╨║╤А╨╡╨▓╨╡╤В╨║╨░╨╝╨╕','',15,132,'published','2025-02-14 15:42:50.094000','2026-06-05 09:26:39.776611',2,'[\"╨Я╨╛╨┤╨│╨╛╤В╨╛╨▓╤М╤В╨╡ ╨╛╨▓╨╛╤Й╨╕: ╨╗╤Г╨║ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤В╨╛╨╜╨║╨╕╨╝╨╕ ╨┐╨╛╨╗╤Г╨║╨╛╨╗╤М╤Ж╨░╨╝╨╕, ╨░ ╤З╨╡╤Б╨╜╨╛╨║ тАФ ╨┐╨╗╨░╤Б╤В╨╕╨╜╨║╨░╨╝╨╕ ╤В╨╛╨╗╤Й╨╕╨╜╨╛╨╣ 2-3 ╨╝╨╝.\", \"╨в╨╛╨╝╨░╤В╤Л ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ 6-8 ╨┤╨╛╨╗╨╡╨║ ╨╕ ╤Б╨╜╨╕╨╝╨╕╤В╨╡ ╤Б ╨╜╨╕╤Е ╨║╨╛╨╢╨╕╤Ж╤Г, ╨║╨░╨║ ╨╜╨░ ╨▓╨╕╨┤╨╡╨╛. ╨Я╨╛╨╗╤Г╤З╨╕╨▓╤И╨╡╨╡╤Б╤П ╤Д╨╕╨╗╨╡ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤Б╨╛╨╗╨╛╨╝╨║╨╛╨╣ 5-6 ╨╝╨╝.\", \"╨Ю╤З╨╕╤Й╨╡╨╜╨╜╤Л╨╡ ╨╛╤В ╨┐╨░╨╜╤Ж╨╕╤А╤П ╨║╤А╨╡╨▓╨╡╤В╨║╨╕ ╨╛╤З╨╕╤Б╤В╨╕╤В╨╡ ╨╛╤В ╨▓╨╜╤Г╤В╤А╨╡╨╜╨╜╨╛╤Б╤В╨╡╨╣ ╨╕ ╤А╨░╨╖╤А╨╡╨╢╤М╤В╨╡ ╨▓╨┤╨╛╨╗╤М. ╨Я╨╛╨┤╨│╨╛╤В╨╛╨▓╤М╤В╨╡ ╨▓╨╛╨┤╤Г ╨┤╨╗╤П ╨╝╨░╨║╨░╤А╨╛╨╜ ╨╕ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤Б╨╛╨╗╤М. ╨Ъ╨╛╨│╨┤╨░ ╨▓╨╛╨┤╨░ ╨╖╨░╨║╨╕╨┐╨╕╤В, ╨╖╨░╤Б╤Л╨┐╤М╤В╨╡ ╨╝╨░╨║╨░╤А╨╛╨╜╤Л ╨▓ ╨║╨░╤Б╤В╤А╤О╨╗╤О ╨╕ ╨▓╨░╤А╨╕╤В╨╡ ╨╜╨░ 1 ╨╝╨╕╨╜╤Г╤В╤Г ╨╝╨╡╨╜╤М╤И╨╡ ╤А╨╡╨║╨╛╨╝╨╡╨╜╨┤╨╛╨▓╨░╨╜╨╜╨╛╨│╨╛ ╨▓╤А╨╡╨╝╨╡╨╜╨╕, ╤Г╨║╨░╨╖╨░╨╜╨╜╨╛╨│╨╛ ╨╜╨░ ╤Г╨┐╨░╨║╨╛╨▓╨║╨╡.\", \"╨а╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╤Г, ╤Б╨╝╨░╨╢╤М╤В╨╡ ╨╡╤С ╨╝╨░╤Б╨╗╨╛╨╝ ╨┤╨╗╤П ╨╢╨░╤А╨║╨╕. ╨Ю╨▒╨╢╨░╤А╤М╤В╨╡ ╤З╨╡╤Б╨╜╨╛╨║ ╨▓ ╤В╨╡╤З╨╡╨╜╨╕╨╕ 30 ╤Б╨╡╨║╤Г╨╜╨┤, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║╤А╨╡╨▓╨╡╤В╨║╨╕ ╨╕ ╨╗╤Г╨║.\", \"╨Я╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡, ╨▓╨╗╨╡╨╣╤В╨╡ ╤Б╤Г╤Е╨╛╨╡ ╨▒╨╡╨╗╨╛╨╡ ╨▓╨╕╨╜╨╛ ╨╕ ╨┤╨░╨╣╤В╨╡ ╨╡╨╝╤Г ╨▓╤Л╨┐╨░╤А╨╕╤В╤М╤Б╤П ╨▓ ╤В╨╡╤З╨╡╨╜╨╕╨╡ 1 ╨╝╨╕╨╜╤Г╤В╤Л, ╨╖╨░╤В╨╡╨╝ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤Б╨╛╨╗╤М ╨╕ ╨╛╤А╨╡╨│╨░╨╜╨╛. ╨Я╨╛╤Б╨╗╨╡ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤В╨╛╨╝╨░╤В╤Л, ╨┐╤А╨╛╨│╤А╨╡╨╣╤В╨╡ ╨▓ ╤В╨╡╤З╨╡╨╜╨╕╨╡ 20-30 ╤Б╨╡╨║╤Г╨╜╨┤, ╤З╤В╨╛╨▒╤Л ╤В╨╛╨╝╨░╤В╤Л ╨╜╨╡ ╤А╨░╨╖╨▓╨░╤А╨╕╨╗╨╕╤Б╤М ╨╕ ╤Б╨╜╨╕╨╝╨░╨╣╤В╨╡ ╤Б ╨╛╨│╨╜╤П.\", \"╨Т ╨║╨░╤Б╤В╤А╤О╨╗╤О ╨╜╨░╨╗╨╡╨╣╤В╨╡ ╨╕ ╤А╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛. ╨Ю╨▒╨╢╨░╤А╤М╤В╨╡ ╨╜╨░ ╤Б╤А╨╡╨┤╨╜╨╡╨╝ ╨╛╨│╨╜╨╡ ╨╗╤Г╨║, ╨╖╨░╤В╨╡╨╝ ╨╝╨╛╤А╨║╨╛╨▓╤М ╨╕ ╤Б╨╡╨╗╤М╨┤╨╡╤А╨╡╨╣. ╨Я╨╛╤Б╤В╨╛╤П╨╜╨╜╨╛ ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╨╣╤В╨╡.\", \"╨Т ╨│╨╛╤В╨╛╨▓╤Л╨╣ ╤Б╨╛╤Г╤Б ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨┐╨░╤Б╤В╤Г, ╤А╤Г╨║╨║╨╛╨╗╤Г, ╨░ ╨╗╨╕╤Б╤В╤М╤П ╨▒╨░╨╖╨╕╨╗╨╕╨║╨░ ╨╜╨░╤А╨▓╨╕╤В╨╡, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓ ╨┐╨░╤Б╤В╤Г ╨╕ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡. ╨з╤В╨╛╨▒╤Л ╤Б╨╛╤Г╤Б╨░ ╨▒╤Л╨╗╨╛ ╨▒╨╛╨╗╤М╤И╨╡, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╜╨╡╨╝╨╜╨╛╨│╨╛ ╨▓╨╛╨┤╤Л, ╨▓ ╨║╨╛╤В╨╛╤А╨╛╨╣ ╨▓╨░╤А╨╕╨╗╨░╤Б╤М ╨┐╨░╤Б╤В╨░.\", \"╨Т╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨┐╨░╤Б╤В╤Г ╨▓ ╤В╨░╤А╨╡╨╗╨║╤Г ╤Б ╨┐╨╛╨╝╨╛╤Й╤М╤О ╨┐╨╛╨╗╨╛╨▓╨╜╨╕╨║╨░ ╨╕ ╨║╤Г╨╗╨╕╨╜╨░╤А╨╜╨╛╨│╨╛ ╨┐╨╕╨╜╤Ж╨╡╤В╨░, ╨┤╨╡╨║╨╛╤А╨╕╤А╤Г╨╣╤В╨╡ ╤А╤Г╨║╨║╨╛╨╗╨╛╨╣ ╨╕ ╤Б╨▓╨╡╨╢╨╕╨╝ ╨▒╨░╨╖╨╕╨╗╨╕╨║╨╛╨╝.\"]'),(6,'╨и╨░╨║╤И╤Г╨║╨░','',20,130,'published','2025-02-14 15:43:11.861000','2026-06-05 09:26:39.787692',3,'[\"╨С╨░╨│╨╡╤В ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╨╗╨╛╨╝╤В╨╕╨║╨╕.\", \"╨в╨╛╨╝╨░╤В╤Л ╨╕ ╨╗╤Г╨║ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╝╨╡╨╗╨║╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝.\", \"╨в╨░╨║ ╨╢╨╡ ╨╝╨╡╨╗╨║╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨▒╨╛╨╗╨│╨░╤А╤Б╨║╨╕╨╣ ╨┐╨╡╤А╨╡╤Ж, ╤З╨╡╤Б╨╜╨╛╨║ ╨╕ ╨▒╨░╨║╨╗╨░╨╢╨░╨╜.\", \"╨Э╨░ ╤Б╤Г╤Е╨╛╨╣ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╤Б╨╗╨╡╨│╨║╨░ ╨┐╨╛╨┤╤Б╤Г╤И╨╕╤В╨╡ ╤Е╨╗╨╡╨▒.\", \"╨Э╨░ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╤А╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛ ╨╕ ╨▒╤Л╤Б╤В╤А╨╛ ╨╛╨▒╨╢╨░╤А╤М╤В╨╡ ╤Б╨╜╨░╤З╨░╨╗╨░ ╨╗╤Г╨║, ╨┐╨╛╤Б╨╗╨╡ ╨┐╨╡╤А╨╡╤Ж ╨╕ ╨▒╨░╨║╨╗╨░╨╢╨░╨╜. ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡, ╨╢╨░╤А╤М╤В╨╡ 3 ╨╝╨╕╨╜╤Г╤В╤Л, ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤П.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║ ╨╛╨▓╨╛╤Й╨░╨╝ ╤З╨╡╤Б╨╜╨╛╨║ ╨╕ ╤В╨╛╨╝╨░╤В╤Л, ╨┐╨╛╤Б╨╛╨╗╨╕╤В╨╡ ╨╕ ╤В╨╛╨╝╨╕╤В╨╡ ╨┤╨╛ ╨┐╨╛╤П╨▓╨╗╨╡╨╜╨╕╤П ╤Б╨╛╨║╨░.\", \"╨б╨┤╨╡╨╗╨░╨╣╤В╨╡ ╨▓ ╨╛╨▓╨╛╤Й╨╜╨╛╨╣ ╤Б╨╝╨╡╤Б╨╕ ╤Г╨│╨╗╤Г╨▒╨╗╨╡╨╜╨╕╤П ╨╕ ╨▓╨▒╨╡╨╣╤В╨╡ ╨▓ ╨╜╨╕╤Е ╤П╨╣╤Ж╨░. ╨Т╨╝╨╡╤И╨░╨╣╤В╨╡ ╨▒╨╡╨╗╨╛╨║ ╨▓ ╨╛╨▓╨╛╤Й╨╜╤Г╤О ╨╖╨░╨╢╨░╤А╨║╤Г, ╨╜╨╡ ╨╜╨░╤А╤Г╤И╨░╤П ╤Ж╨╡╨╗╨╛╤Б╤В╨╜╨╛╤Б╤В╤М ╨╢╨╡╨╗╤В╨║╨░, ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡ ╨╕ ╨┐╨╛╤Б╨╛╨╗╨╕╤В╨╡.\", \"╨б╨╡╤А╨▓╨╕╤А╤Г╨╣╤В╨╡ ╤И╨░╨║╤И╤Г╨║╤Г ╨┐╨╛╤А╤Ж╨╕╨╛╨╜╨╜╨╛. ╨Ы╨╕╤Б╤В╤М╤П ╨┐╨╡╤В╤А╤Г╤И╨║╨╕ ╨╝╨╡╨╗╨║╨╛ ╨┐╨╛╤А╤Г╨▒╨╕╤В╨╡ ╨╕ ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╨│╨╛╤В╨╛╨▓╨╛╨╡ ╨▒╨╗╤О╨┤╨╛. ╨Я╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╤Б ╤Е╤А╤Г╤Б╤В╤П╤Й╨╕╨╝ ╨▒╨░╨│╨╡╤В╨╛╨╝.\"]'),(7,'╨а╤Л╨▒╨╜╤Л╨╣ ╨┐╨╕╤А╨╛╨│ ╨║╨╕╤И ╤Б ╨╗╨╛╤Б╨╛╤Б╨╡╨╝','',90,361,'published','2025-02-14 15:43:32.541000','2026-06-05 09:26:39.796060',3,'[\"╨Т ╨╝╨╕╤Б╨║╨╡ ╤Б╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╝╤Г╨║╤Г, ╤Б╨╛╨╗╤М, ╤Б╨░╤Е╨░╤А ╨╕ ╨╛╤Е╨╗╨░╨╢╨┤╨╡╨╜╨╕╨╡ ╤Б╨╗╨╕╨▓╨╛╤З╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛.\", \"╨С╤Л╤Б╤В╤А╨╛ ╨┐╨╡╤А╨╡╤В╤А╨╕╤В╨╡ ╨▓╤Б╨╡ ╨╕╨╜╨│╤А╨╡╨┤╨╕╨╡╨╜╤В╤Л ╨▓ ╨╝╨╕╤Б╨║╨╡ ╨▓ ╨║╤А╨╛╤И╨║╤Г.\", \"╨Ц╨╡╨╗╤В╨╛╨║ ╨╛╤В╨┤╨╡╨╗╨╕╤В╨╡ ╨╛╤В ╨▒╨╡╨╗╨║╨░.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╢╨╡╨╗╤В╨╛╨║ ╨▓ ╨║╤А╨╛╤И╨║╤Г ╨╕╨╖ ╨╝╤Г╨║╨╕ ╨╕ ╤В╤Й╨░╤В╨╡╨╗╤М╨╜╨╛ ╨▓╨╝╨╡╤И╨░╨╣╤В╨╡. ╨Я╨╡╤Б╨╛╤З╨╜╨╛╨╡ ╤В╨╡╤Б╤В╨╛ ╨│╨╛╤В╨╛╨▓╨╛.\", \"╨Т ╨╛╨┤╨╜╨╛╤А╨░╨╖╨╛╨▓╤Г╤О ╤Д╨╛╤А╨╝╤Г ╨╕╨╖ ╤Д╨╛╨╗╤М╨│╨╕ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨┐╨╡╤Б╨╛╤З╨╜╨╛╨╡ ╤В╨╡╤Б╤В╨╛ ╨╕ ╨╛╤В╤Д╨╛╤А╨╝╤Г╨╣╤В╨╡ ╤Б╤В╨╡╨╜╨║╨╕ ╨╕ ╨┤╨╜╨╛. ╨н╤В╨╛ ╨╝╨╛╨╢╨╜╨╛ ╨┤╨╡╨╗╨░╤В╤М ╤А╤Г╨║╨░╨╝╨╕ ╨╕╨╗╨╕ ╨╗╨╛╨╢╨║╨╛╨╣.\", \"╨Р╨║╨║╤Г╤А╨░╤В╨╜╨╛ ╤Б╨╜╨╕╨╝╨╕╤В╨╡ ╨╕╨╖╨╗╨╕╤И╨║╨╕ ╤В╨╡╤Б╤В╨░ ╨╗╨╛╨╢╨║╨╛╨╣ ╤Б ╨▓╨╡╤А╤Е╨░ ╤Д╨╛╤А╨╝╤Л.\", \"╨Ю╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨╛╤Б╨╜╨╛╨▓╤Г ╨╖╨░╨┐╨╡╨║╨░╤В╤М╤Б╤П ╨▓ ╨┤╤Г╤Е╨╛╨▓╨║╤Г ╨┐╤А╨╕ 180 ╨│╤А╨░╨┤╤Г╤Б╨░╤Е ╨╜╨░ 10 ╨╝╨╕╨╜╤Г╤В, ╤А╨╡╨╢╨╕╨╝ ╨║╨╛╨╜╨▓╨╡╨║╤Ж╨╕╤П.\", \"╨Э╨░╤А╨╡╨╢╤М╤В╨╡ ╤Б╤Л╤А ╨║╤А╤Г╨┐╨╜╤Л╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝, ╨┐╨╡╤А╨╡╨╗╨╛╨╢╨╕╤В╨╡ ╨▓ ╤З╨░╤И╤Г ╨▒╨╗╨╡╨╜╨┤╨╡╤А╨░ ╨╕ ╤Б╨┤╨╡╨╗╨░╨╣╤В╨╡ ╨║╤А╨╛╤И╨║╤Г.\", \"╨в╨╛╨╝╨░╤В╤Л ╤З╨╡╤А╤А╨╕ ╤А╨░╨╖╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╨║╨╕.\", \"╨Ы╨╛╤Б╨╛╤Б╤М ╨┐╤А╨╛╨╝╨╛╨║╨╜╨╕╤В╨╡ ╤Б╨░╨╗╤Д╨╡╤В╨║╨╛╨╣ ╨╕ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨║╤Г╨▒╨╕╨║╨╛╨╝.\", \"╨в╤А╨╕ ╤П╨╣╤Ж╨░ ╤А╨░╨╖╨▒╨╡╨╣╤В╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г ╨╕ ╨╖╨░╨╗╨╡╨╣╤В╨╡ ╤Б╨╗╨╕╨▓╨║╨░╨╝╨╕ (╨╝╨╛╨╢╨╡╤В╨╡ ╨╕╤Б╨┐╨╛╨╗╤М╨╖╨╛╨▓╨░╤В╤М ╤Б╨╗╨╕╨▓╨║╨╕ ╨╢╨╕╤А╨╜╨╛╤Б╤В╤М╤О 20% ╨╕╨╗╨╕ 33%). ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡ ╨╕ ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡.\", \"╨Ф╨╗╤П ╨╜╨░╤З╨╕╨╜╨║╨╕: ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╝╨╛╨╗╨╛╤З╨╜╨╛-╤П╨╕╤З╨╜╤Г╤О ╤Б╨╝╨╡╤Б╤М ╨▓╨╡╨╜╤З╨╕╨║╨╛╨╝ ╨╕ ╨▓╤Б╤Л╨┐╤М╤В╨╡ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Г ╨╕╨╖╨╝╨╡╨╗╤М╤З╨╡╨╜╨╜╨╛╨│╨╛ ╨┐╨░╤А╨╝╨╡╨╖╨░╨╜╨░.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г ╤Б ╨╜╨░╤З╨╕╨╜╨║╨╛╨╣ ╤А╤Л╨▒╤Г, ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Г ╤В╨╛╨╝╨░╤В╨╛╨▓ ╤З╨╡╤А╤А╨╕ ╨╕ ╨╗╨╕╤Б╤В╤М╤П ╨▓╨╡╤В╨╛╤З╨║╨╕ ╤В╨╕╨╝╤М╤П╨╜╨░.\", \"╨Ф╨╛╤Б╤В╨░╨╜╤М╤В╨╡ ╨╕╨╖ ╨┤╤Г╤Е╨╛╨▓╨║╨╕ ╨│╨╛╤В╨╛╨▓╤Г╤О ╨╛╤Б╨╜╨╛╨▓╤Г ╨┤╨╗╤П ╨║╨╕╤И╨░.\", \"╨Ч╨░╨╗╨╡╨╣╤В╨╡ ╨╛╤Б╨╜╨╛╨▓╤Г ╨╜╨░╤З╨╕╨╜╨║╨╛╨╣. ╨Я╨╛╤Б╤Л╨┐╤М╤В╨╡ ╨╛╤Б╤В╨░╨▓╤И╨╕╨╝╤Б╤П ╨┐╨░╤А╨╝╨╡╨╖╨░╨╜╨╛╨╝ ╨╕ ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╤Б╨▓╨╡╤А╤Е╤Г ╨╛╤Б╤В╨░╨▓╤И╨╕╨╡╤Б╤П ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╨║╨╕ ╤В╨╛╨╝╨░╤В╨╛╨▓.\", \"╨Ч╨░╨┐╨╡╨║╨░╨╣╤В╨╡ ╨║╨╕╤И ╨╜╨░ 180 ╨│╤А╨░╨┤╤Г╤Б╨░╤Е ╨╜╨░ 20 ╨╝╨╕╨╜╤Г╤В, ╤А╨╡╨╢╨╕╨╝ ╨║╨╛╨╜╨▓╨╡╨║╤Ж╨╕╤П.\", \"╨У╨╛╤В╨╛╨▓╤Л╨╣ ╨║╨╕╤И ╨┤╨╛╤Б╤В╨░╨╜╤М╤В╨╡ ╨╕╨╖ ╨┤╤Г╤Е╨╛╨▓╨║╨╕. ╨Ю╤Б╨▓╨╛╨▒╨╛╨┤╨╕╤В╨╡ ╨╛╤В ╨╛╨┤╨╜╨╛╤А╨░╨╖╨╛╨▓╨╛╨╣ ╤Д╨╛╤А╨╝╤Л ╨┐╤А╨╕ ╨┐╨╛╨╝╨╛╤Й╨╕ ╨╜╨╛╨╢╨╜╨╕╤Ж.\", \"╨У╨╛╤В╨╛╨▓╤Л╨╣ ╨║╨╕╤И ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╤В╨╕╨╝╤М╤П╨╜╨╛╨╝.\"]'),(8,'╨в╨░╤А╤В╨░╤А ╨╕╨╖ ╨╗╨╛╤Б╨╛╤Б╤П','',25,132,'published','2025-02-14 15:44:09.212000','2026-06-05 09:26:39.805430',3,'[\"╨Ю╨╗╨╕╨▓╨║╨╕ ╤А╨░╨╖╨┤╨░╨▓╨╕╤В╨╡ ╨┐╨░╨╗╤М╤Ж╨░╨╝╨╕ ╨╕ ╨╝╨╡╨╗╨║╨╛ ╨╜╨░╤А╤Г╨▒╨╕╤В╨╡. ╨Я╨░╤А╤Г ╨╛╨╗╨╕╨▓╨╛╨║ ╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╜╨░ ╨┤╨╡╨║╨╛╤А. ╨Ь╨░╤А╨╕╨╜╨╛╨▓╨░╨╜╨╜╤Л╨╣ ╨╕╨╝╨▒╨╕╤А╤М ╨╝╨╡╨╗╨║╨╛ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╕ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨║ ╨╛╨╗╨╕╨▓╨║╨░╨╝.\", \"╨Ы╨╛╤Б╨╛╤Б╤М ╤А╨░╨╖╨┤╨╡╨╗╨╕╤В╨╡ ╨╜╨░ ╤Г╨┤╨╛╨▒╨╜╤Л╨╡ ╤Б╨╗╨░╨╣╤Б╤Л ╨╕ ╨║╨░╨╢╨┤╤Л╨╣ ╨╗╨╛╨╝╤В╨╕╨║ ╨╝╨╡╨╗╨║╨╛ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║ ╨╕╨╝╨▒╨╕╤А╤О ╨╕ ╨╛╨╗╨╕╨▓╨║╨░╨╝. ╨Т╨╗╨╡╨╣╤В╨╡ ╨║ ╤А╤Л╨▒╨╡ ╤Б╨╛╨╡╨▓╤Л╨╣ ╤Б╨╛╤Г╤Б ╨╕ ╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╝╨░╤А╨╕╨╜╨╛╨▓╨░╤В╤М╤Б╤П 5 ╨╝╨╕╨╜╤Г╤В.\", \"╨в╨╛╨╝╨░╤В ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╤З╨╡╤В╨▓╨╡╤А╤В╨╕╨╜╨║╨╕, ╤Г╨┤╨░╨╗╨╕╤В╨╡ ╨║╨╛╨╢╨╕╤Ж╤Г ╨╜╨╛╨╢╨╛╨╝. ╨Ы╨╛╨╢╨║╨╛╨╣ ╤Г╨┤╨░╨╗╨╕╤В╨╡ ╨╕╨╖ ╤В╨╛╨╝╨░╤В╨░ ╤Б╨╡╨╝╨╡╨╜╨░. ╨Я╨╛╤А╤Г╨▒╨╕╤В╨╡ ╤В╨╛╨╝╨░╤В╤Л ╨╝╨╡╨╗╨║╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝ ╨╕ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г ╤Б ╤А╤Л╨▒╨╛╨╣.\", \"╨Ъ╨╕╨╜╨╖╤Г ╨╕ ╨┐╨╡╤А╤М╤П ╨╗╤Г╨║╨░ ╨╝╨╡╨╗╨║╨╛ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г. ╨Я╨╛╨╗╨╡╨╣╤В╨╡ ╨║╤Г╨╜╨╢╤Г╤В╨╜╤Л╨╝ ╨╝╨░╤Б╨╗╨╛╨╝ ╨╕ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡ ╤В╨░╤А╤В╨░╤А.\", \"╨Ю╨╗╨╕╨▓╨║╨╕ ╤А╨░╨╖╤А╨╡╨╢╤М╤В╨╡ ╨┐╨╛ ╨┤╨╕╨░╨│╨╛╨╜╨░╨╗╨╕, ╨┐╨╡╤А╨╛ ╨╗╤Г╨║╨░ тАФ ╨╜╨░ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╨║╨╕. ╨У╨╛╤В╨╛╨▓╤Л╨╣ ╤В╨░╤А╤В╨░╤А ╨┐╨╡╤А╨╡╨╗╨╛╨╢╨╕╤В╨╡ ╨╜╨░ ╤Б╨╡╤А╨▓╨╕╤А╨╛╨▓╨╛╤З╨╜╤Г╤О ╤В╨░╤А╨╡╨╗╨║╤Г, ╤Б ╨┐╨╛╨╝╨╛╤Й╤М╤О ╨╝╨╡╤В╨░╨╗╨╗╨╕╤З╨╡╤Б╨║╨╛╨╣ ╤Д╨╛╤А╨╝╤Л. ╨г╨║╤А╨░╤Б╤М╤В╨╡ ╨╝╨╕╨║╤А╨╛╨╖╨╡╨╗╨╡╨╜╤М╤О, ╨╛╨╗╨╕╨▓╨║╨░╨╝╨╕, ╨║╤Г╨╜╨╢╤Г╤В╨╛╨╝, ╨╕╨║╤А╨╛╨╣ ╨╕ ╨╗╤Г╨║╨╛╨╝.\"]'),(9,'╨Ъ╤О╤Д╤В╨░','',40,126,'published','2025-02-14 15:45:04.746000','2026-06-05 09:26:39.812705',2,'[\"╨У╨╛╨▓╤П╨╢╨╕╨╣ ╤Д╨░╤А╤И ╤Б╨╝╨╡╤И╨░╨╣╤В╨╡ ╤Б ╤П╨╣╤Ж╨╛╨╝. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║╨╛╨╜╤М╤П╨║, ╤Б╨╛╨╗╤М, ╨┐╨╡╤А╨╡╤Ж, ╨┐╨░╨┐╤А╨╕╨║╤Г ╨╕ ╤Б╨╜╨╛╨▓╨░ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡.\", \"╨Ы╤Г╨║ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╝╨╡╨╗╨║╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓ ╤Д╨░╤А╤И.\", \"╨Я╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╤Е╨╛╨╗╨╛╨┤╨╜╤Г╤О ╨▓╨╛╨┤╤Г ╨▓ ╨▒╨╛╨╗╤М╤И╤Г╤О ╨║╨░╤Б╤В╤А╤О╨╗╤О ╨╜╨░ ╨┐╨╗╨╕╤В╤Г. ╨Т ╨╝╨╕╤Б╨║╨╡ ╤Б ╤Е╨╛╨╗╨╛╨┤╨╜╨╛╨╣ ╨▓╨╛╨┤╨╛╨╣ ╨┐╨╛╨╗╨╛╨▓╨╜╨╕╨║╨╛╨╝ ╤Б╤Д╨╛╤А╨╝╨╕╤А╤Г╨╣╤В╨╡ ╤И╨░╤А╨╕╨║╨╕. ╨Ю╨┐╤Г╤Б╤В╨╕╤В╨╡ ╨║╤О╤Д╤В╤Г ╨▓ ╤Е╨╛╨╗╨╛╨┤╨╜╤Г╤О ╨▓╨╛╨┤╤Г ╨╕ ╨▓╨░╤А╨╕╤В╨╡ 30 ╨╝╨╕╨╜╤Г╤В. ╨Я╨╛╤Б╨╗╨╡ ╨╖╨░╨║╨╕╨┐╨░╨╜╨╕╤П ╨▓╨╛╨┤╤Л - ╤Б╨╜╨╕╨╝╨╕╤В╨╡ ╨┐╨╡╨╜╨║╤Г.\", \"╨У╨╛╤В╨╛╨▓╤Г╤О ╨║╤О╤Д╤В╤Г ╤Б╨╡╤А╨▓╨╕╤А╤Г╨╣╤В╨╡ ╨╜╨░ ╨╗╨░╨▓╨░╤И╨╡, ╨░╤З╨░╤А╨╛╨╝ ╨╕ ╨┐╨╡╤А╤Ж╨╡╨╝ ╤Ж╨╕╤Ж╨░╨║. ╨г╨║╤А╨░╤Б╤М╤В╨╡ ╨┐╨╡╤В╤А╤Г╤И╨║╨╛╨╣ ╨╕ ╤В╨╛╨┐╨╗╨╡╨╜╤Л╨╝ ╨╝╨░╤Б╨╗╨╛╨╝.\"]'),(10,'╨ж╤Л╨┐╨╗╨╡╨╜╨╛╨║ ╨▓ ╨│╨╗╨░╨╖╤Г╤А╨╕','',90,243,'published','2025-02-14 15:45:25.336000','2026-06-05 09:26:39.820899',2,'[\"╨Ш╨╝╨▒╨╕╤А╤М ╨╛╤З╨╕╤Б╤В╨╕╤В╨╡ ╨╕ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤Б╨╛╨╗╨╛╨╝╨║╨╛╨╣, ╨░ ╨╖╨░╤В╨╡╨╝ ╨╝╨╡╨╗╨║╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝.\", \"╨Э╨░╤В╤А╨╕╤В╨╡ ╨║ ╨╕╨╝╨▒╨╕╤А╤О ╤Ж╨╡╨┤╤А╤Г ╨░╨┐╨╡╨╗╤М╤Б╨╕╨╜╨░, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╗╨╕╤Б╤В╤М╤П ╨▓╨╡╤В╨╛╤З╨║╨╕ ╤А╨╛╨╖╨╝╨░╤А╨╕╨╜╨░: ╤Ж╨╡╨╗╤Л╨╡ ╨╕ ╨╕╨╖╨╝╨╡╨╗╤М╤З╤С╨╜╨╜╤Л╨╡.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║ ╨╕╨╝╨▒╨╕╤А╤О ╨│╨╛╤А╤З╨╕╤Ж╤Г, ╨╛╨╗╨╕╨▓╨║╨╛╨▓╨╛╨╡ ╨╝╨░╤Б╨╗╨╛, ╤Б╨╛╨║ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Л ╨░╨┐╨╡╨╗╤М╤Б╨╕╨╜╨░ ╨╕ ╨╝╤С╨┤, ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡. ╨У╨╗╨░╨╖╤Г╤А╤М ╨│╨╛╤В╨╛╨▓╨░.\", \"╨ж╤Л╨┐╨╗╤С╨╜╨║╨░ ╨┐╨╛╤Б╨╛╨╗╨╕╤В╨╡ ╨╕ ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡ ╤Б╨╜╨░╤А╤Г╨╢╨╕ ╨╕ ╨▓╨╜╤Г╤В╤А╨╕.\", \"╨У╨╛╨╗╨╛╨▓╨║╨╕ ╤З╨╡╤Б╨╜╨╛╨║╨░ ╤А╨░╨╖╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Л. ╨з╨░╤Б╤В╤М ╨░╨┐╨╡╨╗╤М╤Б╨╕╨╜╨░ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨║╤А╤Г╨╢╨║╨░╨╝╨╕, ╨░ ╤З╨░╤Б╤В╤М - ╨┤╨╛╨╗╤М╨║╨░╨╝╨╕. ╨Т╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨╜╨░ ╨┤╨╜╨╛ ╨╢╨░╤А╨╛╨┐╤А╨╛╤З╨╜╨╛╨╣ ╤Д╨╛╤А╨╝╤Л ╨║╤А╤Г╨╢╨║╨╕ ╨░╨┐╨╡╨╗╤М╤Б╨╕╨╜╨░, ╨┐╨╛╨╗╨╡╨╣╤В╨╡ ╨╝╨░╤Б╨╗╨╛╨╝, ╨░ ╨┐╨╛ ╨▒╨╛╨║╨░╨╝ ╤Д╨╛╤А╨╝╤Л ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╤З╨╡╤Б╨╜╨╛╨║. ╨ж╤Л╨┐╨╗╤С╨╜╨║╨░ ╤Д╨░╤А╤И╨╕╤А╤Г╨╣╤В╨╡ ╨┤╨╛╨╗╤М╨║╨╛╨╣ ╨░╨┐╨╡╨╗╤М╤Б╨╕╨╜╨░ ╨╕ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╨╛╨╣ ╨│╨╛╨╗╨╛╨▓╨║╨╕ ╤З╨╡╤Б╨╜╨╛╨║╨░ ╨╕ ╨┐╨╛╨╗╨╛╨╢╨╕╤В╨╡ ╤Б╨▓╨╡╤А╤Е╤Г.\", \"╨Я╤А╨╛╨╝╨╛╨║╨╜╨╕╤В╨╡ ╤Ж╤Л╨┐╨╗╤С╨╜╨║╨░ ╤Б╨░╨╗╤Д╨╡╤В╨║╨╛╨╣, ╨┐╨╛╨╗╨╡╨╣╤В╨╡ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╨╛╨╣ ╨│╨╗╨░╨╖╤Г╤А╨╕ ╨╕ ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╤А╤П╨┤╨╛╨╝ ╨┤╨╛╨╗╤М╨║╨╕ ╨░╨┐╨╡╨╗╤М╤Б╨╕╨╜╨░. ╨б╨▓╨╡╤А╤Е╤Г ╨╜╨░ ╤Ж╤Л╨┐╨╗╤С╨╜╨║╨░ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╜╨╡╤Б╨║╨╛╨╗╤М╨║╨╛ ╨▓╨╡╤В╨╛╤З╨╡╨║ ╤В╨╕╨╝╤М╤П╨╜╨░ ╨╕ ╤А╨╛╨╖╨╝╨░╤А╨╕╨╜╨░.\", \"╨Э╨░╨║╤А╨╛╨╣╤В╨╡ ╤Д╨╛╤А╨╝╤Г ╤Д╨╛╨╗╤М╨│╨╛╨╣ ╨╕ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╤Ж╤Л╨┐╨╗╤С╨╜╨║╨░ ╨╖╨░╨┐╨╡╨║╨░╤В╤М╤Б╤П ╨╜╨░ 30 ╨╝╨╕╨╜╤Г╤В ╨┐╤А╨╕ ╤В╨╡╨╝╨┐╨╡╤А╨░╤В╤Г╤А╨╡ 170 ╨│╤А╨░╨┤╤Г╤Б╨╛╨▓. ╨Ч╨░╤В╨╡╨╝ ╤Б╨╜╨╕╨╝╨╕╤В╨╡ ╤Д╨╛╨╗╤М╨│╤Г, ╨┐╨╛╨╗╨╡╨╣╤В╨╡ ╨╛╤Б╤В╨░╨▓╤И╨╡╨╣╤Б╤П ╨│╨╗╨░╨╖╤Г╤А╤М╤О, ╨┐╨╛╤Б╤Л╨┐╤М╤В╨╡ ╨║╨╡╨┤╤А╨╛╨▓╤Л╨╝╨╕ ╨╛╤А╨╡╤И╨║╨░╨╝╨╕ ╨╕ ╨┐╤А╨╛╨┤╨╛╨╗╨╢╨░╨╣╤В╨╡ ╨╖╨░╨┐╨╡╨║╨░╤В╤М ╤Ж╤Л╨┐╨╗╤С╨╜╨║╨░ ╨╡╤Й╤С 30 ╨╝╨╕╨╜╤Г╤В. ╨Я╨╡╤А╨╡╨╛╨┤╨╕╤З╨╡╤Б╨║╨╕ ╨┐╨╛╨╗╨╕╨▓╨░╨╣╤В╨╡ ╤Ж╤Л╨┐╨╗╤С╨╜╨║╨░ ╤Б╨╛╨║╨╛╨╝ ╨╕╨╖ ╤Д╨╛╤А╨╝╤Л.\", \"╨б ╨│╨╛╤В╨╛╨▓╨╛╨│╨╛ ╤Ж╤Л╨┐╨╗╤С╨╜╨║╨░ ╤Б╨╜╨╕╨╝╨╕╤В╨╡ ╤В╨╕╨╝╤М╤П╨╜ ╨╕ ╤А╨╛╨╖╨╝╨░╤А╨╕╨╜, ╨┐╨╛╨╗╨╡╨╣╤В╨╡ ╤Б╨╛╨║╨╛╨╝ ╨╕╨╖ ╤Д╨╛╤А╨╝╤Л, ╨┐╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨╖╨░╨┐╨╡╤З╨╡╨╜╨╜╤Л╨╝ ╤З╨╡╤Б╨╜╨╛╨║╨╛╨╝ ╨╕ ╨░╨┐╨╡╨╗╤М╤Б╨╕╨╜╨╛╨╝. ╨г╨║╤А╨░╤Б╤М╤В╨╡ ╨╖╨╡╨╗╨╡╨╜╤М╤О ╤А╨╛╨╖╨╝╨░╤А╨╕╨╜╨░ ╨╕ ╤В╨╕╨╝╤М╤П╨╜╨░.\"]'),(11,'╨Ц╤О╨╗╤М╨╡╨╜ ╤Б ╨║╤Г╤А╨╕╤Ж╨╡╨╣ ╨╕ ╨│╤А╨╕╨▒╨░╨╝╨╕','',45,156,'published','2025-02-14 15:45:46.304000','2026-06-05 09:26:39.829504',2,'[\"╨и╨░╨╝╨┐╨╕╨╜╤М╨╛╨╜╤Л ╨┐╨╛╤З╨╕╤Б╤В╨╕╤В╨╡, ╨┐╨╛╤А╤Г╨▒╨╕╤В╨╡ ╨╝╨╡╨╗╨║╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝.\", \"╨Я╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║ ╤Б ╨▓╨╛╨┤╨╛╨╣ ╨╜╨░ ╨┐╨╗╨╕╤В╤Г, ╨▓╤Б╨║╨╕╨┐╤П╤В╨╕╤В╨╡ ╨▓╨╛╨┤╤Г. ╨Т ╨║╨╕╨┐╤П╤Й╤Г╤О ╨▓╨╛╨┤╤Г ╨╛╨┐╤Г╤Б╤В╨╕╤В╨╡ ╨║╤Г╤А╨╕╨╜╨╛╨╡ ╤Д╨╕╨╗╨╡, ╨▓╨░╤А╨╕╤В╨╡ 4 ╨╝╨╕╨╜╤Г╤В╤Л.\", \"╨б╤Г╤Е╨╕╨╡ ╨│╤А╨╕╨▒╤Л ╨┐╨╛╤А╤Г╨▒╨╕╤В╨╡ ╨▓ ╨║╤А╨╛╤И╨║╤Г.\", \"╨а╨╡╨┐╤З╨░╤В╤Л╨╣ ╨╗╤Г╨║ ╨╕ ╤З╨╡╤Б╨╜╨╛╨║ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╝╨╡╨╗╨║╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝.\", \"╨д╨╕╨╗╨╡ ╨┤╨╛╤Б╤В╨░╨╜╤М╤В╨╡ ╨╕╨╖ ╨║╨╕╨┐╤П╤В╨║╨░, ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤Б╨╛╨╗╨╛╨╝╨║╨╛╨╣, ╨░ ╨╖╨░╤В╨╡╨╝ ╨╝╨╡╨╗╨║╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝.\", \"╨б╤Л╤А ╨╜╨░╤В╤А╨╕╤В╨╡ ╨╜╨░ ╨╝╨╡╨╗╨║╨╛╨╣ ╤В╤С╤А╨║╨╡.\", \"╨Т ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║╨╡ ╨┐╤А╨╛╨│╤А╨╡╨╣╤В╨╡ ╨╝╤Г╨║╤Г ╨╕ ╤Б╤Г╤И╨╡╨╜╤Л╨╡ ╨│╤А╨╕╨▒╤Л, ╨▓╨╗╨╡╨╣╤В╨╡ ╤В╨╛╨╜╨║╨╛╨╣ ╤Б╤В╤А╤Г╨╣╨║╨╛╨╣ ╤Б╨╗╨╕╨▓╨║╨╕ ╨╕, ╨┐╨╛╤Б╤В╨╛╤П╨╜╨╜╨╛ ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤П, ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╨╝╨░╤Б╤Б╤Г ╨┤╨╛ ╨╖╨░╨│╤Г╤Б╤В╨╡╨╜╨╕╤П. ╨б╨╜╨╕╨╝╨╕╤В╨╡ ╤Б ╨╛╨│╨╜╤П.\", \"╨Э╨░ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╤А╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛, ╨╜╨░ ╨╜╨╡╨▒╨╛╨╗╤М╤И╨╛╨╝ ╨╛╨│╨╜╨╡ ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╨╗╤Г╨║ ╨┤╨╛ ╨┐╤А╨╛╨╖╤А╨░╤З╨╜╨╛╤Б╤В╨╕. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║ ╨╗╤Г╨║╤Г ╤И╨░╨╝╨┐╨╕╨╜╤М╨╛╨╜╤Л ╨╕ ╤З╨╡╤Б╨╜╨╛╨║, ╤В╨╛╨╝╨╕╤В╨╡ ╨▓╤Б╨╡ ╨╕╨╜╨│╤А╨╡╨┤╨╕╨╡╨╜╤В╤Л, ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤П. ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡. ╨в╨╛╨╝╨╕╤В╨╡ ╨╡╤Й╤С 4 ╨╝╨╕╨╜╤Г╤В╤Л, ╨┤╨╛ ╨┐╨╛╨╗╨╜╨╛╨│╨╛ ╨▓╤Л╨┐╨░╤А╨╕╨▓╨░╨╜╨╕╤П ╨╢╨╕╨┤╨║╨╛╤Б╤В╨╕ ╨╕╨╖ ╨│╤А╨╕╨▒╨╛╨▓.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║╤Г╤А╨╕╤Ж╤Г ╨║ ╨│╤А╨╕╨▒╨░╨╝ ╨╕ ╨╗╤Г╨║╤Г, ╤В╨╛╨╝╨╕╤В╨╡ ╨┐╨░╤А╤Г ╨╝╨╕╨╜╤Г╤В.\", \"╨б╨╛╤Г╤Б ╨┐╨╛╤Б╨╛╨╗╨╕╤В╨╡, ╤Б╨╛╨╡╨┤╨╕╨╜╨╕╤В╨╡ ╤Б ╨║╤Г╤А╨╕╤Ж╨╡╨╣ ╨╕ ╨│╤А╨╕╨▒╨░╨╝╨╕. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Г ╤Б╤Л╤А╨░ ╨╕ ╤В╤Й╨░╤В╨╡╨╗╤М╨╜╨╛ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡.\", \"╨Т ╨║╨╛╨║╨╛╤В╨╜╨╕╤Ж╤Л ╤А╨░╨╖╨╗╨╛╨╢╨╕╤В╨╡ ╨╢╤О╨╗╤М╨╡╨╜. ╨Я╨╛╤Б╤Л╨┐╤М╤В╨╡ ╤Б╨▓╨╡╤А╤Е╤Г ╤Б╤Л╤А╨╛╨╝ ╨╕ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨▓ ╤А╨░╨╖╨╛╨│╤А╨╡╤В╤Г╤О ╨┤╨╛ 180 ╨│╤А╨░╨┤╤Г╤Б╨╛╨▓ ╨┤╤Г╤Е╨╛╨▓╨║╤Г ╨╜╨░ 15 ╨╝╨╕╨╜╤Г╤В. ╨У╨╛╤В╨╛╨▓╤Л╨╣ ╨╢╤О╨╗╤М╨╡╨╜ ╨┐╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨│╨╛╤А╤П╤З╨╕╨╝.\"]'),(12,'╨ж╨╡╨╖╨░╤А╤М ╨║╨╗╨░╤Б╤Б╨╕╤З╨╡╤Б╨║╨╕╨╣','',20,176,'published','2025-02-14 15:46:11.198000','2026-06-05 09:26:39.837752',2,'[\"╨Ф╨╗╤П ╨┐╤А╨╕╨│╨╛╤В╨╛╨▓╨╗╨╡╨╜╨╕╤П ╤Б╨╛╤Г╤Б╨░ ╤Б╨╛╨╡╨┤╨╕╨╜╨╕╤В╨╡ ╨▓ ╤З╨░╤И╨╡ ╨╝╨╕╨║╤Б╨╡╤А╨░/╨▒╨╗╨╡╨╜╨┤╨╡╤А╨░ ╨▓╤Б╨╡ ╨╕╨╜╨│╤А╨╡╨┤╨╕╨╡╨╜╤В╤Л ╨┤╨╗╤П ╤Б╨╛╤Г╤Б╨░ ╨╕ ╨╕╨╖╨╝╨╡╨╗╤М╤З╨╕╤В╨╡ ╨┤╨╛ ╨╛╨┤╨╜╨╛╤А╨╛╨┤╨╜╨╛╨│╨╛ ╤Б╨╛╤Г╤Б╨░.\", \"╨б╨░╨╗╨░╤В ╤А╨░╨╖╨╛╨▒╨╡╤А╨╕╤В╨╡ ╨╜╨░ ╨╗╨╕╤Б╤В╤М╤П ╨╕ ╨┐╤А╨╛╨╝╨╛╨╣╤В╨╡, ╨╛╨▒╤Б╤Г╤И╨╕╤В╨╡, ╨░ ╨╖╨░╤В╨╡╨╝ ╨╜╨░╤А╨▓╨╕╤В╨╡ ╨╕╨╗╨╕ ╨╕╨╖╨╝╨╡╨╗╤М╤З╨╕╤В╨╡ ╨╜╨╛╨╢╨╛╨╝ ╨╜╨░ ╤З╨░╤Б╤В╨╕ ╤А╨░╨╖╨╝╨╡╤А╨╛╨╝ 5 * 5 ╤Б╨╝.\", \"╨Ъ╤Г╤А╨╕╨╜╨╛╨╡ ╤Д╨╕╨╗╨╡ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╝╨╡╨┤╨░╨╗╤М╨╛╨╜╨░╨╝╨╕.\", \"╨Ъ╤Г╤А╨╕╨╜╨╛╨╡ ╤Д╨╕╨╗╨╡ ╨┐╨╛╤Б╨╛╨╗╨╕╤В╨╡ ╨╕ ╨╛╨▒╨╢╨░╤А╤М╤В╨╡ ╤Б ╨▓╨╡╤В╨║╨╛╨╣ ╤В╨╕╨╝╤М╤П╨╜╨░ ╨╜╨░ ╤А╨░╨╖╨╛╨│╤А╨╡╤В╨╛╨╣ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╨┤╨╛ ╨│╨╛╤В╨╛╨▓╨╜╨╛╤Б╤В╨╕.\", \"╨Я╨░╤А╨╝╨╡╨╖╨░╨╜ ╨╜╨░╤В╤А╨╕╤В╨╡ ╨╜╨░ ╤В╨╡╤А╨║╨╡ ╨╕╨╗╨╕ ╨╛╨▓╨╛╤Й╨╡╤З╨╕╤Б╤В╨║╨╛╨╣ ╤Б╨╗╨░╨╣╤Б╨╛╨╝, ╨┐╨╗╨░╤Б╤В╨╕╨╜╨║╨░╨╝╨╕. ╨Т ╨┐╨╛╨┤╨│╨╛╤В╨╛╨▓╨╗╨╡╨╜╨╜╤Л╨╡ ╨╗╨╕╤Б╤В╤М╤П ╤Б╨░╨╗╨░╤В╨░ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤Б╨╛╤Г╤Б ╨╕ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡, ╤З╤В╨╛╨▒╤Л ╤Б╨╛╤Г╤Б ╨▒╤Л╨╗ ╤А╨░╤Б╨┐╤А╨╡╨┤╨╡╨╗╨╡╨╜ ╤А╨╛╨▓╨╜╨╛, ╨┐╤А╨╕ ╤Н╤В╨╛╨╝ ╨╜╨╡ ╤Б╨╝╨╕╨╜╨░╤П ╨╗╨╕╤Б╤В╤М╤П ╤Б╨░╨╗╨░╤В╨░.\", \"╨Я╨╛╤Б╨╗╨╡ ╤Б╨░╨╗╨░╤В ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨▓ ╤В╨░╤А╨╡╨╗╨║╤Г, ╨┐╨╛╨▓╨╡╤А╤Е ╨╗╨╕╤Б╤В╤М╨╡╨▓ ╨┐╨╛╨╛╤З╨╡╤А╤С╨┤╨╜╨╛ ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨║╤Г╤А╨╕╨╜╨╛╨╡ ╤Д╨╕╨╗╨╡ ╨╕ ╤Б╤Г╤Е╨░╤А╨╕╨║╨╕, ╤Б╨▓╨╡╤А╤Е╤Г ╨┐╨╛╤Б╤Л╨┐╤М╤В╨╡ ╤Б╤Л╤А╨╛╨╝. ╨Я╨╛ ╨╢╨╡╨╗╨░╨╜╨╕╤О ╨┐╨╛╤Б╤Л╨┐╤М╤В╨╡ ╤З╨╡╤А╨╜╤Л╨╝ ╨┐╨╡╤А╤Ж╨╡╨╝. ╨Я╤А╨╕╨╝╨╡╤З╨░╨╜╨╕╨╡: ╨┤╨╗╤П ╨┐╤А╨╕╨│╨╛╤В╨╛╨▓╨╗╨╡╨╜╨╕╤П ╨│╤А╨╡╨╜╨╛╨║ ╤Е╨╗╨╡╨▒ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤В╨╛╨╜╨║╨╕╨╝╨╕ ╨┐╨╗╨░╤Б╤В╨╕╨╜╨║╨░╨╝╨╕ 2-3 ╨╝╨╝ ╨╕ ╨┐╨╛╨┤╤Б╤Г╤И╨╕╤В╨╡ ╨▓ ╨┤╤Г╤Е╨╛╨▓╨║╨╡ ╨┤╨╛ ╨╖╨╛╨╗╨╛╤В╨╕╤Б╤В╨╛╨│╨╛ ╤Ж╨▓╨╡╤В╨░, ╨┐╤А╨╕ ╤В╨╡╨╝╨┐╨╡╤А╨░╤В╤Г╤А╨╡ 180 ╨│╤А╨░╨┤╤Г╤Б╨╛╨▓.\"]'),(13,'C╤Л╤А╨╜╨╕╨║╨╕','',60,220,'published','2025-02-14 15:46:43.227000','2026-06-05 09:26:39.845697',3,'[\"╨Ъ╨╗╤Г╨▒╨╜╨╕╨║╤Г ╨╜╨░╤Б╨░╨┤╨╕╤В╨╡ ╨╜╨░ ╤И╨┐╨░╨╢╨║╨╕, ╤Б╨╛╨▒╨╡╤А╨╕╤В╨╡ ╨▓ ╨▒╤Г╨║╨╡╤В ╤Б ╨╝╤П╤В╨╛╨╣ ╨╕ ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╤Б╨░╤Е╨░╤А╨╜╨╛╨╣ ╨┐╤Г╨┤╤А╨╛╨╣.\", \"╨з╨╡╤А╨╡╨╖ ╤Б╨╕╤В╨╛ ╨┐╤А╨╛╤В╤А╨╕╤В╨╡ ╤В╨▓╨╛╤А╨╛╨│ (╤А╨╡╨║╨╛╨╝╨╡╨╜╨┤╤Г╨╡╤В╤Б╤П ╨╕╤Б╨┐╨╛╨╗╤М╨╖╨╛╨▓╨░╤В╤М ╤В╨▓╨╛╤А╨╛╨│ ╨╢╨╕╤А╨╜╨╛╤Б╤В╤М╤О 9%), ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ 50╨│ ╤Б╨░╤Е╨░╤А╨░, 10╨│ ╨▓╨░╨╜╨╕╨╗╨╕╨╜╨░, ╨╝╤Г╨║╤Г ╨╕ ╨╢╨╡╨╗╤В╨╛╨║ ╨╛╨┤╨╜╨╛╨│╨╛ ╤П╨╣╤Ж╨░.\", \"╨б╨┤╨╡╨╗╨░╨╣╤В╨╡ ╨┐╨╛╨┤╨┐╤Л╨╗ ╨╕╨╖ ╨╝╤Г╨║╨╕. ╨б╨╝╨░╨╢╤М╤В╨╡ ╤А╤Г╨║╨╕ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╤Л╨╝ ╨╝╨░╤Б╨╗╨╛╨╝, ╨▓╨╛╨╖╤М╨╝╨╕╤В╨╡ ╨╜╨╡╨▒╨╛╨╗╤М╤И╨╛╨╡ ╨║╨╛╨╗╨╕╤З╨╡╤Б╤В╨▓╨╛ ╤В╨▓╨╛╤А╨╛╨╢╨╜╨╛╨╣ ╨╝╨░╤Б╤Б╤Л ╨╕ ╤Б╤Д╨╛╤А╨╝╨╕╤А╤Г╨╣╤В╨╡ ╤Б╤Л╤А╨╜╨╕╨║╨╕ (╨┤╨╗╤П ╨╕╨┤╨╡╨░╨╗╤М╨╜╨╛╨╣ ╤Д╨╛╤А╨╝╤Л ╨╕╤Б╨┐╨╛╨╗╤М╨╖╤Г╨╣╤В╨╡ ╨╝╨╡╤В╨░╨╗╨╗╨╕╤З╨╡╤Б╨║╨╛╨╡ ╨║╨╛╨╗╤М╤Ж╨╛).\", \"╨Э╨░ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╨╜╨░╨│╤А╨╡╨╣╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╕ ╤Б╨╗╨╕╨▓╨╛╤З╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨░. ╨Ю╨▒╨╢╨░╤А╤М╤В╨╡ ╤Б╤Л╤А╨╜╨╕╨║╨╕ ╨┤╨╛ ╨╖╨╛╨╗╨╛╤В╨╕╤Б╤В╨╛╤Б╤В╨╕.\", \"╨Т╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╤Б╤Л╤А╨╜╨╕╨║╨╕ ╨▓ ╨╢╨░╤А╨╛╨┐╤А╨╛╤З╨╜╤Г╤О ╤Д╨╛╤А╨╝╤Г ╨╕ ╨╖╨░╨┐╨╡╨║╨░╨╣╤В╨╡ ╨▓ ╨┤╤Г╤Е╨╛╨▓╨║╨╡, ╤А╨░╨╖╨╛╨│╤А╨╡╤В╨╛╨╣ ╨┤╨╛ 170 ╨│╤А╨░╨┤╤Г╤Б╨╛╨▓, 10 ╨╝╨╕╨╜╤Г╤В.\", \"╨б╨▓╨░╤А╨╕╤В╨╡ ╨║╨░╨║╨░╨╛. ╨Т ╤В╤Г╤А╨║╨╡ ╤Б╨╝╨╡╤И╨░╨╣╤В╨╡ ╨║╨░╨║╨░╨╛, ╤Б╨░╤Е╨░╤А, ╨▓╨░╨╜╨╕╨╗╨╕╨╜ ╨╕ ╨╝╨╛╨╗╨╛╨║╨╛. ╨е╨╛╤А╨╛╤И╨╛ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╕ ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╨┤╨╛ ╨╗╤С╨│╨║╨╛╨│╨╛ ╨║╨╕╨┐╨╡╨╜╨╕╤П.\", \"╨Ъ╨░╨║╨░╨╛ ╨┐╨╡╤А╨╡╨╗╨╡╨╣╤В╨╡ ╨▓ ╨║╤А╨░╤Б╨╕╨▓╤Г╤О ╨║╤А╤Г╨╢╨║╤Г, ╤Б╨▓╨╡╤А╤Е╤Г ╨╜╨░ ╨║╨░╨║╨░╨╛ ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨╝╨░╤А╤И╨╝╨╡╨╗╨╗╨╛╤Г. ╨Ю╨▒╨╛╨╢╨│╨╕╤В╨╡ ╨╖╨╡╤Д╨╕╤А ╨│╨╛╤А╨╡╨╗╨║╨╛╨╣.\", \"╨Э╨░ ╤Б╨╡╤А╨▓╨╕╤А╨╛╨▓╨╛╤З╨╜╤Г╤О ╤В╨░╤А╨╡╨╗╨║╤Г ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╤Б╤Л╤А╨╜╨╕╨║╨╕ ╨╕ ╤Б╨╝╨╡╤В╨░╨╜╤Г (╤А╨╡╨║╨╛╨╝╨╡╨╜╨┤╤Г╨╡╤В╤Б╤П ╨╕╤Б╨┐╨╛╨╗╤М╨╖╨╛╨▓╨░╤В╤М ╤Б╨╝╨╡╤В╨░╨╜╤Г ╨╢╨╕╤А╨╜╨╛╤Б╤В╤М╤О 25-30%). ╨г╨║╤А╨░╤Б╤М╤В╨╡ ╤Б╨░╤Е╨░╤А╨╜╨╛╨╣ ╨┐╤Г╨┤╤А╨╛╨╣ ╨╕ ╨▓╨╡╤В╨╛╤З╨║╨╛╨╣ ╨╝╤П╤В╤Л.\", \"╨Я╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨║╨░╨║╨░╨╛, ╤Б╤Л╤А╨╜╨╕╨║╨╕, ╨║╨╗╤Г╨▒╨╜╨╕╤З╨╜╤Л╨╣ ╨▒╤Г╨║╨╡╤В ╨╕ ╨┐╨╛╨╖╨┤╤А╨░╨▓╨╗╤П╨╣╤В╨╡ ╨╗╤О╨▒╨╕╨╝╤Г╤О.\"]'),(14,'╨Я╨╡╤З╨╡╨╜╤М╨║╨╕-╤Б╨╡╤А╨┤╨╡╤З╨║╨╕','',30,388,'published','2025-02-14 15:49:56.795000','2026-06-05 09:26:39.854997',3,'[\"╨Т ╨╝╨╕╤Б╨║╨╡ ╤Б╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╝╨╕╨║╤Б╨╡╤А╨╛╨╝ ╨╝╤П╨│╨║╨╛╨╡ ╤Б╨╗╨╕╨▓╨╛╤З╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛, ╤Б╨░╤Е╨░╤А╨╜╤Г╤О ╨┐╤Г╨┤╤А╤Г.\", \"╨Т╨▒╨╡╨╣╤В╨╡ ╨╛╨┤╨╜╨╛ ╤П╨╣╤Ж╨╛ ╨╕ ╤Б╨╜╨╛╨▓╨░ ╤Б╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╝╨╕╨║╤Б╨╡╤А╨╛╨╝.\", \"╨Я╤А╨╛╤Б╨╡╨╣╤В╨╡ ╨╝╤Г╨║╤Г ╨╕ ╨║╤А╨░╤Е╨╝╨░╨╗ ╨║ ╨╝╨░╤Б╨╗╤Г ╨╕ ╤П╨╣╤Ж╤Г.\", \"╨Т╤Л╨╝╨╡╤И╨░╨╣╤В╨╡ ╤В╨╡╤Б╤В╨╛ ╨▓ ╨╝╨╕╤Б╨║╨╡. ╨Я╤А╨╕ ╨╜╨╡╨╛╨▒╤Е╨╛╨┤╨╕╨╝╨╛╤Б╤В╨╕ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╡╤Й╨╡ ╨╝╤Г╨║╨╕.\", \"╨б╨┤╨╡╨╗╨░╨╣╤В╨╡ ╨╜╨░ ╤Б╤В╨╛╨╗╨╡ ╨┐╨╛╨┤╨┐╤Л╨╗ ╨╕╨╖ ╨╝╤Г╨║╨╕ ╨╕ ╤А╨░╤Б╨║╨░╤В╨░╨╣╤В╨╡ ╤В╨╡╤Б╤В╨╛ ╨▓ ╤В╨╛╨╜╨║╨╕╨╣ ╨┐╨╗╨░╤Б╤В.\", \"╨Т╤Л╤А╨╡╨╢╤М╤В╨╡ ╨╝╨╡╤В╨░╨╗╨╕╤З╨╡╤Б╨║╨╛╨╣ ╤Д╨╛╤А╨╝╨╛╨╣ ╤Б╨╡╤А╨┤╨╡╤З╨║╨╕ ╨╕ ╤Г╨┤╨░╨╗╨╕╤В╨╡ ╨╗╨╕╤И╨╜╨╡╨╡ ╤В╨╡╤Б╤В╨╛.\", \"╨Ч╨░╤Б╤В╨╡╨╗╨╕╤В╨╡ ╨┐╨╡╤А╨│╨░╨╝╨╡╨╜╤В╨╛╨╝ ╨┐╤А╨╛╤В╨╕╨▓╨╡╨╜╤М. ╨Т╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╤Б╨╡╤А╨┤╨╡╤З╨║╨╕ ╨╕╨╖ ╤В╨╡╤Б╤В╨░.\", \"╨Ч╨░╨┐╨╛╨╗╨╜╨╕╤В╨╡ ╨┐╤Г╤Б╤В╨╛╨╡ ╤Б╨╡╤А╨┤╨╡╤З╨║╨╛ ╨┤╨╢╨╡╨╝╨╛╨╝. ╨Т╤Л╨┐╨╡╨║╨░╨╣╤В╨╡ ╨┐╨╡╤З╨╡╨╜╤М╤П 12 ╨╝╨╕╨╜╤Г╤В ╨▓ ╤А╨░╨╖╨╛╨│╤А╨╡╤В╨╛╨╣ ╨┤╨╛ 180 ╨│╤А╨░╨┤╤Г╤Б╨╛╨▓ ╨┤╤Г╤Е╨╛╨▓╨║╨╡.\", \"╨У╨╛╤В╨╛╨▓╨╛╨╡ ╨┐╨╡╤З╨╡╨╜╤М╨╡ ╤Б╨╗╨╡╨│╨║╨░ ╨╛╤Б╤В╤Г╨┤╨╕╤В╨╡ ╨╕ ╤Г╨│╨╛╤Й╨░╨╣╤В╨╡ ╨╗╤О╨▒╨╕╨╝╤Л╤Е.\"]'),(15,'╨Я╨░╨╜╨╜╨░ ╨Ъ╨╛╤В╤В╨░','',90,277,'published','2025-02-14 15:50:49.135000','2026-06-05 09:26:39.862786',2,'[\"╨б╤В╤А╤Г╤З╨╛╨║ ╨▓╨░╨╜╨╕╨╗╨╕ ╤А╨░╨╖╤А╨╡╨╢╤М╤В╨╡ ╨▓╨┤╨╛╨╗╤М.\", \"╨Т ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║ ╨╜╨░╨╗╨╡╨╣╤В╨╡ ╤Б╨╗╨╕╨▓╨║╨╕ (╤А╨╡╨║╨╛╨╝╨╡╨╜╨┤╤Г╨╡╤В╤Б╤П ╨╕╤Б╨┐╨╛╨╗╤М╨╖╨╛╨▓╨░╤В╤М ╤Б╨╗╨╕╨▓╨║╨╕ ╨╢╨╕╤А╨╜╨╛╤Б╤В╤М╤О 33%) ╨╕ ╨╝╨╛╨╗╨╛╨║╨╛, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓╨░╨╜╨╕╨╗╤М ╨╕ ╤Б╨░╤Е╨░╤А. ╨Я╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╕ ╨┐╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╜╨░ ╨╜╨╡╨▒╨╛╨╗╤М╤И╨╛╨╣ ╨╛╨│╨╛╨╜╤М.\", \"╨Ц╨╡╨╗╨░╤В╨╕╨╜ ╨╖╨░╨╝╨╛╤З╨╕╤В╨╡ ╤Е╨╛╨╗╨╛╨┤╨╜╨╛╨╣ ╨▓╨╛╨┤╨╛╨╣ ╨╕ ╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╜╨░╨▒╤Г╤Е╨░╤В╤М 15 ╨╝╨╕╨╜╤Г╤В.\", \"╨Э╨░╤А╨╡╨╢╤М╤В╨╡ ╨║╨╗╤Г╨▒╨╜╨╕╨║╤Г ╨╜╨╡╨▒╨╛╨╗╤М╤И╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝. ╨У╨╛╨╗╤Г╨▒╨╕╨║╤Г ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╨║╨╕. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║ ╤П╨│╨╛╨┤╨░╨╝ ╤Б╨░╤Е╨░╤А╨╜╤Г╤О ╨┐╤Г╨┤╤А╤Г 5╨│ ╨╕ ╨┐╨░╤А╤Г ╨╗╨╕╤Б╤В╨╛╤З╨║╨╛╨▓ ╨╝╤П╤В╤Л, ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡.\", \"╨Ю╤В╨╛╨╢╨╝╨╕╤В╨╡ ╨╢╨╡╨╗╨░╤В╨╕╨╜ ╨╛╤В ╨╗╨╕╤И╨╜╨╡╨╣ ╨▓╨╗╨░╨│╨╕, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓ ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║ ╨║ ╨╝╨╛╨╗╨╛╨║╤Г ╨╕ ╤Б╨╗╨╕╨▓╨║╨░╨╝, ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡ ╨┤╨╛ ╨┐╨╛╨╗╨╜╨╛╨│╨╛ ╤А╨░╤Б╤В╨▓╨╛╤А╨╡╨╜╨╕╤П ╨╢╨╡╨╗╨░╤В╨╕╨╜╨░ ╨╕ ╤Б╨╜╨╕╨╝╨╕╤В╨╡ ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║ ╤Б ╨╛╨│╨╜╤П.\", \"╨г╨▒╨╡╤А╨╕╤В╨╡ ╤Б╤В╨╡╨▒╨╗╨╕ ╨▓╨░╨╜╨╕╨╗╨╕. ╨а╨░╨╖╨╗╨╡╨╣╤В╨╡ ╨╝╨╛╨╗╨╛╤З╨╜╤Г╤О ╤Б╨╝╨╡╤Б╤М ╨┐╨╛ ╤Д╨╛╤А╨╝╨╛╤З╨║╨░╨╝ ╨╕ ╤Г╨▒╨╡╤А╨╕╤В╨╡ ╨▓ ╤Е╨╛╨╗╨╛╨┤╨╕╨╗╤М╨╜╨╕╨║ ╨┤╨╛ ╨┐╨╛╨╗╨╜╨╛╨│╨╛ ╨╖╨░╤Б╤В╤Л╨▓╨░╨╜╨╕╤П.\", \"╨Э╨░╨│╤А╨╡╨╣╤В╨╡ ╤Д╨╛╤А╨╝╨╛╤З╨║╤Г ╨│╨╛╤А╨╡╨╗╨║╨╛╨╣, ╨╕╨╖╨▓╨╗╨╡╨║╨╕╤В╨╡ ╨┐╨░╨╜╨╜╨░-╨║╨╛╤В╤В╤Г. ╨г╨║╤А╨░╤Б╤М╤В╨╡ ╤П╨│╨╛╨┤╨░╨╝╨╕, ╤Б╨░╤Е╨░╤А╨╜╨╛╨╣ ╨┐╤Г╨┤╤А╨╛╨╣ ╨╕ ╨╗╨╕╤Б╤В╨╕╨║╨╛╨╝ ╨╝╤П╤В╤Л.\"]'),(16,'╨б╤В╨╡╨╣╨║ ╨╕╨╖ ╤В╤Г╨╜╤Ж╨░ ╤Б ╨░╨▓╨╛╨║╨░╨┤╨╛','',15,127,'published','2025-02-14 15:51:15.855000','2026-06-05 09:26:39.869592',2,'[\"╨в╨╛╨╝╨░╤В╤Л ╤З╨╡╤А╤А╨╕ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╨║╨╕. ╨б╨╜╨╕╨╝╨╕╤В╨╡ ╤Ж╨╡╨┤╤А╤Г ╤Б ╨╗╨░╨╣╨╝╨░. ╨Ш╨╖ ╨╗╨░╨╣╨╝╨░ ╨▓╤Л╨┤╨░╨▓╨╕╤В╨╡ ╤Б╨╛╨║ ╨▓ ╨┤╨▓╨╡ ╤А╨░╨╖╨╜╤Л╨╡ ╨╝╨╕╤Б╨║╨╕.\", \"╨Р╨▓╨╛╨║╨░╨┤╨╛ ╤А╨░╨╖╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╤З╨╡╤В╨▓╨╡╤А╤В╨╕╨╜╨║╨╕, ╤Г╨┤╨░╨╗╨╕╤В╨╡ ╨║╨╛╤Б╤В╨╛╤З╨║╤Г, ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤Б╤А╨╡╨┤╨╜╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝ ╨╕ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨▓ ╨╛╨┤╨╜╤Г ╨╕╨╖ ╨╝╨╕╤Б╨╛╨║ ╤Б ╤Б╨╛╨║╨╛╨╝ ╨╗╨░╨╣╨╝╨░.\", \"╨Ф╨╗╤П ╨╖╨░╨┐╤А╨░╨▓╨║╨╕ ╤Б╨╝╨╡╤И╨░╨╣╤В╨╡: ╤Б╨╛╨║ ╨╗╨░╨╣╨╝╨░, ╨╝╤С╨┤, ╤Ж╨╡╨┤╤А╤Г ╨╗╨░╨╣╨╝╨░, ╨║╤Г╨╜╨╢╤Г╤В╨╜╨╛╨╡ ╨╕ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛. ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡, ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡.\", \"╨Ы╨╕╤Б╤В╤М╤П ╨╝╤П╤В╤Л ╨╝╨╡╨╗╨║╨╛ ╨╜╨░╤А╤Г╨▒╨╕╤В╨╡ ╨╕ ╨┤╨╛╨▒╨░╨▓╨╕╤В╨╡ ╨║ ╤Б╨╛╤Г╤Б╤Г.\", \"╨б╨░╨╗╨░╤В ╨░╨╣╤Б╨▒╨╡╤А╨│ ╨╜╨░╤А╨▓╨╕╤В╨╡ ╤А╤Г╨║╨░╨╝╨╕ ╨▓ ╨╝╨╕╤Б╨║╤Г, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤В╨╛╨╝╨░╤В╤Л ╤З╨╡╤А╤А╨╕, ╨░╨▓╨╛╨║╨░╨┤╨╛, ╨┐╨╛╤Б╨╛╨╗╨╕╤В╨╡, ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡, ╨▓╨╗╨╡╨╣╤В╨╡ ╨╖╨░╨┐╤А╨░╨▓╨║╤Г, ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡.\"]'),(17,'╨н╨║╨╗╨╡╤А╤Л','',60,356,'published','2025-02-14 15:52:00.824000','2026-06-05 09:26:39.875491',3,'[\"╨Т ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║╨╡ ╤Б╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╝╨╛╨╗╨╛╨║╨╛, ╨▓╨╛╨┤╤Г, ╤Б╨░╤Е╨░╤А, ╤Б╨╛╨╗╤М, ╤Б╨╗╨╕╨▓╨╛╤З╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛.\", \"╨Э╨░╨│╤А╨╡╨╣╤В╨╡, ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╤Б╨╝╨╡╤Б╤М ╨┤╨╛ ╨▒╤Г╤А╨╜╨╛╨│╨╛ ╨║╨╕╨┐╨╡╨╜╨╕╤П ╨╕ ╨▒╤Л╤Б╤В╤А╨╛ ╨▓╤Б╤Л╨┐╤М╤В╨╡ ╨▓╤Б╤О ╨╝╤Г╨║╤Г ╨╕ ╤В╤Й╨░╤В╨╡╨╗╤М╨╜╨╛ ╤А╨░╨╖╨╝╨╡╤И╨╕╨▓╨░╨╣╤В╨╡ ╨╗╨╛╨┐╨░╤В╨║╨╛╨╣ 3 ╨╝╨╕╨╜╤Г╤В╤Л.\", \"╨Я╨╡╤А╨╡╨╗╨╛╨╢╨╕╤В╨╡ ╤В╨╡╤Б╤В╨╛ ╨▓ ╨╝╨╕╤Б╨║╤Г ╨╕ ╨┤╨░╨╣╤В╨╡ ╨╜╨╡╨╝╨╜╨╛╨│╨╛ ╨╛╤Б╤В╤Л╤В╤М.\", \"╨Т╨▓╨╛╨┤╨╕╤В╨╡ ╤П╨╣╤Ж╨░ ╨▓ ╤В╨╡╤Б╤В╨╛ ╨┐╨╛ ╨╛╨┤╨╜╨╛╨╝╤Г, ╤В╤Й╨░╤В╨╡╨╗╤М╨╜╨╛ ╤А╨░╨╖╨╝╨╡╤И╨╕╨▓╨░╤П ╨┐╨╛╤Б╨╗╨╡ ╨║╨░╨╢╨┤╨╛╨│╨╛. ╨Ф╨╛╨╗╨╢╨╜╨╛ ╨┐╨╛╨╗╤Г╤З╨╕╤В╤М╤Б╤П ╨│╨╗╤П╨╜╤Ж╨╡╨▓╨╛╨╡ ╤В╨╡╤Б╤В╨╛.\", \"╨У╨╛╤В╨╛╨▓╨╛╨╡ ╤В╨╡╤Б╤В╨╛ ╨┐╨╡╤А╨╡╨╗╨╛╨╢╨╕╤В╨╡ ╨▓ ╨║╨╛╨╜╨┤╨╕╤В╨╡╤А╤Б╨║╨╕╨╣ ╨╝╨╡╤И╨╛╨║, ╨╛╤Е╨╗╨░╨┤╨╕╤В╨╡ ╨╕ ╨╕╤Б╨┐╨╛╨╗╤М╨╖╤Г╨╣╤В╨╡ ╨┤╨╗╤П ╨▓╤Л╨┐╨╡╤З╨║╨╕.\", \"╨Ю╤В╤Б╨░╨┤╨╕╤В╨╡ ╤Н╨║╨╗╨╡╤А╤Л ╨╕╨╖ ╨╖╨░╨▓╨░╤А╨╜╨╛╨│╨╛ ╤В╨╡╤Б╤В╨░ ╨╜╨░ ╨╢╨░╤А╨╛╨┐╤А╨╛╤З╨╜╤Л╨╣ ╨║╨╛╨▓╤А╨╕╨║. ╨Я╤А╨╕╤Б╤Л╨┐╤М╤В╨╡ ╤Н╨║╨╗╨╡╤А╤Л ╤Б╨░╤Е╨░╤А╨╜╨╛╨╣ ╨┐╤Г╨┤╤А╨╛╨╣. ╨Т╤Л╨┐╨╡╨║╨░╨╣╤В╨╡ ╤Н╨║╨╗╨╡╤А╤Л ╨▓ ╤А╨░╨╖╨╛╨│╤А╨╡╤В╨╛╨╣ ╨┤╨╛ 180 ╨│╤А╨░╨┤╤Г╤Б╨╛╨▓ ╨┤╤Г╤Е╨╛╨▓╨║╨╡ ╨┤╨╛ ╨╖╨╛╨╗╨╛╤В╨╕╤Б╤В╨╛╨╣ ╨║╨╛╤А╨╛╤З╨║╨╕.\", \"╨Ф╨╗╤П ╨╖╨░╨▓╨░╤А╨╜╨╛╨│╨╛ ╨║╤А╨╡╨╝╨░: ╨╢╨╡╨╗╤В╨║╨╕ ╨╛╤В╨┤╨╡╨╗╨╕╤В╨╡ ╨╛╤В ╨▒╨╡╨╗╨║╨╛╨▓.\", \"╨Ъ ╨╢╨╡╨╗╤В╨║╨░╨╝ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤Б╨░╤Е╨░╤А, ╨║╤А╨░╤Е╨╝╨░╨╗ ╨╕ ╤Е╨╛╤А╨╛╤И╨╛ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡.\", \"╨Ь╨╛╨╗╨╛╨║╨╛ ╨╜╨░╨╗╨╡╨╣╤В╨╡ ╨▓ ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤Б╨╡╨╝╨╡╤З╨║╨╕ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Л ╤Б╤В╤А╤Г╤З╨║╨░ ╨▓╨░╨╜╨╕╨╗╨╕. ╨Ь╨╛╨╗╨╛╨║╨╛ ╤Б ╨▓╨░╨╜╨╕╨╗╤М╤О ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╨┤╨╛ ╨║╨╕╨┐╨╡╨╜╨╕╤П.\", \"╨Т╨╗╨╡╨╣╤В╨╡ ╨╝╨╛╨╗╨╛╨║╨╛ ╨▓ ╤П╨╕╤З╨╜╤Г╤О ╤Б╨╝╨╡╤Б╤М ╤В╨╛╨╜╨║╨╛╨╣ ╤Б╤В╤А╤Г╨╣╨║╨╛╨╣.\", \"╨Я╨╡╤А╨╡╨╗╨╡╨╣╤В╨╡ ╨┐╨╛╨╗╤Г╤З╨╡╨╜╨╜╤Г╤О ╤Б╨╝╨╡╤Б╤М ╨▓ ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║ ╨╕ ╨╜╨░╨│╤А╨╡╨▓╨░╨╣╤В╨╡ ╨║╤А╨╡╨╝, ╨┐╨╛╤Б╤В╨╛╤П╨╜╨╜╨╛ ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤П ╨▓╨╡╨╜╤З╨╕╨║╨╛╨╝. ╨Ъ╤А╨╡╨╝ ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╨┤╨╛ ╨║╨╕╨┐╨╡╨╜╨╕╤П, ╨┐╤А╨╛╨┤╨╛╨╗╨╢╨░╨╣╤В╨╡ ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤В╤М.\", \"╨Я╨╡╤А╨╡╨╗╨╛╨╢╨╕╤В╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓ ╨║╤А╨╡╨╝ ╤Б╨╗╨╕╨▓╨╛╤З╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛, ╤А╨░╨╖╨╝╨╡╤И╨░╨╣╤В╨╡. ╨У╨╛╤В╨╛╨▓╤Л╨╣ ╨║╤А╨╡╨╝ ╨╜╨░╨║╤А╨╛╨╣╤В╨╡ ╨┐╨╗╨╡╨╜╨║╨╛╨╣ ┬л╨▓ ╨║╨╛╨╜╤В╨░╨║╤В┬╗, ╤Г╨▒╨╡╤А╨╕╤В╨╡ ╨▓ ╤Е╨╛╨╗╨╛╨┤╨╕╨╗╤М╨╜╨╕╨║ ╨┤╨╛ ╨┐╨╛╨╗╨╜╨╛╨│╨╛ ╨╛╤Б╤В╤Л╨▓╨░╨╜╨╕╤П.\", \"╨У╨╛╤В╨╛╨▓╤Л╨╡ ╤Н╨║╨╗╨╡╤А╤Л ╨╛╤Б╤В╤Г╨┤╨╕╤В╨╡. ╨Я╤А╨╛╨┤╨╡╨╗╨░╨╣╤В╨╡ ╨╛╤В╨▓╨╡╤А╤Б╤В╨╕╤П.\", \"╨Ъ╤А╨╡╨╝ ╨┐╨╡╤А╨╡╨╗╨╛╨╢╨╕╤В╨╡ ╨▓ ╨║╨╛╨╜╨┤╨╕╤В╨╡╤А╤Б╨║╨╕╨╣ ╨╝╨╡╤И╨╛╨║. ╨Ч╨░╨┐╨╛╨╗╨╜╨╕╤В╨╡ ╤Н╨║╨╗╨╡╤А╤Л ╨║╤А╨╡╨╝╨╛╨╝.\", \"╨Т ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║╨╡ ╤А╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤Б╨╗╨╕╨▓╨║╨╕ ╨╕ ╨▓╤Л╨╗╨╡╨╣╤В╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║ ╤Б╨╗╨╕╨▓╨║╨░╨╝ ╤И╨╛╨║╨╛╨╗╨░╨┤ ╨╕ ╤А╨░╨╖╨╝╨╡╤И╨░╨╣╤В╨╡ ╨▓╨╡╨╜╤З╨╕╨║╨╛╨╝ ╨┤╨╛ ╨╛╨┤╨╜╨╛╤А╨╛╨┤╨╜╨╛╤Б╤В╨╕. ╨У╨░╨╜╨░╤И ╨│╨╛╤В╨╛╨▓.\", \"╨Ю╨║╤Г╨╜╨╕╤В╨╡ ╤Н╨║╨╗╨╡╤А╤Л ╨▓ ╨│╨░╨╜╨░╤И ╨╕ ╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╖╨░╤Б╤В╤Л╨▓╨░╤В╤М. ╨Я╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╤Н╨║╨╗╨╡╤А╤Л ╨╛╤Е╨╗╨░╨╢╨┤╨╡╨╜╨╜╤Л╨╝╨╕.\"]'),(18,'╨д╤А╨░╨┐╨┐╤Г╤З╨╕╨╜╨╛','',10,81,'published','2025-02-14 15:52:18.211000','2026-06-05 09:26:39.888797',2,'[\"╨Т ╤З╨░╤И╤Г ╨▒╨╗╨╡╨╜╨┤╨╡╤А╨░ ╨┐╨╛╨╝╨╡╤Б╤В╨╕╤В╨╡: 70╨│ ╨╗╤М╨┤╨░, ╤Е╨╛╨╗╨╛╨┤╨╜╨╛╨╡ ╨╝╨╛╨╗╨╛╨║╨╛, ╤Е╨╛╨╗╨╛╨┤╨╜╨╛╨╡ ╤Н╤Б╨┐╤А╨╡╤Б╤Б╨╛, ╤А╨░╤Б╤В╨▓╨╛╤А╨╕╨╝╤Л╨╣ ╨║╨╛╤Д╨╡, ╤Б╨╕╤А╨╛╨┐.\", \"╨Т╨╖╨▒╨╡╨╣╤В╨╡ ╨┤╨╛ ╨╛╨┤╨╜╨╛╤А╨╛╨┤╨╜╨╛╤Б╤В╨╕, 2-3 ╨╝╨╕╨╜╤Г╤В╤Л, ╨╜╨░ ╨╝╨░╨║╤Б╨╕╨╝╨░╨╗╤М╨╜╨╛╨╣ ╤Б╨║╨╛╤А╨╛╤Б╤В╨╕.\", \"╨Т ╤Б╤В╨░╨║╨░╨╜ ╨┤╨╗╤П ╨┐╨╛╨┤╨░╤З╨╕ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╗╨╡╨┤. ╨Т╨╗╨╡╨╣╤В╨╡ ╤Д╤А╨░╨┐╨┐╤Г╤З╨╕╨╜╨╛ ╨╕ ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╨▓╨╖╨▒╨╕╤В╤Л╨╝╨╕ ╤Б╨╗╨╕╨▓╨║╨░╨╝╨╕.\", \"╨Я╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨║╨╛╤Д╨╡ ╤Б ╤В╤А╤Г╨▒╨╛╤З╨║╨╛╨╣, ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╨│╤А╨░╨╜╤Г╨╗╨░╨╝╨╕ ╤А╨░╤Б╤В╨▓╨╛╤А╨╕╨╝╨╛╨│╨╛ ╨║╨╛╤Д╨╡.\"]'),(19,'╨Ъ╨╗╤О╨║╨▓╨╡╨╜╨╜╤Л╨╣ ╨╝╨╛╤А╤Б','',60,35,'published','2025-02-14 15:52:33.147000','2026-06-05 09:26:39.896671',2,'[\"╨Т ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║ ╨▓╨╗╨╡╨╣╤В╨╡ 500╨╝╨╗ ╨▓╨╛╨┤╤Л, ╨▓╤Б╤Л╨┐╤М╤В╨╡ ╤Б╨░╤Е╨░╤А. ╨б ╨┐╤П╤В╨╕ ╨▓╨╡╤В╨╛╤З╨╡╨║ ╤А╨╛╨╖╨╝╨░╤А╨╕╨╜╨░ ╤Б╨╜╨╕╨╝╨╕╤В╨╡ ╨╗╨╕╤Б╤В╤М╤П ╨╕ ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨▓ ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║. ╨Т╨░╤А╨╕╤В╨╡ ╨┤╨╛ ╤А╨░╤Б╤В╨▓╨╛╤А╨╡╨╜╨╕╤П ╤Б╨░╤Е╨░╤А╨░ ╨╕ ╨╖╨░╨║╨╕╨┐╨░╨╜╨╕╤П.\", \"╨Т ╨║╨░╤Б╤В╤А╤О╨╗╤О ╨▓╨╗╨╡╨╣╤В╨╡ 2╨╗ ╨▓╨╛╨┤╤Л, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║╨╗╤О╨║╨▓╤Г ╨╕ ╨▓╨░╤А╨╕╤В╨╡ ╨┤╨╛ ╨╖╨░╨║╨╕╨┐╨░╨╜╨╕╤П.\", \"╨з╨╡╤А╨╡╨╖ ╤Б╨╕╤В╨╛ ╨▓╨╗╨╡╨╣╤В╨╡ ╨▓╨╛╨┤╤Г ╤Б ╤А╨╛╨╖╨╝╨░╤А╨╕╨╜╨╛╨╝ ╨▓ ╨▓╨╛╨┤╤Г ╤Б ╨║╨╗╤О╨║╨▓╨╛╨╣, ╨┐╤А╨╛╨┤╨╛╨╗╨╢╨░╨╣╤В╨╡ ╨▓╨░╤А╨╕╤В╤М ╨╝╨╛╤А╤Б.\", \"╨Я╨╛╨│╤А╤Г╨╢╨╜╤Л╨╝ ╨▒╨╗╨╡╨╜╨┤╨╡╤А╨╛╨╝ ╨┐╤А╨╛╨▒╨╡╨╣╤В╨╡ ╨╝╨╛╤А╤Б ╨╕ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓╨╡╤В╨╛╤З╨║╤Г ╤А╨╛╨╖╨╝╨░╤А╨╕╨╜╨░. ╨Ю╤Е╨╗╨░╨┤╨╕╤В╨╡ ╨╝╨╛╤А╤Б.\", \"╨Я╤А╨╛╤Ж╨╡╨┤╨╕╤В╨╡ ╨╝╨╛╤А╤Б ╤З╨╡╤А╨╡╨╖ ╤Б╨╕╤В╨╛ ╨╕ ╨┐╨╛╨┤╨░╨▓╨░╨╣╤В╨╡. ╨Я╤А╨╕ ╨┐╨╛╨┤╨░╤З╨╡ ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╨▓╨╡╤В╨╛╤З╨║╨╛╨╣ ╤А╨╛╨╖╨╝╨░╤А╨╕╨╜╨░.\"]'),(20,'╨Ь╤П╤Б╨╜╨╛╨╣ ╨┐╨╕╤А╨╛╨│ ╤Б ╨┐╨╕╨▓╨╛╨╝','',150,267,'published','2025-02-14 15:52:55.597000','2026-06-05 09:26:39.904422',3,'[\"╨Я╨╛╤А╨╡╨╣ ╨╕ ╨╝╨╛╤А╨║╨╛╨▓╤М ╨║╤А╤Г╨┐╨╜╨╛ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡.\", \"╨з╨╡╤Б╨╜╨╛╨║ ╨╜╨░╤А╤Г╨▒╨╕╤В╨╡ ╨╜╨░ ╨╜╨╡╨▒╨╛╨╗╤М╤И╨╕╨╡ ╨║╤Г╤Б╨╛╤З╨║╨╕.\", \"╨Т╤Л╤А╨╡╨╖╨║╤Г ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨▒╤А╤Г╤Б╨║╨╛╨╝, ╨░ ╨╖╨░╤В╨╡╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝.\", \"╨а╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛ ╨╜╨░╨│╤А╨╡╨╣╤В╨╡ ╨▓ ╨║╨░╤Б╤В╤А╤О╨╗╨╡, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╝╤П╤Б╨╛ ╨╕ ╤Б╨╗╨╡╨│╨║╨░ ╨╛╨▒╨╢╨░╤А╤М╤В╨╡ ╤Б╨╛ ╨▓╤Б╨╡╤Е ╤Б╤В╨╛╤А╨╛╨╜.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨║ ╨╝╤П╤Б╤Г ╤З╨╡╤Б╨╜╨╛╨║, ╨╝╨╛╤А╨║╨╛╨▓╤М. ╨Я╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╕ ╨╛╨▒╨╢╨░╤А╨╕╨▓╨░╨╣╤В╨╡ 3 ╨╝╨╕╨╜╤Г╤В╤Л.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓ ╨║╨░╤Б╤В╤А╤О╨╗╤О ╨╗╤Г╨║, ╨╖╨╕╤А╤Г ╨╕ ╤Б╨╜╨╛╨▓╨░ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡.\", \"╨Т╨╗╨╡╨╣╤В╨╡ ╨▓ ╨║╨░╤Б╤В╤А╤О╨╗╤О ╨│╨╛╨▓╤П╨╢╨╕╨╣ ╨▒╤Г╨╗╤М╨╛╨╜ ╨╕ ╨┐╨╕╨▓╨╛.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨│╨╛╤А╤З╨╕╤Ж╤Г ╨╕ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓╨╡╤В╨╛╤З╨║╤Г ╤В╨╕╨╝╤М╤П╨╜╨░ ╨╕ ╤А╨╛╨╖╨╝╨░╤А╨╕╨╜╨░. ╨Ф╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╤Б╨╝╨╡╤Б╤М ╨┤╨╛ ╨║╨╕╨┐╨╡╨╜╨╕╤П ╨╕ ╤Г╨╝╨╡╨╜╤М╤И╨╕╤В╨╡ ╨╛╨│╨╛╨╜╤М. ╨в╨╛╨╝╨╕╤В╨╡ 1,5 ╤З╨░╤Б╨░ ╨┐╨╛╨┤ ╨║╤А╤Л╤И╨║╨╛╨╣.\", \"╨Т ╨│╨╛╤В╨╛╨▓╨╛╨╡ ╤А╨░╨│╤Г ╨▓╤Б╤Л╨┐╤М╤В╨╡ ╨╝╤Г╨║╤Г ╨╕ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡. ╨Я╤А╨╛╨▓╨░╤А╨╕╤В╨╡ ╨┤╨╛ ╨╖╨░╨│╤Г╤Б╤В╨╡╨╜╨╕╤П. ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡ ╨╕ ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡.\", \"╨б╨╗╨╛╨╡╨╜╨╛╨╡ ╤В╨╡╤Б╤В╨╛ ╨╖╨░╤А╨░╨╜╨╡╨╡ ╤А╨░╨╖╨╝╨╛╤А╨╛╨╖╤М╤В╨╡, ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨▓ ╨╢╨░╤А╨╛╨┐╤А╨╛╤З╨╜╤Г╤О ╤Д╨╛╤А╨╝╤Г, ╤Д╨╛╤А╨╝╨╕╤А╤Г╤П ╨┤╨╜╨╛ ╨╕ ╨▒╨╛╤А╤В╨╕╨║╨╕.\", \"╨Я╨╡╤А╨╡╨╗╨╛╨╢╨╕╤В╨╡ ╨▓ ╤Д╨╛╤А╨╝╤Г ╤Б ╤В╨╡╤Б╤В╨╛╨╝ ╨╝╤П╤Б╨╜╤Г╤О ╨╜╨░╤З╨╕╨╜╨║╤Г.\", \"╨п╨╣╤Ж╨╛ ╤А╨░╨╖╨▒╨╡╨╣╤В╨╡ ╨▓ ╨╜╨╡╨▒╨╛╨╗╤М╤И╤Г╤О ╨╝╨╕╤Б╨║╤Г ╨╕ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡, ╤Б╨╝╨░╨╢╤М╤В╨╡ ╨║╤А╨░╤П ╤В╨╡╤Б╤В╨░.\", \"╨Э╨░╨║╤А╨╛╨╣╤В╨╡ ╨┐╨╕╤А╨╛╨│ ╨▓╤В╨╛╤А╤Л╨╝ ╨║╤Г╤Б╨║╨╛╨╝ ╤В╨╡╤Б╤В╨░. ╨б╤А╨╡╨╢╤М╤В╨╡ ╨╗╨╕╤И╨╜╨╡╨╡ ╤В╨╡╤Б╤В╨╛.\", \"╨Ч╨░╨╗╨╡╨┐╨╕╤В╨╡ ╨║╤А╨░╤П ╨╕ ╤Б╨╝╨░╨╢╤М╤В╨╡ ╨┐╨╕╤А╨╛╨│ ╤П╨╣╤Ж╨╛╨╝.\", \"╨Ю╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨┐╨╕╤А╨╛╨│ ╨▓╤Л╨┐╨╡╨║╨░╤В╤М╤Б╤П ╨▓ ╤А╨░╨╖╨╛╨│╤А╨╡╤В╨╛╨╣ ╨┤╨╛ 180 ╨│╤А╨░╨┤╤Г╤Б╨╛╨▓ ╨┤╤Г╤Е╨╛╨▓╨║╨╡, 15 ╨╝╨╕╨╜╤Г╤В ╨▓ ╤А╨╡╨╢╨╕╨╝╨╡ ╨║╨╛╨╜╨▓╨╡╨║╤Ж╨╕╤П.\", \"╨У╨╛╤В╨╛╨▓╨╛╨╝╤Г ╨┐╨╕╤А╨╛╨│╤Г ╨┤╨░╨╣╤В╨╡ ╨╜╨╡╨╝╨╜╨╛╨│╨╛ ╨╛╤Б╤В╤Л╤В╤М ╨╕ ╨┐╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨║ ╤Б╤В╨╛╨╗╤Г.\"]'),(21,'╨Ь╨╛╤А╨║╨╛╨▓╨╜╤Л╨╡ ╨║╨╛╤В╨╗╨╡╤В╤Л','',95,149,'published','2025-02-14 15:53:08.954000','2026-06-05 09:26:39.913728',2,'[\"╨Ь╨╛╤А╨║╨╛╨▓╤М ╨╖╨░╤А╨░╨╜╨╡╨╡ ╨╛╤З╨╕╤Б╤В╨╕╤В╨╡, ╨╛╤В╨▓╨░╤А╨╕╤В╨╡ ╨╕ ╨╛╤Б╤В╤Г╨┤╨╕╤В╨╡. ╨Я╤О╤А╨╕╤А╤Г╨╣╤В╨╡ ╨▒╨╗╨╡╨╜╨┤╨╡╤А╨╛╨╝.\", \"╨Я╨╡╤А╨╡╨╗╨╛╨╢╨╕╤В╨╡ ╨┐╤О╤А╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ 3/4 ╨╝╨░╨╜╨╜╨╛╨╣ ╨║╤А╤Г╨┐╤Л, ╤Б╨╛╨╗╤М, ╤Б╨░╤Е╨░╤А. ╨Я╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╕ ╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╜╨░ 20 ╨╝╨╕╨╜╤Г╤В.\", \"╨б╤Д╨╛╤А╨╝╨╕╤А╤Г╨╣╤В╨╡ ╨║╨╛╤В╨╗╨╡╤В╤Л ╨╕ ╨╛╨▒╨▓╨░╨╗╤П╨╣╤В╨╡ ╨▓ ╨╝╨░╨╜╨║╨╡.\", \"╨Э╨░ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╤А╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╨╝╨░╤Б╨╗╨╛, ╨╛╨▒╨╢╨░╤А╤М╤В╨╡ ╨║╨╛╤В╨╗╨╡╤В╤Л ╨┤╨╛ ╨╖╨╛╨╗╨╛╤В╨╕╤Б╤В╨╛╤Б╤В╨╕.\", \"╨У╨╛╤В╨╛╨▓╤Л╨╡ ╨║╨╛╤В╨╗╨╡╤В╤Л ╨╛╨▒╤Б╤Г╤И╨╕╤В╨╡ ╨╛╤В ╨╝╨░╤Б╨╗╨░ ╤Б╨░╨╗╤Д╨╡╤В╨║╨╛╨╣.\", \"╨г╨║╤А╨░╤Б╤М╤В╨╡ ╨╝╨╕╨║╤А╨╛╨╖╨╡╨╗╨╡╨╜╤М╤О, ╨║╨╛╨┐╤З╨╡╨╜╨╛╨╣ ╨┐╨░╨┐╤А╨╕╨║╨╛╨╣ ╨╕ ╨┐╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨║ ╤Б╤В╨╛╨╗╤Г.\"]'),(22,'╨Ю╨▓╤Б╤П╨╜╨║╨░ ╨╜╨░ ╨╝╨╛╨╗╨╛╨║╨╡ ╤Б ╤П╨│╨╛╨┤╨░╨╝╨╕ ╨╕ ╨▓╨░╨╜╨╕╨╗╤М╤О','',20,75,'published','2025-02-14 15:53:25.427000','2026-06-05 09:37:58.286193',3,'[\"╨Т ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║ ╨┤╨╛╤Б╤В╨░╤В╨╛╤З╨╜╨╛╨│╨╛ ╨╛╨▒╤К╨╡╨╝╨░ ╨▓╨╗╨╡╨╣╤В╨╡ ╨╜╨╡╨╛╨▒╤Е╨╛╨┤╨╕╨╝╨╛╨╡ ╨║╨╛╨╗╨╕╤З╨╡╤Б╤В╨▓╨╛ ╤Б╨▓╨╡╨╢╨╡╨│╨╛ ╨╝╨╛╨╗╨╛╨║╨░ ╨╕ ╤З╨╕╤Б╤В╨╛╨╣ ╨┐╨╕╤В╤М╨╡╨▓╨╛╨╣ ╨▓╨╛╨┤╤Л ╨▓ ╨┐╤А╨╛╨┐╨╛╤А╤Ж╨╕╤П╤Е ╤Б╨╛╨│╨╗╨░╤Б╨╜╨╛ ╤А╨╡╤Ж╨╡╨┐╤В╤Г. ╨Я╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╜╨░ ╤Б╤А╨╡╨┤╨╜╨╕╨╣ ╨╛╨│╨╛╨╜╤М ╨╕ ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╤Б╨╝╨╡╤Б╤М ╨┤╨╛ ╤А╨░╨▓╨╜╨╛╨╝╨╡╤А╨╜╨╛╨│╨╛ ╨║╨╕╨┐╨╡╨╜╨╕╤П.  ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓╨░╨╜╨╕╨╗╨╕╨╜ ╨┤╨╗╤П ╨░╤А╨╛╨╝╨░╤В╨░, ╨╜╨╡╨▒╨╛╨╗╤М╤И╤Г╤О ╤Й╨╡╨┐╨╛╤В╨║╤Г ╤Б╨╛╨╗╨╕ ╨╕ ╨╜╨╡╨╛╨▒╤Е╨╛╨┤╨╕╨╝╨╛╨╡ ╨║╨╛╨╗╨╕╤З╨╡╤Б╤В╨▓╨╛ ╤Б╨░╤Е╨░╤А╨░, ╤В╤Й╨░╤В╨╡╨╗╤М╨╜╨╛ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨╕╨▓╨░╤П ╨┤╨╛ ╨┐╨╛╨╗╨╜╨╛╨│╨╛ ╤А╨░╤Б╤В╨▓╨╛╤А╨╡╨╜╨╕╤П ╨▓╤Б╨╡╤Е ╨╕╨╜╨│╤А╨╡╨┤╨╕╨╡╨╜╤В╨╛╨▓.\", \"╨Т ╨║╨╕╨┐╤П╤Й╤Г╤О ╨╝╨╛╨╗╨╛╤З╨╜╤Г╤О ╨╛╤Б╨╜╨╛╨▓╤Г ╨╝╨╡╨┤╨╗╨╡╨╜╨╜╨╛ ╨▓╤Б╤Л╨┐╤М╤В╨╡ ╨╜╨╡╨╛╨▒╤Е╨╛╨┤╨╕╨╝╨╛╨╡ ╨║╨╛╨╗╨╕╤З╨╡╤Б╤В╨▓╨╛ ╨╛╨▓╤Б╤П╨╜╤Л╤Е ╤Е╨╗╨╛╨┐╤М╨╡╨▓, ╨┐╨╛╤Б╤В╨╛╤П╨╜╨╜╨╛ ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤П ╨╗╨╛╨╢╨║╨╛╨╣ ╨┤╨╗╤П ╨┐╤А╨╡╨┤╨╛╤В╨▓╤А╨░╤Й╨╡╨╜╨╕╤П ╨╛╨▒╤А╨░╨╖╨╛╨▓╨░╨╜╨╕╤П ╨║╨╛╨╝╨║╨╛╨▓.  ╨г╨╝╨╡╨╜╤М╤И╨╕╤В╨╡ ╨╕╨╜╤В╨╡╨╜╤Б╨╕╨▓╨╜╨╛╤Б╤В╤М ╨╜╨░╨│╤А╨╡╨▓╨░ ╨┤╨╛ ╨╝╨╕╨╜╨╕╨╝╨░╨╗╤М╨╜╨╛╨│╨╛ ╤Г╤А╨╛╨▓╨╜╤П ╨╕ ╨┐╤А╨╛╨┤╨╛╨╗╨╢╨░╨╣╤В╨╡ ╨▓╨░╤А╨╕╤В╤М ╨║╨░╤И╤Г ╨▓ ╤В╨╡╤З╨╡╨╜╨╕╨╡ 7-10 ╨╝╨╕╨╜╤Г╤В, ╤А╨╡╨│╤Г╨╗╤П╤А╨╜╨╛ ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤П ╨┤╨╛ ╨┤╨╛╤Б╤В╨╕╨╢╨╡╨╜╨╕╤П ╨╛╨┤╨╜╨╛╤А╨╛╨┤╨╜╨╛╨╣ ╨║╨╛╨╜╤Б╨╕╤Б╤В╨╡╨╜╤Ж╨╕╨╕ ╨╕ ╨┐╨╛╨╗╨╜╨╛╨╣ ╨│╨╛╤В╨╛╨▓╨╜╨╛╤Б╤В╨╕ ╤Е╨╗╨╛╨┐╤М╨╡╨▓.\", \"╨У╨╛╤В╨╛╨▓╤Г╤О ╨╛╨▓╤Б╤П╨╜╤Г╤О ╨║╨░╤И╤Г ╤Б╨╜╨╕╨╝╨╕╤В╨╡ ╤Б ╨╛╨│╨╜╤П ╨╕ ╨┤╨░╨╣╤В╨╡ ╨╜╨░╤Б╤В╨╛╤П╤В╤М╤Б╤П ╨┐╨╛╨┤ ╨║╤А╤Л╤И╨║╨╛╨╣ ╨▓ ╤В╨╡╤З╨╡╨╜╨╕╨╡ ╨╜╨╡╤Б╨║╨╛╨╗╤М╨║╨╕╤Е ╨╝╨╕╨╜╤Г╤В ╨┤╨╗╤П ╤А╨░╤Б╨║╤А╤Л╤В╨╕╤П ╨▓╨║╤Г╤Б╨░.  ╨Я╤А╨╕ ╨┐╨╛╨┤╨░╤З╨╡ ╤А╨░╨╖╨╗╨╛╨╢╨╕╤В╨╡ ╨║╨░╤И╤Г ╨┐╨╛ ╨┐╨╛╤А╤Ж╨╕╨╛╨╜╨╜╤Л╨╝ ╤В╨░╤А╨╡╨╗╨║╨░╨╝ ╨╕ ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╤Б╨▓╨╡╨╢╨╕╨╝╨╕ ╨╕╨╗╨╕ ╤А╨░╨╖╨╝╨╛╤А╨╛╨╢╨╡╨╜╨╜╤Л╨╝╨╕ ╤П╨│╨╛╨┤╨░╨╝╨╕ ╨┐╨╛ ╤Б╨╡╨╖╨╛╨╜╤Г, ╨║╨╛╤В╨╛╤А╤Л╨╡ ╨╝╨╛╨╢╨╜╨╛ ╤Б╨╗╨╡╨│╨║╨░ ╨╖╨░╨│╨╗╤Г╨▒╨╕╤В╤М ╨▓ ╨│╨╛╤А╤П╤З╤Г╤О ╨╝╨░╤Б╤Б╤Г ╨┤╨╗╤П ╨┤╨╛╨┐╨╛╨╗╨╜╨╕╤В╨╡╨╗╤М╨╜╨╛╨│╨╛ ╨░╤А╨╛╨╝╨░╤В╨░.\"]'),(23,'╨С╤Г╤А╨│╨╡╤А ╨║╤Г╤А╨╕╨╜╨╜╤Л╨╣','',18,175,'published','2025-02-14 15:53:56.864000','2026-06-05 09:26:39.928529',2,'[\"╨У╤А╤Г╨┤╨║╤Г ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╤В╨╛╨╜╨║╨╕╨╡ ╨╗╨╛╨╝╤В╨╕╨║╨╕, ╨╖╨░╨╝╨░╤А╨╕╨╜╤Г╨╣╤В╨╡ ╨▓ ╨╛╨╗╨╕╨▓╨║╨╛╨▓╨╛╨╝ ╨╝╨░╤Б╨╗╨╡, 30╨╝╨╗ ╤Б╨╛╨╡╨▓╨╛╨│╨╛ ╤Б╨╛╤Г╤Б╨░, ╨▓ ╤Б╨╛╨║╨╡ ╤З╨╡╤В╨▓╨╡╤А╤В╨╕ ╨╗╨░╨╣╨╝╨░ ╨╕ ╤Б╨╛╤Г╤Б╨╡ ╨▒╨░╤А╨▒╨╡╨║╤О.\", \"╨Ю╨│╤Г╤А╨╡╤Ж ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤В╨╛╨╜╨║╨╕╨╝╨╕ ╨╗╨╛╨╝╤В╨╕╨║╨░╨╝╨╕ ╨╛╨▓╨╛╤Й╨╡╤З╨╕╤Б╤В╨║╨╛╨╣. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╛╨╗╨╕╨▓╨║╨╛╨▓╨╛╨╡ ╨╝╨░╤Б╨╗╨╛, ╨╝╨░╤А╨╕╨╜╨╛╨▓╨░╨╜╨╜╤Л╨╣ ╨╕╨╝╨▒╨╕╤А╤М, ╨┐╨╡╤А╨╡╤Ж ╤З╨╕╨╗╨╕ ╨╕ ╨╜╨░╤А╨╡╨╖╨░╨╜╨╜╤Л╨╣ ╤Б╨╗╨░╨╣╤Б╨░╨╝╨╕ ╤З╨╡╤Б╨╜╨╛╨║.\", \"╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╜╨░╤А╨╡╨╖╨░╨╜╨╜╤Л╨╡ ╨┐╨╡╤А╤М╤П ╨╖╨╡╨╗╨╡╨╜╨╛╨│╨╛ ╨╗╤Г╨║╨░, ╨║╤Г╨╜╨╢╤Г╤В, 15╨╝╨╗ ╤Б╨╛╨╡╨▓╨╛╨│╨╛ ╤Б╨╛╤Г╤Б╨░ ╨╕ ╤Б╨╛╨║ ╤З╨╡╤В╨▓╨╡╤А╤В╨╕ ╨╗╨░╨╣╨╝╨░. ╨Я╨╛ ╨╢╨╡╨╗╨░╨╜╨╕╤О ╨╝╨╛╨╢╨╡╤В╨╡ ╨┤╨╛╨▒╨░╨▓╨╕╤В╤М ╨╝╨╡╨┤. ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡, ╤В╤Й╨░╤В╨╡╨╗╤М╨╜╨╛ ╨╛╤В╨▒╨╡╨╣╤В╨╡ ╨╕ ╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╝╨░╤А╨╕╨╜╨╛╨▓╨░╤В╤М╤Б╤П.\", \"╨Э╨░ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╤А╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛ ╨╕ ╨╛╨▒╨╢╨░╤А╤М╤В╨╡ ╨║╤Г╤А╨╕╤Ж╤Г. ╨Т╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨│╨╛╤В╨╛╨▓╤Г╤О ╨║╤Г╤А╨╕╤Ж╤Г ╨╜╨░ ╨┐╨╡╤А╨│╨░╨╝╨╡╨╜╤В ╨╕ ╤Б╨╝╨░╨╢╤М╤В╨╡ 15╨│ ╤Б╨╛╤Г╤Б╨░ ╨▒╨░╤А╨▒╨╡╨║╤О\", \"╨С╤Г╨╗╨╛╤З╨║╤Г ╤А╨░╨╖╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Л. ╨Ю╨▒╨╢╨░╤А╤М╤В╨╡ ╨╜╨░ ╤Б╤Г╤Е╨╛╨╣ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╨┤╨╛ ╨╖╨╛╨╗╨╛╤В╨╕╤Б╤В╨╛╤Б╤В╨╕.\", \"╨б╨╝╨░╨╢╤М╤В╨╡ ╨╜╨╕╨╢╨╜╤О╤О ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Г ╨▒╤Г╨╗╨╛╤З╨║╨╕ ╤П╨┐╨╛╨╜╤Б╨║╨╕╨╝ ╨╝╨░╨╣╨╛╨╜╨╡╨╖╨╛╨╝. ╨Т╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨╗╨╕╤Б╤В╤М╤П ╤Б╨░╨╗╨░╤В╨░, ╨║╤Г╤А╨╕╤Ж╤Г, ╨╖╨░╨╝╨░╤А╨╕╨╜╨╛╨▓╨░╨╜╨╜╤Л╨╡ ╨╛╨│╤Г╤А╤Ж╤Л. ╨б╨╝╨░╨╢╤М╤В╨╡ ╨╝╨░╨╣╨╛╨╜╨╡╨╖╨╛╨╝ ╨▓╨╡╤А╤Е╨╜╤О╤О ╨┐╨╛╨╗╨╛╨▓╨╕╨╜╤Г ╨▒╤Г╨╗╨╛╤З╨║╨╕ ╨╕ ╨╜╨░╨║╤А╨╛╨╣╤В╨╡ ╨▒╤Г╤А╨│╨╡╤А.\", \"╨Я╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╨▒╤Г╤А╨│╨╡╤А ╨│╨╛╤А╤П╤З╨╕╨╝.\"]'),(24,'╨е╨╕╨╜╨║╨░╨╗╨╕','',90,180,'published','2025-02-14 15:54:15.197000','2026-06-05 09:26:39.935467',2,'[\"╨б╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╝╤Г╨║╤Г ╨▓╨╛╨┤╤Г ╨╕ ╤Б╨╛╨╗╤М ╨┤╨╗╤П ╨┐╤А╨╕╨│╨╛╤В╨╛╨▓╨╗╨╡╨╜╨╕╤П ╤В╨╡╤Б╤В╨░.\", \"╨Т╤Л╨╝╨╡╤Б╨╕╤В╤М ╤В╨╡╤Б╤В╨╛ ╤А╤Г╨║╨░╨╝╨╕ ╨┤╨╛ ╤В╤Г╨│╨╛╨│╨╛ ╤Б╨╛╤Б╤В╨╛╤П╨╜╨╕╤П.\", \"╨Ч╨░╨▓╨╡╤А╨╜╨╕╤В╨╡ ╤В╨╡╤Б╤В╨╛ ╨▓ ╨┐╨╗╨╡╨╜╨║╤Г, ╨╕ ╨╛╤Б╤В╨░╨▓╤М╤В╨╡ ╨╜╨░ 30-40 ╨╝╨╕╨╜╤Г╤В.\", \"╨Ф╨╗╤П ╨╜╨░╤З╨╕╨╜╨║╨╕ ╨╝╨╡╨╗╨║╨╛ ╨┐╨╛╤А╤Г╨▒╨╕╤В╨╡ ╨╕ ╨┐╨╛╤Б╨╛╨╗╨╕╤В╨╡ ╤А╨╡╨┐╤З╨░╤В╤Л╨╣ ╨╗╤Г╨║, ╨╕ ╨║╨╕╨╜╨╖╤Г ╨┐╨╛╤Б╨╗╨╡ ╤З╨╡╨│╨╛ ╤Б╨╝╨╡╤И╨░╨╣╤В╨╡ ╨╕╤Е ╤Б ╨╝╤П╤Б╨╜╤Л╨╝ ╤Д╨░╤А╤И╨╡╨╝, ╨╜╨╡ ╨╖╨░╨▒╤Г╨┤╤М╤В╨╡ ╨┤╨╛╨▒╨░╨▓╨╕╤В╤М ╨╜╨╡╨╝╨╜╨╛╨│╨╛ ╨▓╨╛╨┤╤Л\", \"╨в╨╡╤Б╤В╨╛ ╤В╨╛╨╗╤Й╨╕╨╜╨╛╨╣ 1,5 ╤Б╨╝ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╨╜╨░ ╨║╤А╤Г╨╢╨║╨╕ ╤Б╤В╨░╨║╨░╨╜╨╛╨╝, ╨┐╨╛╤Б╨╗╨╡ ╤З╨╡╨│╨╛ ╤В╨╛╨╜╨║╨╛ ╤А╨░╤Б╨║╨░╤В╨░╨╣╤В╨╡ ╨║╨░╨╢╨┤╤Л╨╣ ╨║╤А╤Г╨╢╨╛╨║\", \"╨Т ╨║╨░╨╢╨┤╤Л╨╣ ╨║╤А╤Г╨╢╨╛╨║ ╤В╨╡╤Б╤В╨░ ╨┐╨╛╨╗╨╛╨╢╨╕╤В╨╡ ╨┐╨╛ 1,5 ╤Б╤В╨╛╨╗╨╛╨▓╤Л╨╡ ╨╗╨╛╨╢╨║╨╕ ╨╜╨░╤З╨╕╨╜╨║╨╕, ╨┐╨╛╤Б╨╗╨╡ ╤З╨╡╨│╨╛ ╨┐╨╛╨┤╨╜╨╕╨╝╨╕╤В╨╡ ╨║╤А╨░╤П ╨║╤А╤Г╨╢╨║╨░ ╨▓╨▓╨╡╤А╤Е ╨╕ ╤Б╨╛╨▒╨╡╤А╨╕╤В╨╡ ╨│╨░╤А╨╝╨╛╤И╨║╨╛╨╣. ╨в╨░╨║╨╢╨╡ ╨╝╨╛╨╢╨╡╤В╨╡ ╨╜╨╡╨╝╨╜╨╛╨│╨╛ ╨┐╨╛╨▓╨╡╤А╨╜╤Г╤В╤М ╤Е╨▓╨╛╤Б╤В╨╕╨║.\", \"╨Т ╨║╨╕╨┐╤П╤Й╤Г╤О ╤Е╨╛╤А╨╛╤И╨╛ ╨┐╨╛╨┤╤Б╨╛╨╗╨╡╨╜╨╜╤Г╤О ╨▓╨╛╨┤╤Г ╨▓ ╨║╨░╤Б╤В╤А╤О╨╗╨╡, ╨┐╨╛╨╗╨╛╨╢╨╕╤В╨╡ ╤Е╨╕╨╜╨║╨░╨╗╨╕. ╨Т╨░╤А╨╕╤В╨╡ ╨┤╨╛ ╤В╨╡╤Е ╨┐╨╛╤А ╨┐╨╛╨║╨░ ╨╛╨╜╨╕ ╨╜╨╡ ╨┐╨╡╤А╨╡╨▓╨╡╤А╨╜╤Г╤В╤М╤Б╤П ╤Е╨▓╨╛╤Б╤В╨╕╨║╨░╨╝╨╕ ╨▓╨╜╨╕╨╖, ╨┐╨╛╤Б╨╗╨╡ ╨┤╨╛╨▓╨░╤А╨╕╤В╨╡ ╨╡╤Й╨╡ 10 ╨╝╨╕╨╜╤Г╤В.\", \"╨Я╨╡╤А╨╡╨┤ ╨┐╨╛╨┤╨░╤З╨╡╨╣ ╨╝╨╛╨╢╨╜╨╛ ╨┐╤А╨╕╤Б╤Л╨┐╨░╤В╤М ╤Б╨▓╨╡╨╢╨╡╨╝╨╛╨╗╨╛╤В╤Л╨╝ ╨┐╨╡╤А╤Ж╨╡╨╝. ╨Ъ╤Г╤И╨░╤В╤М ╤Е╨╕╨╜╨║╨░╨╗╨╕ ╨┐╤А╨╕╨╜╤П╤В╨╛ ╤А╤Г╨║╨░╨╝╨╕, ╨▒╤А╨░╤В╤М╤Б╤П ╨╜╤Г╨╢╨╜╨╛ ╨╖╨░ ╤Е╨▓╨╛╤Б╤В╨╕╨║╨╕.\"]'),(25,'╨б╤Н╨╜╨┤╨▓╨╕╤З ╤Б ╨▒╨╡╨║╨╛╨╜╨╛╨╝','',20,275,'published','2025-02-14 15:55:26.602000','2026-06-05 09:26:39.944056',2,'[\"╨а╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╤Г, ╨┐╨╛╨╗╨╛╨╢╨╕╤В╨╡ ╨▓ ╨╜╨╡╨╡ ╨▒╨╡╨║╨╛╨╜ ╨╕ ╨▓╨╗╨╡╨╣╤В╨╡ ╨▓╨╛╨┤╤Г, ╨╛╨▒╨╢╨░╤А╤М╤В╨╡ ╨▒╨╡╨║╨╛╨╜ ╨┤╨╛ ╤Б╨╕╨╗╤М╨╜╨╛╨│╨╛ ╤А╤Г╨╝╤П╨╜╤Ж╨░ ╨╕ ╨▓╤Л╤В╨░╨┐╨╗╨╕╨▓╨░╨╜╨╕╤П ╨╢╨╕╤А╨░.\", \"╨У╨╛╤В╨╛╨▓╤Л╨╣ ╨▒╨╡╨║╨╛╨╜ ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨╜╨░ ╤Б╨░╨╗╤Д╨╡╤В╨║╤Г, ╤З╤В╨╛╨▒╤Л ╤Г╨▒╤А╨░╤В╤М ╨╕╨╖╨╗╨╕╤И╨║╨╕ ╨╢╨╕╤А╨░.\", \"╨е╨╗╨╡╨▒ ╤Б╨╝╨░╨╢╤М╤В╨╡ ╨╝╨░╤Б╨╗╨╛╨╝ ╨╕ ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨╜╨░ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╤Г.\", \"╨Ю╨▒╨╢╨░╤А╤М╤В╨╡ ╨┤╨╛ ╤А╤Г╨╝╤П╨╜╨╛╨╣ ╨║╨╛╤А╨╛╤З╨║╨╕.\", \"╨Э╨░ ╨│╨╛╤В╨╛╨▓╤Л╨╡ ╤В╨╛╤Б╤В╤Л 2 ╤И╤В ╨╜╨░╨╝╨░╨╢╤М╤В╨╡ ╨░╤А╨░╤Е╨╕╤Б╨╛╨▓╤Г╤О ╨┐╨░╤Б╤В╤Г, ╨╜╨░ ╨╛╤Б╤В╨░╨▓╤И╨╕╨╡╤Б╤П 2 ╤И╤В ╨╜╨░╨╝╨░╨╢╤М╤В╨╡ ╨┤╨╢╨╡╨╝.\", \"╨Э╨░ ╤В╨╛╤Б╤В╤Л ╨▓╤Л╨╗╨╛╨╢╨╕╤В╨╡ ╨▒╨╡╨║╨╛╨╜ ╨╕ ╤Б╨╛╨▒╨╡╤А╨╕╤В╨╡ ╤Б╤Н╨╜╨┤╨▓╨╕╤З.\", \"╨У╨╛╤В╨╛╨▓╤Л╨╡ ╤Б╤Н╨╜╨┤╨▓╨╕╤З╨╕ ╤А╨░╨╖╤А╨╡╨╢╤М╤В╨╡ ╨┐╨╛ ╨┤╨╕╨░╨│╨╛╨╜╨░╨╗╨╕ ╨╕ ╨┐╨╛╨┤╨░╨▓╨░╨╣╤В╨╡.\"]'),(26,'╨У╤А╨╕╨▒╨╜╨╛╨╣ ╤Б╤Г╨┐-╨┐╤О╤А╨╡','',40,87,'published','2025-02-17 21:31:15.351000','2026-06-05 09:26:39.950106',2,'[\"╨С╨░╤В╨╛╨╜ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤Б╤А╨╡╨┤╨╜╨╕╨╝ ╨║╤Г╨▒╨╕╨║╨╛╨╝, ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╨▓ ╨╢╨░╤А╨╛╨┐╤А╨╛╤З╨╜╤Г╤О ╤Д╨╛╤А╨╝╤Г, ╤Б╨▒╤А╤Л╨╖╨╜╨╕╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╤Л╨╝ ╨╝╨░╤Б╨╗╨╛╨╝, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤А╤Г╨▒╨╗╨╡╨╜╨╜╤Л╨╣ ╤З╨╡╤Б╨╜╨╛╨║. ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡ ╨╕ ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡. ╨Ч╨░╨┐╨╡╨║╨░╨╣╤В╨╡ ╨┤╨╛ ╨╖╨╛╨╗╨╛╤В╨╕╤Б╤В╨╛╤Б╤В╨╕.\", \"╨Ы╤Г╨║ ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤В╨╛╨╜╨║╨╕╨╝╨╕ ╨┐╨╡╤А╤М╤П╨╝╨╕. ╨Ъ╨░╤А╤В╨╛╤Д╨╡╨╗╤М ╨╜╨░╤А╨╡╨╢╤М╤В╨╡ ╤В╨╛╨╜╨║╨╕╨╝╨╕ ╨┐╨╛╨╗╤Г╨║╨╛╨╗╤М╤Ж╨░╨╝╨╕ ╨╕ ╨┐╨╛╨╝╨╡╤Б╤В╨╕╤В╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г ╤Б ╤Е╨╛╨╗╨╛╨┤╨╜╨╛╨╣ ╨▓╨╛╨┤╨╛╨╣. ╨У╤А╨╕╨▒╤Л ╨╜╨░╤А╤Г╨▒╨╕╤В╨╡ ╤В╨╛╨╜╨║╨╕╨╝╨╕ ╨┐╨╗╨░╤Б╤В╨╕╨╜╨░╨╝╨╕.\", \"╨Т ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║╨╡ ╨╜╨░╨│╤А╨╡╨╣╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╗╤Г╨║ ╨╕ ╨╛╨▒╨╢╨░╤А╤М╤В╨╡ ╨╝╨╕╨╜╤Г╤В╤Г, ╨┐╨╛╨╝╨╡╤И╨╕╨▓╨░╤П. ╨Ъ ╨╗╤Г╨║╤Г ╨╛╤В╨┐╤А╨░╨▓╤М╤В╨╡ ╤И╨░╨╝╨┐╨╕╨╜╤М╨╛╨╜╤Л, ╨┐╨╡╤А╨╡╨╝╨╡╤И╨░╨╣╤В╨╡. ╨Я╨╛╤Б╨╛╨╗╨╕╤В╨╡, ╨┐╨╛╨┐╨╡╤А╤З╨╕╤В╨╡, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨╗╨╕╤Б╤В╤М╤П ╨▓╨╡╤В╨╛╤З╨║╨╕ ╤В╨╕╨╝╤М╤П╨╜╨░. ╨в╨╛╨╝╨╕╤В╨╡ 3 ╨╝╨╕╨╜╤Г╤В╤Л.\", \"╨Ъ╨░╤А╤В╨╛╤Д╨╡╨╗╤М ╨┤╨╛╤Б╤В╨░╨╜╤М╤В╨╡ ╨╕╨╖ ╨▓╨╛╨┤╤Л, ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╨▓ ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║ ╨║ ╨╗╤Г╨║╤Г ╨╕ ╨│╤А╨╕╨▒╨░╨╝. ╨Ч╨░╨╗╨╡╨╣╤В╨╡ ╨▓╤Б╨╡ ╨╛╨▓╨╛╤Й╨╕ 300╨╝╨╗ ╨▓╨╛╨┤╤Л ╨╕ ╨▓╨░╤А╨╕╤В╨╡ 8 ╨╝╨╕╨╜╤Г╤В.\", \"╨Т╨╗╨╡╨╣╤В╨╡ ╨▓ ╤Б╨╛╤В╨╡╨╣╨╜╨╕╨║ ╤Б╨╗╨╕╨▓╨║╨╕ ╨╕ ╤Б╨╜╨╛╨▓╨░ ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╤Б╤Г╨┐ ╨┤╨╛ ╨║╨╕╨┐╨╡╨╜╨╕╤П. ╨Т╤Л╨║╨╗╤О╤З╨╕╤В╨╡ ╨╜╨░╨│╤А╨╡╨▓ ╨╕ ╨┐╤А╨╛╨▒╨╡╨╣╤В╨╡ ╤Б╤Г╨┐ ╨▒╨╗╨╡╨╜╨┤╨╡╤А╨╛╨╝ ╨┤╨╛ ╤Б╨╛╤Б╤В╨╛╤П╨╜╨╕╤П ╨┐╤О╤А╨╡ ╨╕ ╤Б╨╜╨╛╨▓╨░ ╨┤╨╛╨▓╨╡╨┤╨╕╤В╨╡ ╨┤╨╛ ╨║╨╕╨┐╨╡╨╜╨╕╤П.\", \"╨У╨╛╤В╨╛╨▓╤Л╨╣ ╤Б╤Г╨┐-╨┐╤О╤А╨╡ ╨┐╨╛╨┤╨░╨╣╤В╨╡ ╨┐╨╛╤А╤Ж╨╕╨╛╨╜╨╜╨╛, ╤Г╨║╤А╨░╤Б╤М╤В╨╡ ╤Б╤Г╤Е╨░╤А╨╕╨║╨░╨╝╨╕ ╨╕ ╤В╨╕╨╝╤М╤П╨╜╨╛╨╝.\"]'),(27,'╨Ю╨▓╤Б╤П╨╜╤Л╨╡ ╨▒╨╗╨╕╨╜╤Л','',30,220,'draft','2026-06-05 09:48:53.633476','2026-06-05 09:54:46.768433',3,'[\"╨Т ╨│╨╗╤Г╨▒╨╛╨║╨╛╨╣ ╨╝╨╕╤Б╨║╨╡ ╤В╤Й╨░╤В╨╡╨╗╤М╨╜╨╛ ╤Б╨╛╨╡╨┤╨╕╨╜╨╕╤В╨╡ ╤П╨╣╤Ж╨░, ╨┐╨╡╤А╨▓╤Г╤О ╤З╨░╤Б╤В╤М ╨╝╨╛╨╗╨╛╨║╨░, ╤Б╨░╤Е╨░╤А ╨╕ ╤Б╨╛╨╗╤М. ╨а╨░╨╖╨╝╨╡╤И╨╕╨▓╨░╨╣╤В╨╡ ╤Б╨╝╨╡╤Б╤М ╨▓╨╡╨╜╤З╨╕╨║╨╛╨╝ ╨┤╨╛ ╨┐╨╛╨╗╨╜╨╛╨│╨╛ ╤А╨░╤Б╤В╨▓╨╛╤А╨╡╨╜╨╕╤П ╨▓╤Б╨╡╤Е ╨║╤А╨╕╤Б╤В╨░╨╗╨╗╨╛╨▓ ╤Б╨░╤Е╨░╤А╨░ ╨╕ ╤Б╨╛╨╗╨╕. ╨н╤В╨╛ ╨▓╨░╨╢╨╜╤Л╨╣ ╤Н╤В╨░╨┐, ╤В╨░╨║ ╨║╨░╨║ ╤А╨░╨▓╨╜╨╛╨╝╨╡╤А╨╜╨╛╨╡ ╤А╨░╤Б╨┐╤А╨╡╨┤╨╡╨╗╨╡╨╜╨╕╨╡ ╤Б╨░╤Е╨░╤А╨░ ╨▓ ╨╢╨╕╨┤╨║╨╛╤Б╤В╨╕ ╨▓╨╗╨╕╤П╨╡╤В ╨╜╨░ ╨┐╨╛╤Б╨╗╨╡╨┤╤Г╤О╤Й╨╡╨╡ ╨║╨░╤А╨░╨╝╨╡╨╗╨╕╨╖╨╕╤А╨╛╨▓╨░╨╜╨╕╨╡ ╨║╨╛╤А╨╛╤З╨║╨╕ ╨╜╨░ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╨╡ ╨╕ ╨╛╨▒╨╡╤Б╨┐╨╡╤З╨╕╨▓╨░╨╡╤В ╤Б╨▒╨░╨╗╨░╨╜╤Б╨╕╤А╨╛╨▓╨░╨╜╨╜╤Л╨╣ ╨▓╨║╤Г╤Б ╨║╨░╨╢╨┤╨╛╨│╨╛ ╨╛╨▓╤Б╤П╨╜╨╛╨│╨╛ ╨▒╨╗╨╕╨╜╨░.\", \"╨Ч╨░╤Б╤Л╨┐╤М╤В╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г ╤Б ╨╢╨╕╨┤╨║╨╛╨╣ ╨╛╤Б╨╜╨╛╨▓╤Г ╨┐╤А╨╛╤Б╨╡╤П╨╜╨╜╤Г╤О ╨╛╨▓╤Б╤П╨╜╤Г╤О ╨╝╤Г╨║╤Г ╨▓╨╝╨╡╤Б╤В╨╡ ╤Б ╤А╨░╨╖╤А╤Л╤Е╨╗╨╕╤В╨╡╨╗╨╡╨╝. ╨а╨░╨╖╨╝╨╡╤И╨╕╨▓╨░╨╣╤В╨╡ ╨╝╨░╤Б╤Б╤Г ╨┤╨╛ ╤Б╨╛╤Б╤В╨╛╤П╨╜╨╕╤П ╨╛╨┤╨╜╨╛╤А╨╛╨┤╨╜╨╛╨│╨╛, ╨┤╨╛╤Б╤В╨░╤В╨╛╤З╨╜╨╛ ╨│╤Г╤Б╤В╨╛╨│╨╛ ╤В╨╡╤Б╤В╨░ ╨▒╨╡╨╖ ╨╡╨┤╨╕╨╜╨╛╨│╨╛ ╨║╨╛╨╝╨╛╤З╨║╨░. ╨Я╤А╨╛╤Б╨╡╨╕╨▓╨░╨╜╨╕╨╡ ╨╝╤Г╨║╨╕ ╨╛╨▒╨╛╨│╨░╤Й╨░╨╡╤В ╨╡╨╡ ╨║╨╕╤Б╨╗╨╛╤А╨╛╨┤╨╛╨╝, ╤З╤В╨╛ ╨┤╨╡╨╗╨░╨╡╤В ╨▒╤Г╨┤╤Г╤Й╨╕╨╡ ╨▒╨╗╨╕╨╜╤Л ╨╜╨░ ╨╖╨░╨▓╤В╤А╨░╨║ ╨▒╨╛╨╗╨╡╨╡ ╨▓╨╛╨╖╨┤╤Г╤И╨╜╤Л╨╝╨╕. ╨Э╨░ ╤Н╤В╨╛╨╝ ╤Н╤В╨░╨┐╨╡ ╨║╨╛╨╜╤Б╨╕╤Б╤В╨╡╨╜╤Ж╨╕╤П ╨▒╤Г╨┤╨╡╤В ╨┐╨╗╨╛╤В╨╜╨╛╨╣, ╤З╤В╨╛ ╤П╨▓╨╗╤П╨╡╤В╤Б╤П ╨╜╨╛╤А╨╝╨╛╨╣ ╨┤╨╗╤П ╨┐╤А╨░╨▓╨╕╨╗╤М╨╜╨╛╨│╨╛ ╤А╨╡╤Ж╨╡╨┐╤В╨░.\", \"╨в╨╛╨╜╨║╨╛╨╣ ╤Б╤В╤А╤Г╨╣╨║╨╛╨╣ ╨▓╨╗╨╡╨╣╤В╨╡ ╨▓ ╨╝╨╕╤Б╨║╤Г ╨╛╤Б╤В╨░╨▓╤И╨╡╨╡╤Б╤П ╨╝╨╛╨╗╨╛╨║╨╛, ╨┐╤А╨╛╨┤╨╛╨╗╨╢╨░╤П ╨░╨║╤В╨╕╨▓╨╜╨╛ ╨┐╨╡╤А╨╡╨╝╨╡╤И╨╕╨▓╨░╤В╤М ╨╝╨░╤Б╤Б╤Г. ╨Ч╨░╤В╨╡╨╝ ╨┤╨╛╨▒╨░╨▓╤М╤В╨╡ ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╨╛╨╡ ╨╕╨╗╨╕ ╤А╨░╤Б╤В╨╛╨┐╨╗╨╡╨╜╨╜╨╛╨╡ ╤Б╨╗╨╕╨▓╨╛╤З╨╜╨╛╨╡ ╨╝╨░╤Б╨╗╨╛. ╨Ь╨░╤Б╨╗╨╛ ╨┤╨╡╨╗╨░╨╡╤В ╤В╨╡╤Б╤В╨╛ ╨▒╨╛╨╗╨╡╨╡ ╤Н╨╗╨░╤Б╤В╨╕╤З╨╜╤Л╨╝ ╨╕ ╨┐╤А╨╡╨┤╨╛╤В╨▓╤А╨░╤Й╨░╨╡╤В ╨┐╤А╨╕╨╗╨╕╨┐╨░╨╜╨╕╨╡ ╨║ ╨┐╨╛╨▓╨╡╤А╤Е╨╜╨╛╤Б╤В╨╕ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╤Л. ╨Ф╨░╨╣╤В╨╡ ╨│╨╛╤В╨╛╨▓╨╛╨╝╤Г ╤В╨╡╤Б╤В╤Г ╨┤╨╗╤П ╨╛╨▓╤Б╤П╨╜╤Л╤Е ╨▒╨╗╨╕╨╜╨╛╨▓ ╨┐╨╛╤Б╤В╨╛╤П╤В╤М 10-15 ╨╝╨╕╨╜╤Г╤В. ╨н╤В╨╛ ╨┐╨╛╨╖╨▓╨╛╨╗╨╕╤В ╨╝╤Г╨║╨╡ ╨┐╨╛╨╗╨╜╨╛╤Б╤В╤М╤О ╨│╨╕╨┤╤А╨░╤В╨╕╤А╨╛╨▓╨░╤В╤М╤Б╤П, ╨░ ╨║╨╗╨╡╨╣╨║╨╛╨▓╨╕╨╜╨╡ тАУ ╨░╨║╤В╨╕╨▓╨╕╨╖╨╕╤А╨╛╨▓╨░╤В╤М╤Б╤П.\", \"╨е╨╛╤А╨╛╤И╨╛ ╤А╨░╨╖╨╛╨│╤А╨╡╨╣╤В╨╡ ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╤Г ╨╜╨░ ╤Б╤А╨╡╨┤╨╜╨╡╨╝ ╨╛╨│╨╜╨╡ ╨╕ ╤Б╨╗╨╡╨│╨║╨░ ╤Б╨╝╨░╨╢╤М╤В╨╡ ╨╡╨╡ ╨┐╨╛╨▓╨╡╤А╤Е╨╜╨╛╤Б╤В╤М ╤А╨░╤Б╤В╨╕╤В╨╡╨╗╤М╨╜╤Л╨╝ ╨╝╨░╤Б╨╗╨╛╨╝ ╤Б ╨┐╨╛╨╝╨╛╤Й╤М╤О ╨║╨╕╤Б╤В╨╛╤З╨║╨╕ ╨╕╨╗╨╕ ╤Б╨░╨╗╤Д╨╡╤В╨║╨╕. ╨Ф╨╗╤П ╨║╨░╨╢╨┤╨╛╨│╨╛ ╨▒╨╗╨╕╨╜╨░ ╨╜╨░╨╗╨╕╨▓╨░╨╣╤В╨╡ ╨┐╨╛╨╗╨╛╨▓╨╜╨╕╨║╨╛╨╝ ╨┐╨╛╤А╤Ж╨╕╤О ╤В╨╡╤Б╤В╨░ ╨╕ ╤А╨░╤Б╨┐╤А╨╡╨┤╨╡╨╗╤П╨╣╤В╨╡ ╨╡╨│╨╛ ╨┐╨╛ ╨┤╨╜╤Г, ╨╜╨░╨║╨╗╨╛╨╜╤П╤П ╤Б╨║╨╛╨▓╨╛╤А╨╛╨┤╤Г. ╨Ю╨▒╨╢╨░╤А╨╕╨▓╨░╨╣╤В╨╡ ╤Б ╨╛╨┤╨╜╨╛╨╣ ╤Б╤В╨╛╤А╨╛╨╜╤Л ╨┤╨╛ ╨┐╨╛╤П╨▓╨╗╨╡╨╜╨╕╤П ╨┐╤Г╨╖╤Л╤А╤М╨║╨╛╨▓ ╨╕ ╨╖╨╛╨╗╨╛╤В╨╕╤Б╤В╨╛╨│╨╛ ╨║╤А╨░╤П, ╨╖╨░╤В╨╡╨╝ ╨┐╨╡╤А╨╡╨▓╨╡╤А╨╜╨╕╤В╨╡ ╨╕ ╨╛╨▒╨╢╨░╤А╤М╤В╨╡ ╤Б ╨┤╤А╤Г╨│╨╛╨╣ ╤Б╤В╨╛╤А╨╛╨╜╤Л ╨┤╨╛ ╤А╤Г╨╝╤П╨╜╨╛╨│╨╛ ╤Ж╨▓╨╡╤В╨░.\", \"╨Я╨╛╨┤╨░╨▓╨░╨╣╤В╨╡ ╤В╨╡╨┐╨╗╤Л╨╡ ╨╛╨▓╤Б╤П╨╜╤Л╨╡ ╨▒╨╗╨╕╨╜╤Л ╤Б╤А╨░╨╖╤Г ╨┐╨╛╤Б╨╗╨╡ ╨┐╤А╨╕╨│╨╛╤В╨╛╨▓╨╗╨╡╨╜╨╕╤П, ╤Б╨╛╤Е╤А╨░╨╜╤П╤П ╨╕╤Е ╤В╨╡╨╝╨┐╨╡╤А╨░╤В╤Г╤А╤Г. ╨Ъ╨╗╨░╤Б╤Б╨╕╤З╨╡╤Б╨║╨╕╨╝ ╨╕ ╨▓╨║╤Г╤Б╨╜╤Л╨╝ ╤Б╨╛╤З╨╡╤В╨░╨╜╨╕╨╡╨╝ ╤П╨▓╨╗╤П╨╡╤В╤Б╤П ╨║╨░╤А╨░╨╝╨╡╨╗╤М╨╜╤Л╨╣ ╤Б╨╕╤А╨╛╨┐, ╨║╨╛╤В╨╛╤А╤Л╨╣ ╨╝╨╛╨╢╨╜╨╛ ╨┐╨╛╨╗╨╕╤В╤М ╤Б╨▓╨╡╤А╤Е╤Г. ╨Ф╨╛╨▒╨░╨▓╤М╤В╨╡ ╤В╨╛╨╜╨║╨╕╨╡ ╨╗╨╛╨╝╤В╨╕╨║╨╕ ╤П╨▒╨╗╨╛╨║, ╨╛╨▒╨╢╨░╤А╨╡╨╜╨╜╤Л╤Е ╨╜╨░ ╤Б╨╗╨╕╨▓╨╛╤З╨╜╨╛╨╝ ╨╝╨░╤Б╨╗╨╡ ╤Б ╨║╨╛╤А╨╕╤Ж╨╡╨╣. ╨г╨║╤А╨░╤Б╤М╤В╨╡ ╨▓╨╡╤В╨╛╤З╨║╨╛╨╣ ╤Б╨▓╨╡╨╢╨╡╨╣ ╨╝╤П╤В╤Л ╨┤╨╗╤П ╤Ж╨▓╨╡╤В╨╛╨▓╨╛╨│╨╛ ╨░╨║╤Ж╨╡╨╜╤В╨░ ╨╕ ╤Б╨▓╨╡╨╢╨╡╨│╨╛ ╨░╤А╨╛╨╝╨░╤В╨░. ╨в╨░╨║╨╢╨╡ ╨┐╤А╨╡╨║╤А╨░╤Б╨╜╨╛ ╨┐╨╛╨┤╨╛╨╣╨┤╤Г╤В ╤Б╨▓╨╡╨╢╨╕╨╡ ╤П╨│╨╛╨┤╤Л, ╨▓╨╖╨▒╨╕╤В╤Л╨╡ ╤Б╨╗╨╕╨▓╨║╨╕ ╨╕╨╗╨╕ ╨╗╨╛╨╢╨║╨░ ╨│╤А╨╡╤З╨╡╤Б╨║╨╛╨│╨╛ ╨╣╨╛╨│╤Г╤А╤В╨░.\"]');
/*!40000 ALTER TABLE `recipes_recipe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_recipe_dishtypes`
--

DROP TABLE IF EXISTS `recipes_recipe_dishtypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_recipe_dishtypes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `recipe_id` bigint NOT NULL,
  `dishtype_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `recipes_recipe_dish_types_recipe_id_dishtype_id_c53f2f4a_uniq` (`recipe_id`,`dishtype_id`),
  KEY `recipes_recipe_dish__dishtype_id_0e4571cd_fk_recipes_d` (`dishtype_id`),
  CONSTRAINT `recipes_recipe_dish__dishtype_id_0e4571cd_fk_recipes_d` FOREIGN KEY (`dishtype_id`) REFERENCES `recipes_dishtype` (`id`),
  CONSTRAINT `recipes_recipe_dish__recipe_id_5c217e0f_fk_recipes_r` FOREIGN KEY (`recipe_id`) REFERENCES `recipes_recipe` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_recipe_dishtypes`
--

LOCK TABLES `recipes_recipe_dishtypes` WRITE;
/*!40000 ALTER TABLE `recipes_recipe_dishtypes` DISABLE KEYS */;
INSERT INTO `recipes_recipe_dishtypes` VALUES (1,1,1),(2,2,2),(3,3,3),(4,4,3),(5,5,1),(6,6,2),(7,7,3),(8,8,3),(9,9,1),(10,10,1),(11,11,1),(12,12,3),(13,13,2),(14,14,4),(15,15,5),(16,16,1),(17,17,4),(18,18,6),(19,19,6),(20,20,3),(21,21,3),(22,22,2),(23,23,1),(24,24,1),(25,25,2),(26,26,7);
/*!40000 ALTER TABLE `recipes_recipe_dishtypes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_recipe_equipments`
--

DROP TABLE IF EXISTS `recipes_recipe_equipments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_recipe_equipments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `recipe_id` bigint NOT NULL,
  `equipment_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `recipes_recipe_equipments_recipe_id_equipment_id_8c7bfb9c_uniq` (`recipe_id`,`equipment_id`),
  KEY `recipes_recipe_equip_equipment_id_36639975_fk_recipes_e` (`equipment_id`),
  CONSTRAINT `recipes_recipe_equip_equipment_id_36639975_fk_recipes_e` FOREIGN KEY (`equipment_id`) REFERENCES `recipes_equipment` (`id`),
  CONSTRAINT `recipes_recipe_equip_recipe_id_c4e6b996_fk_recipes_r` FOREIGN KEY (`recipe_id`) REFERENCES `recipes_recipe` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=156 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_recipe_equipments`
--

LOCK TABLES `recipes_recipe_equipments` WRITE;
/*!40000 ALTER TABLE `recipes_recipe_equipments` DISABLE KEYS */;
INSERT INTO `recipes_recipe_equipments` VALUES (1,1,1),(2,1,2),(3,1,3),(4,1,4),(8,2,4),(5,2,5),(6,2,6),(7,2,7),(9,2,8),(10,2,9),(11,3,1),(12,3,2),(13,3,4),(15,3,8),(14,3,10),(16,4,1),(17,4,2),(19,4,3),(20,4,4),(22,4,8),(23,4,9),(21,4,10),(18,4,11),(27,5,1),(28,5,2),(25,5,3),(26,5,4),(29,5,9),(24,5,10),(30,5,12),(31,5,13),(32,6,1),(33,6,2),(34,6,10),(35,7,1),(36,7,2),(37,7,4),(41,7,7),(38,7,14),(39,7,15),(40,7,16),(42,8,1),(43,8,2),(44,8,4),(45,8,17),(46,9,1),(47,9,2),(49,9,3),(48,9,4),(50,9,6),(51,10,1),(52,10,2),(53,10,4),(54,10,11),(55,10,18),(56,10,19),(57,10,20),(58,11,1),(59,11,2),(61,11,10),(60,11,21),(62,11,22),(66,12,1),(67,12,2),(64,12,4),(68,12,9),(63,12,10),(65,12,23),(75,13,1),(76,13,2),(70,13,4),(77,13,10),(71,13,17),(78,13,18),(69,13,24),(72,13,25),(73,13,26),(74,13,27),(80,14,4),(79,14,28),(81,14,29),(82,14,30),(83,14,31),(84,14,32),(88,15,1),(86,15,2),(85,15,4),(87,15,21),(90,15,27),(89,15,33),(91,16,1),(92,16,2),(93,16,4),(95,16,10),(94,16,11),(96,16,20),(98,17,4),(105,17,7),(100,17,12),(97,17,21),(103,17,25),(101,17,32),(99,17,34),(102,17,35),(104,17,36),(106,17,37),(107,18,16),(108,18,38),(109,18,39),(111,19,3),(110,19,21),(113,19,23),(112,19,25),(115,20,1),(114,20,2),(118,20,3),(116,20,4),(117,20,40),(119,20,41),(120,21,4),(122,21,10),(121,21,16),(123,21,20),(127,22,1),(128,22,2),(126,22,9),(124,22,21),(125,22,42),(129,23,1),(130,23,2),(131,23,4),(132,23,10),(133,23,31),(134,23,43),(135,24,1),(136,24,2),(138,24,3),(137,24,4),(142,25,1),(143,25,2),(140,25,4),(141,25,8),(139,25,10),(146,26,1),(145,26,2),(144,26,4),(149,26,18),(147,26,21),(148,26,23),(153,27,4),(150,27,5),(151,27,6),(152,27,7),(154,27,8),(155,27,9);
/*!40000 ALTER TABLE `recipes_recipe_equipments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_recipe_ingredients`
--

DROP TABLE IF EXISTS `recipes_recipe_ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_recipe_ingredients` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `recipe_id` bigint NOT NULL,
  `ingredient_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `recipes_recipe_ingredients_recipe_id_ingredient_id_93859150_uniq` (`recipe_id`,`ingredient_id`),
  KEY `recipes_recipe_ingre_ingredient_id_1dc75f3d_fk_recipes_i` (`ingredient_id`),
  CONSTRAINT `recipes_recipe_ingre_ingredient_id_1dc75f3d_fk_recipes_i` FOREIGN KEY (`ingredient_id`) REFERENCES `recipes_ingredient` (`id`),
  CONSTRAINT `recipes_recipe_ingre_recipe_id_d56e949f_fk_recipes_r` FOREIGN KEY (`recipe_id`) REFERENCES `recipes_recipe` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=325 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_recipe_ingredients`
--

LOCK TABLES `recipes_recipe_ingredients` WRITE;
/*!40000 ALTER TABLE `recipes_recipe_ingredients` DISABLE KEYS */;
INSERT INTO `recipes_recipe_ingredients` VALUES (1,1,1),(2,1,2),(3,1,3),(4,1,4),(5,1,5),(6,1,6),(7,1,7),(8,1,8),(9,1,9),(10,1,10),(15,2,6),(17,2,9),(11,2,11),(12,2,12),(13,2,13),(14,2,14),(16,2,15),(18,3,1),(19,3,2),(22,3,6),(26,3,10),(23,3,13),(20,3,16),(21,3,17),(24,3,18),(25,3,19),(27,3,20),(32,4,1),(31,4,2),(35,4,6),(41,4,15),(36,4,17),(28,4,21),(29,4,22),(30,4,23),(33,4,24),(34,4,25),(37,4,26),(38,4,27),(39,4,28),(40,4,29),(42,4,30),(43,4,31),(54,5,9),(55,5,10),(48,5,17),(44,5,32),(45,5,33),(46,5,34),(47,5,35),(49,5,36),(50,5,37),(51,5,38),(52,5,39),(53,5,40),(56,5,41),(64,6,1),(65,6,6),(66,6,9),(67,6,10),(58,6,13),(61,6,17),(60,6,34),(57,6,42),(59,6,43),(62,6,44),(63,6,45),(70,7,9),(77,7,10),(72,7,13),(68,7,14),(71,7,15),(74,7,38),(69,7,46),(73,7,47),(75,7,48),(76,7,49),(78,7,50),(86,8,16),(82,8,19),(88,8,20),(81,8,48),(79,8,51),(80,8,52),(83,8,53),(84,8,54),(85,8,55),(87,8,56),(89,8,57),(90,9,1),(97,9,9),(98,9,10),(93,9,13),(99,9,44),(91,9,58),(92,9,59),(94,9,60),(95,9,61),(96,9,62),(107,10,9),(108,10,10),(110,10,17),(109,10,50),(100,10,63),(101,10,64),(102,10,65),(103,10,66),(104,10,67),(105,10,68),(106,10,69),(114,11,1),(119,11,6),(117,11,14),(115,11,17),(118,11,47),(111,11,70),(112,11,71),(113,11,72),(116,11,73),(131,12,6),(125,12,9),(134,12,10),(127,12,13),(126,12,17),(123,12,38),(122,12,50),(130,12,68),(121,12,71),(120,12,74),(124,12,75),(128,12,76),(129,12,77),(132,12,78),(133,12,79),(144,13,6),(147,13,11),(139,13,13),(140,13,14),(142,13,15),(145,13,30),(143,13,46),(135,13,80),(136,13,81),(137,13,82),(138,13,83),(141,13,84),(146,13,85),(148,13,86),(154,14,9),(151,14,13),(149,14,14),(150,14,46),(152,14,82),(153,14,87),(155,14,88),(157,15,11),(159,15,15),(156,15,47),(161,15,80),(164,15,81),(163,15,82),(158,15,89),(160,15,90),(162,15,91),(171,16,6),(175,16,9),(176,16,10),(165,16,49),(168,16,67),(169,16,81),(166,16,92),(167,16,93),(170,16,94),(172,16,95),(173,16,96),(174,16,97),(181,17,9),(177,17,11),(178,17,12),(183,17,13),(182,17,14),(179,17,15),(180,17,46),(185,17,47),(184,17,82),(187,17,87),(188,17,90),(186,17,98),(189,18,11),(190,18,99),(191,18,100),(192,18,101),(193,18,102),(194,18,103),(195,19,12),(196,19,15),(197,19,65),(198,19,104),(210,20,2),(205,20,6),(202,20,9),(203,20,10),(214,20,13),(201,20,14),(211,20,17),(204,20,21),(206,20,50),(207,20,65),(212,20,66),(199,20,105),(200,20,106),(208,20,107),(209,20,108),(213,20,109),(215,21,2),(219,21,6),(218,21,9),(216,21,15),(220,21,56),(217,21,110),(221,21,111),(288,22,9),(289,22,11),(290,22,12),(291,22,15),(292,22,84),(293,22,112),(294,22,113),(243,23,6),(244,23,9),(245,23,10),(240,23,16),(242,23,17),(230,23,19),(241,23,20),(236,23,52),(235,23,67),(231,23,68),(232,23,92),(229,23,114),(233,23,115),(234,23,116),(237,23,117),(238,23,118),(239,23,119),(249,24,1),(250,24,9),(251,24,10),(247,24,12),(246,24,14),(252,24,55),(248,24,120),(255,25,46),(253,25,121),(254,25,122),(256,25,123),(257,25,124),(259,26,1),(262,26,6),(265,26,12),(266,26,17),(260,26,22),(264,26,47),(263,26,50),(261,26,70),(258,26,125),(315,27,6),(316,27,9),(317,27,11),(318,27,15),(319,27,81),(320,27,126),(321,27,127),(322,27,128),(323,27,129),(324,27,130);
/*!40000 ALTER TABLE `recipes_recipe_ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_user`
--

DROP TABLE IF EXISTS `recipes_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `email` varchar(254) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `refresh_token` longtext,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_user`
--

LOCK TABLES `recipes_user` WRITE;
/*!40000 ALTER TABLE `recipes_user` DISABLE KEYS */;
INSERT INTO `recipes_user` VALUES (1,'pbkdf2_sha256$1200000$UrXW7w2yALfOTTwyQQzo7U$CiG2g4hqppVhq90ARjDDvjwD22yJ2CyY7OGjW9qPdTs=','2026-11-02 09:36:54.761565',1,'sosindi@yandex.ru','','',1,1,'2026-06-01 14:11:27.591261','sosindi@yandex.ru','2026-06-01 14:11:28.170408',NULL),(2,'pbkdf2_sha256$1200000$w2tl5UX87E90Muqdh4tqN4$bQXf3+V7OgaOhBhyAzPU1BwvTCmU6lqHO3ZNALuBr7g=','2026-06-01 14:15:27.000000',0,'sosindima5@gmail.ru','╨Ф╨╝╨╕╤В╤А╨╕╨╣','╨б╨╛╤Б╨╕╨╜',0,1,'2026-06-01 14:14:32.000000','sosindima5@gmail.ru','2026-06-01 14:15:53.184210',NULL),(3,'pbkdf2_sha256$1200000$8LXcl3a0wA41NQgaZ0EDGY$Eu0zgf/+oy4jTDW2IefX2TwzOF1LZ2rnnx3vBuiFcNs=','2026-06-01 14:16:08.000000',0,'ivanov@gmail.com','╨Ш╨▓╨░╨╜','╨Ш╨▓╨░╨╜╨╛╨▓',0,1,'2026-06-01 14:15:56.000000','ivanov@gmail.com','2026-06-01 14:16:21.024853','eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZXhwIjoxNzgyNzI3MzU0LCJpYXQiOjE3ODE1MTc3NTQsInR5cGUiOiJyZWZyZXNoIn0.f9VkKlIP-yvehZWEEHV3Xsn5F2jnrtFMFUJO_eRuFXo'),(4,'pbkdf2_sha256$1200000$xupE9Zf3XMCYnfqvsoYm6d$8wvq6iMvfMzN4thZ/sy/D018+EZ+m/vizzkzN/iPzOk=',NULL,0,'petrov@example.com','╨Я╨╡╤В╤А','╨Я╨╡╤В╤А╨╛╨▓',0,1,'2026-06-04 08:21:38.636393','petrov@example.com','2026-06-04 08:21:39.477905','eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwiZXhwIjoxNzgxNzcwODk5LCJpYXQiOjE3ODA1NjEyOTksInR5cGUiOiJyZWZyZXNoIn0.GWTbLoqBvDMPAoDP64pNG4n5MXjqd3CtCutGq3L7ITE');
/*!40000 ALTER TABLE `recipes_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_user_groups`
--

DROP TABLE IF EXISTS `recipes_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `recipes_user_groups_user_id_group_id_a993b539_uniq` (`user_id`,`group_id`),
  KEY `recipes_user_groups_group_id_52ca0dcf_fk_auth_group_id` (`group_id`),
  CONSTRAINT `recipes_user_groups_group_id_52ca0dcf_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `recipes_user_groups_user_id_22aee5dd_fk_recipes_user_id` FOREIGN KEY (`user_id`) REFERENCES `recipes_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_user_groups`
--

LOCK TABLES `recipes_user_groups` WRITE;
/*!40000 ALTER TABLE `recipes_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `recipes_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_user_liked_recipes`
--

DROP TABLE IF EXISTS `recipes_user_liked_recipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_user_liked_recipes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `recipe_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `recipes_user_liked_recipes_user_id_recipe_id_1a6ab5f4_uniq` (`user_id`,`recipe_id`),
  KEY `recipes_user_liked_r_recipe_id_896a787b_fk_recipes_r` (`recipe_id`),
  CONSTRAINT `recipes_user_liked_r_recipe_id_896a787b_fk_recipes_r` FOREIGN KEY (`recipe_id`) REFERENCES `recipes_recipe` (`id`),
  CONSTRAINT `recipes_user_liked_recipes_user_id_d7eae67d_fk_recipes_user_id` FOREIGN KEY (`user_id`) REFERENCES `recipes_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_user_liked_recipes`
--

LOCK TABLES `recipes_user_liked_recipes` WRITE;
/*!40000 ALTER TABLE `recipes_user_liked_recipes` DISABLE KEYS */;
INSERT INTO `recipes_user_liked_recipes` VALUES (3,3,22),(10,3,25),(13,3,27);
/*!40000 ALTER TABLE `recipes_user_liked_recipes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes_user_user_permissions`
--

DROP TABLE IF EXISTS `recipes_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `recipes_user_user_permis_user_id_permission_id_07aa1d5b_uniq` (`user_id`,`permission_id`),
  KEY `recipes_user_user_pe_permission_id_1d3e985d_fk_auth_perm` (`permission_id`),
  CONSTRAINT `recipes_user_user_pe_permission_id_1d3e985d_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `recipes_user_user_pe_user_id_c261c96f_fk_recipes_u` FOREIGN KEY (`user_id`) REFERENCES `recipes_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes_user_user_permissions`
--

LOCK TABLES `recipes_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `recipes_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `recipes_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-17 18:25:29
