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
INSERT INTO `recipes_dishtype` VALUES (5,'десерт'),(7,'другое'),(2,'завтрак'),(4,'кондитерские изделия'),(6,'напиток'),(3,'обед'),(1,'ужин');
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
INSERT INTO `recipes_equipment` VALUES (33,'алюминиевые формочки'),(16,'блендер'),(20,'бумажное полотенце'),(7,'венчик'),(39,'высокий бокал'),(27,'горелка'),(1,'доска разделочная'),(35,'жаропрочный коврик'),(3,'кастрюля'),(41,'кисточка кулинарная'),(22,'кокотница'),(34,'кондитерский мешок'),(17,'кулинарное кольцо'),(9,'кулинарные весы'),(42,'ложка'),(8,'лопатка'),(30,'миксер'),(4,'миска'),(2,'нож'),(15,'ножницы'),(43,'овощечистка'),(31,'пергаментная бумага'),(36,'пищевая пленка'),(23,'погружной блендер'),(6,'половник'),(32,'противень'),(12,'силиконовая лопатка'),(25,'сито'),(29,'скалка'),(10,'сковорода'),(5,'сковорода блинная'),(21,'сотейник'),(11,'терка'),(38,'трубочка'),(26,'турка'),(19,'фольга алюминиевая'),(18,'форма для запекания'),(40,'форма для пирога'),(14,'форма из фольги для запекания'),(37,'форма керамическая'),(28,'формочки фигурные сердечко'),(24,'шпажки'),(13,'щипцы кулинарные');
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
INSERT INTO `recipes_ingredient` VALUES (93,'авокадо'),(78,'анчоусы'),(64,'апельсин'),(123,'арахисовая паста'),(45,'баклажан'),(122,'бекон'),(39,'белое сухое вино'),(125,'белый хлеб'),(7,'бульон куринный'),(84,'ванилин'),(90,'ваниль стручковая'),(8,'веточка укропа'),(12,'вода'),(79,'вустерширский соус'),(105,'говядина (вырезка)'),(23,'говядина отварная'),(21,'говяжий бульон'),(77,'горчица столовая'),(124,'джем'),(88,'джем красный ягодный'),(66,'дижонская горчица'),(89,'желатин листовой'),(16,'зеленый лук'),(108,'зира'),(57,'икра красная'),(85,'какао порошок'),(29,'капуста белокачанная'),(130,'карамельный сироп'),(22,'картофель'),(55,'кинза'),(104,'клюква'),(59,'коньяк'),(111,'копченая паприка'),(63,'корень имбиря'),(28,'красный винный уксус'),(36,'красный лук'),(33,'креветки очищенные'),(110,'крупа манная'),(87,'кукурузный крахмал'),(20,'кунжут'),(97,'кунжут черный и белый'),(114,'куриная грудка'),(71,'куриное филе'),(24,'лавровый лист'),(92,'лайм'),(99,'лед'),(119,'лист салатный'),(107,'лук порей'),(1,'лук репчатый'),(32,'макароны'),(52,'маринованный имбирь'),(61,'маринованный перец цицак'),(86,'маршмеллоу'),(40,'масло'),(94,'масло  кунжутное'),(68,'масло оливковое'),(6,'масло растительное'),(46,'масло сливочное'),(60,'масло топленое'),(53,'мвсло кунжутное'),(67,'мед'),(56,'микрозелень'),(11,'молоко'),(2,'морковь'),(14,'мука пшеничная'),(81,'мята'),(126,'овсяная мука'),(112,'овсяные хлопья'),(116,'огурец'),(51,'оливки без косточек'),(37,'орегано'),(62,'паприка'),(4,'перепелинные яйца'),(43,'перец сладкий'),(25,'перец черный горошек'),(10,'перец черный молотый'),(117,'перец чили'),(44,'петрушка'),(75,'пшеничный багет'),(128,'разрыхлитель'),(102,'растворимый кофе'),(18,'рис жасмин отварной'),(65,'розмарин'),(35,'руккола'),(95,'салат айсберг'),(74,'салат романо'),(15,'сахар'),(82,'сахарная пудра'),(91,'свежая голубика'),(80,'свежая клубника'),(41,'свежий базилик'),(26,'свекла'),(47,'сливки'),(103,'сливки взбитые'),(109,'слоеное тесто'),(30,'сметана'),(19,'соевый соус'),(76,'сок лимона'),(9,'соль'),(115,'соус барбекю'),(3,'стебель сельдерея'),(72,'сушеные грибы'),(38,'сыр пармезан'),(73,'сыр твердый'),(83,'творог'),(106,'темное пиво'),(5,'тесто для лапши'),(50,'тимьян'),(54,'томат желтый'),(34,'томат красный'),(27,'томатная паста'),(49,'томаты черри'),(96,'тунец'),(31,'укроп'),(58,'фарш говяжий'),(120,'фарш мясной'),(48,'филе лосося'),(42,'хлеб пшеничный'),(121,'хлеб тостовый'),(69,'цыпленок'),(17,'чеснок'),(70,'шампиньоны'),(98,'шоколад'),(101,'шоколадный сироп'),(100,'эспрессо'),(129,'яблоко'),(113,'ягоды свежие'),(13,'яйцо c1'),(127,'яйцо с1'),(118,'японский майонез');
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
INSERT INTO `recipes_recipe` VALUES (1,'Куринная лапша','',30,43,'published','2025-02-14 15:31:30.658000','2026-06-05 09:26:39.740452',2,'[\"Лук нарубите тонкими перьями.\", \"Морковь и сельдерей нарежьте соломкой.\", \"Отделите варёное куриное мясо от костей и кожи.\", \"Отварные перепелиные яйца почистите и разрежьте пополам.\", \"Раскатайте тесто для лапши в пласт толщиной 3мм, сверните в рулетик и нарежьте в лапшу толщиной 3мм.\", \"В кастрюлю налейте и разогрейте растительное масло. Обжарьте на среднем огне лук, затем морковь и сельдерей. Постоянно помешивайте.\", \"Влейте к овощам бульон, доведите до кипения.\", \"Мелко порубите укроп.\", \"В бульон отправьте курицу, посолите. Аккуратно добавьте лапшу в бульон и варите 2 минуты. Всыпьте укроп и поперчите.\", \"Подавайте бульон порционно, украсьте перепелиными яйцами.\"]'),(2,'Классические блины','',25,217,'published','2025-02-14 15:39:47.193000','2026-06-05 09:26:39.752039',2,'[\"Разбейте яйца в глубокой миске. Добавьте сахар, соль, воду и взбивайте получившуюся массу венчиком.\", \"Добавьте муку.\", \"В ту же миску залейте молоко и масло. Размешивайте до получения однородной массы.\", \"Разогрейте сковороду на среднем огне. Перед жаркой первого блина смажьте сковороду небольшим количеством растительного масла. Жарьте блинчики до получения румяного цвета с обеих сторон.\", \"Подавайте блинчики со сметаной и вареньем или любой другой любимой вами добавкой. По желанию их также можно украсить сахарной пудрой.\"]'),(3,'Жареный рис с яйцом','',30,156,'published','2025-02-14 15:42:08.555000','2026-06-05 09:26:39.759606',3,'[\"Репчатый лук и морковь нарежьте мелким кубиком.\", \"Перья лука мелко нарежьте. Чеснок раздавите плоской частью ножа и мелко нарубите.\", \"На сковороде разогрейте растительное масло, добавьте яйца и, помешивая, обжарьте.\", \"Добавьте к яйцам репчатый лук, морковь, продолжайте обжаривать. После добавьте чеснок, рис и поперчите. Обжаривайте 2 минуты, помешивая.\", \"Влейте в рис соевый соус и добавьте половину зелёного лука.\", \"Готовый рис подавайте горячим, украсьте зелёным луком и кунжутом.\"]'),(4,'Борщ с говядиной','',45,33,'published','2025-02-14 15:42:29.527000','2026-06-05 09:26:39.768773',3,'[\"Налейте бульон в кастрюлю, поставьте на небольшой огонь. Картофель и говядину нарежьте небольшим кубиком.\", \"Морковь и свеклу натрите на крупной тёрке. Лук нашинкуйте на мелкий кубик.\", \"В закипевший бульон добавьте перец, лавровый лист, картофель и мясо.\", \"На сковороду добавьте растительное масло. Пока масло нагревается, натрите зубчик чеснока на мелкой тёрке. Обжарьте морковь, чеснок и лук до золотистости. Посолите и поперчите по вкусу. Зажарку из моркови и чеснока отправьте в бульон.\", \"Отдельно обжарьте свеклу на растительном масле, с добавлением уксуса, чтобы не потерялся свекольный цвет. Капусту тонко нашинкуйте. Посолите, поперчите свеклу, добавьте томатную пасту и отправьте смесь в кастрюлю. Капусту кладите в борщ в последнюю очередь. После добавьте сахар и соль и варите суп на небольшом огне 1 час.\", \"Готовый суп подавайте порционно, со сметаной (рекомендуется использовать сметану жирностью 20%) и веточкой укропа.\"]'),(5,'Паста с креветками','',15,132,'published','2025-02-14 15:42:50.094000','2026-06-05 09:26:39.776611',2,'[\"Подготовьте овощи: лук нарежьте тонкими полукольцами, а чеснок — пластинками толщиной 2-3 мм.\", \"Томаты нарежьте на 6-8 долек и снимите с них кожицу, как на видео. Получившееся филе нарежьте соломкой 5-6 мм.\", \"Очищенные от панциря креветки очистите от внутренностей и разрежьте вдоль. Подготовьте воду для макарон и добавьте соль. Когда вода закипит, засыпьте макароны в кастрюлю и варите на 1 минуту меньше рекомендованного времени, указанного на упаковке.\", \"Разогрейте сковороду, смажьте её маслом для жарки. Обжарьте чеснок в течении 30 секунд, добавьте креветки и лук.\", \"Перемешайте, влейте сухое белое вино и дайте ему выпариться в течение 1 минуты, затем добавьте соль и орегано. После добавьте томаты, прогрейте в течение 20-30 секунд, чтобы томаты не разварились и снимайте с огня.\", \"В кастрюлю налейте и разогрейте растительное масло. Обжарьте на среднем огне лук, затем морковь и сельдерей. Постоянно помешивайте.\", \"В готовый соус выложите пасту, рукколу, а листья базилика нарвите, добавьте в пасту и перемешайте. Чтобы соуса было больше, добавьте немного воды, в которой варилась паста.\", \"Выложите пасту в тарелку с помощью половника и кулинарного пинцета, декорируйте рукколой и свежим базиликом.\"]'),(6,'Шакшука','',20,130,'published','2025-02-14 15:43:11.861000','2026-06-05 09:26:39.787692',3,'[\"Багет нарежьте на ломтики.\", \"Томаты и лук нарежьте мелким кубиком.\", \"Так же мелким кубиком нарежьте болгарский перец, чеснок и баклажан.\", \"На сухой сковороде слегка подсушите хлеб.\", \"На сковороде разогрейте растительное масло и быстро обжарьте сначала лук, после перец и баклажан. Посолите, жарьте 3 минуты, помешивая.\", \"Добавьте к овощам чеснок и томаты, посолите и томите до появления сока.\", \"Сделайте в овощной смеси углубления и вбейте в них яйца. Вмешайте белок в овощную зажарку, не нарушая целостность желтка, поперчите и посолите.\", \"Сервируйте шакшуку порционно. Листья петрушки мелко порубите и украсьте готовое блюдо. Подавайте с хрустящим багетом.\"]'),(7,'Рыбный пирог киш с лососем','',90,361,'published','2025-02-14 15:43:32.541000','2026-06-05 09:26:39.796060',3,'[\"В миске смешайте муку, соль, сахар и охлаждение сливочное масло.\", \"Быстро перетрите все ингредиенты в миске в крошку.\", \"Желток отделите от белка.\", \"Добавьте желток в крошку из муки и тщательно вмешайте. Песочное тесто готово.\", \"В одноразовую форму из фольги отправьте песочное тесто и отформуйте стенки и дно. Это можно делать руками или ложкой.\", \"Аккуратно снимите излишки теста ложкой с верха формы.\", \"Отправьте основу запекаться в духовку при 180 градусах на 10 минут, режим конвекция.\", \"Нарежьте сыр крупным кубиком, переложите в чашу блендера и сделайте крошку.\", \"Томаты черри разрежьте на половинки.\", \"Лосось промокните салфеткой и нарежьте кубиком.\", \"Три яйца разбейте в миску и залейте сливками (можете использовать сливки жирностью 20% или 33%). Посолите и поперчите.\", \"Для начинки: перемешайте молочно-яичную смесь венчиком и всыпьте половину измельченного пармезана.\", \"Добавьте в миску с начинкой рыбу, половину томатов черри и листья веточки тимьяна.\", \"Достаньте из духовки готовую основу для киша.\", \"Залейте основу начинкой. Посыпьте оставшимся пармезаном и выложите сверху оставшиеся половинки томатов.\", \"Запекайте киш на 180 градусах на 20 минут, режим конвекция.\", \"Готовый киш достаньте из духовки. Освободите от одноразовой формы при помощи ножниц.\", \"Готовый киш украсьте тимьяном.\"]'),(8,'Тартар из лосося','',25,132,'published','2025-02-14 15:44:09.212000','2026-06-05 09:26:39.805430',3,'[\"Оливки раздавите пальцами и мелко нарубите. Пару оливок оставьте на декор. Маринованный имбирь мелко нарежьте и отправьте к оливкам.\", \"Лосось разделите на удобные слайсы и каждый ломтик мелко нарежьте, добавьте к имбирю и оливкам. Влейте к рыбе соевый соус и оставьте мариноваться 5 минут.\", \"Томат нарежьте на четвертинки, удалите кожицу ножом. Ложкой удалите из томата семена. Порубите томаты мелким кубиком и отправьте в миску с рыбой.\", \"Кинзу и перья лука мелко нарежьте, добавьте в миску. Полейте кунжутным маслом и перемешайте тартар.\", \"Оливки разрежьте по диагонали, перо лука — на половинки. Готовый тартар переложите на сервировочную тарелку, с помощью металлической формы. Украсьте микрозеленью, оливками, кунжутом, икрой и луком.\"]'),(9,'Кюфта','',40,126,'published','2025-02-14 15:45:04.746000','2026-06-05 09:26:39.812705',2,'[\"Говяжий фарш смешайте с яйцом. Добавьте коньяк, соль, перец, паприку и снова перемешайте.\", \"Лук нарежьте мелким кубиком. Добавьте в фарш.\", \"Поставьте холодную воду в большую кастрюлю на плиту. В миске с холодной водой половником сформируйте шарики. Опустите кюфту в холодную воду и варите 30 минут. После закипания воды - снимите пенку.\", \"Готовую кюфту сервируйте на лаваше, ачаром и перцем цицак. Украсьте петрушкой и топленым маслом.\"]'),(10,'Цыпленок в глазури','',90,243,'published','2025-02-14 15:45:25.336000','2026-06-05 09:26:39.820899',2,'[\"Имбирь очистите и нарежьте соломкой, а затем мелким кубиком.\", \"Натрите к имбирю цедру апельсина, добавьте листья веточки розмарина: целые и измельчённые.\", \"Добавьте к имбирю горчицу, оливковое масло, сок половины апельсина и мёд, перемешайте. Глазурь готова.\", \"Цыплёнка посолите и поперчите снаружи и внутри.\", \"Головки чеснока разрежьте на половины. Часть апельсина нарежьте кружками, а часть - дольками. Выложите на дно жаропрочной формы кружки апельсина, полейте маслом, а по бокам формы выложите чеснок. Цыплёнка фаршируйте долькой апельсина и половиной головки чеснока и положите сверху.\", \"Промокните цыплёнка салфеткой, полейте половиной глазури и выложите рядом дольки апельсина. Сверху на цыплёнка добавьте несколько веточек тимьяна и розмарина.\", \"Накройте форму фольгой и отправьте цыплёнка запекаться на 30 минут при температуре 170 градусов. Затем снимите фольгу, полейте оставшейся глазурью, посыпьте кедровыми орешками и продолжайте запекать цыплёнка ещё 30 минут. Переодически поливайте цыплёнка соком из формы.\", \"С готового цыплёнка снимите тимьян и розмарин, полейте соком из формы, подавайте запеченным чесноком и апельсином. Украсьте зеленью розмарина и тимьяна.\"]'),(11,'Жюльен с курицей и грибами','',45,156,'published','2025-02-14 15:45:46.304000','2026-06-05 09:26:39.829504',2,'[\"Шампиньоны почистите, порубите мелким кубиком.\", \"Поставьте сотейник с водой на плиту, вскипятите воду. В кипящую воду опустите куриное филе, варите 4 минуты.\", \"Сухие грибы порубите в крошку.\", \"Репчатый лук и чеснок нарежьте мелким кубиком.\", \"Филе достаньте из кипятка, нарежьте соломкой, а затем мелким кубиком.\", \"Сыр натрите на мелкой тёрке.\", \"В сотейнике прогрейте муку и сушеные грибы, влейте тонкой струйкой сливки и, постоянно помешивая, доведите массу до загустения. Снимите с огня.\", \"На сковороде разогрейте растительное масло, на небольшом огне доведите лук до прозрачности. Добавьте к луку шампиньоны и чеснок, томите все ингредиенты, помешивая. Посолите. Томите ещё 4 минуты, до полного выпаривания жидкости из грибов.\", \"Добавьте курицу к грибам и луку, томите пару минут.\", \"Соус посолите, соедините с курицей и грибами. Добавьте половину сыра и тщательно перемешайте.\", \"В кокотницы разложите жюльен. Посыпьте сверху сыром и отправьте в разогретую до 180 градусов духовку на 15 минут. Готовый жюльен подавайте горячим.\"]'),(12,'Цезарь классический','',20,176,'published','2025-02-14 15:46:11.198000','2026-06-05 09:26:39.837752',2,'[\"Для приготовления соуса соедините в чаше миксера/блендера все ингредиенты для соуса и измельчите до однородного соуса.\", \"Салат разоберите на листья и промойте, обсушите, а затем нарвите или измельчите ножом на части размером 5 * 5 см.\", \"Куриное филе нарежьте медальонами.\", \"Куриное филе посолите и обжарьте с веткой тимьяна на разогретой сковороде до готовности.\", \"Пармезан натрите на терке или овощечисткой слайсом, пластинками. В подготовленные листья салата добавьте соус и перемешайте, чтобы соус был распределен ровно, при этом не сминая листья салата.\", \"После салат выложите в тарелку, поверх листьев поочерёдно выложите куриное филе и сухарики, сверху посыпьте сыром. По желанию посыпьте черным перцем. Примечание: для приготовления гренок хлеб нарежьте тонкими пластинками 2-3 мм и подсушите в духовке до золотистого цвета, при температуре 180 градусов.\"]'),(13,'Cырники','',60,220,'published','2025-02-14 15:46:43.227000','2026-06-05 09:26:39.845697',3,'[\"Клубнику насадите на шпажки, соберите в букет с мятой и украсьте сахарной пудрой.\", \"Через сито протрите творог (рекомендуется использовать творог жирностью 9%), добавьте 50г сахара, 10г ванилина, муку и желток одного яйца.\", \"Сделайте подпыл из муки. Смажьте руки растительным маслом, возьмите небольшое количество творожной массы и сформируйте сырники (для идеальной формы используйте металлическое кольцо).\", \"На сковороде нагрейте растительное и сливочное масла. Обжарьте сырники до золотистости.\", \"Выложите сырники в жаропрочную форму и запекайте в духовке, разогретой до 170 градусов, 10 минут.\", \"Сварите какао. В турке смешайте какао, сахар, ванилин и молоко. Хорошо перемешайте и доведите до лёгкого кипения.\", \"Какао перелейте в красивую кружку, сверху на какао выложите маршмеллоу. Обожгите зефир горелкой.\", \"На сервировочную тарелку выложите сырники и сметану (рекомендуется использовать сметану жирностью 25-30%). Украсьте сахарной пудрой и веточкой мяты.\", \"Подавайте какао, сырники, клубничный букет и поздравляйте любимую.\"]'),(14,'Печеньки-сердечки','',30,388,'published','2025-02-14 15:49:56.795000','2026-06-05 09:26:39.854997',3,'[\"В миске смешайте миксером мягкое сливочное масло, сахарную пудру.\", \"Вбейте одно яйцо и снова смешайте миксером.\", \"Просейте муку и крахмал к маслу и яйцу.\", \"Вымешайте тесто в миске. При необходимости добавьте еще муки.\", \"Сделайте на столе подпыл из муки и раскатайте тесто в тонкий пласт.\", \"Вырежьте металической формой сердечки и удалите лишнее тесто.\", \"Застелите пергаментом противень. Выложите сердечки из теста.\", \"Заполните пустое сердечко джемом. Выпекайте печенья 12 минут в разогретой до 180 градусов духовке.\", \"Готовое печенье слегка остудите и угощайте любимых.\"]'),(15,'Панна Котта','',90,277,'published','2025-02-14 15:50:49.135000','2026-06-05 09:26:39.862786',2,'[\"Стручок ванили разрежьте вдоль.\", \"В сотейник налейте сливки (рекомендуется использовать сливки жирностью 33%) и молоко, добавьте ваниль и сахар. Перемешайте и поставьте на небольшой огонь.\", \"Желатин замочите холодной водой и оставьте набухать 15 минут.\", \"Нарежьте клубнику небольшим кубиком. Голубику нарежьте на половинки. Добавьте к ягодам сахарную пудру 5г и пару листочков мяты, перемешайте.\", \"Отожмите желатин от лишней влаги, добавьте в сотейник к молоку и сливкам, перемешайте до полного растворения желатина и снимите сотейник с огня.\", \"Уберите стебли ванили. Разлейте молочную смесь по формочкам и уберите в холодильник до полного застывания.\", \"Нагрейте формочку горелкой, извлеките панна-котту. Украсьте ягодами, сахарной пудрой и листиком мяты.\"]'),(16,'Стейк из тунца с авокадо','',15,127,'published','2025-02-14 15:51:15.855000','2026-06-05 09:26:39.869592',2,'[\"Томаты черри нарежьте на половинки. Снимите цедру с лайма. Из лайма выдавите сок в две разные миски.\", \"Авокадо разрежьте на четвертинки, удалите косточку, нарежьте средним кубиком и отправьте в одну из мисок с соком лайма.\", \"Для заправки смешайте: сок лайма, мёд, цедру лайма, кунжутное и растительное масло. Посолите, поперчите.\", \"Листья мяты мелко нарубите и добавите к соусу.\", \"Салат айсберг нарвите руками в миску, добавьте томаты черри, авокадо, посолите, поперчите, влейте заправку, перемешайте.\"]'),(17,'Эклеры','',60,356,'published','2025-02-14 15:52:00.824000','2026-06-05 09:26:39.875491',3,'[\"В сотейнике смешайте молоко, воду, сахар, соль, сливочное масло.\", \"Нагрейте, доведите смесь до бурного кипения и быстро всыпьте всю муку и тщательно размешивайте лопаткой 3 минуты.\", \"Переложите тесто в миску и дайте немного остыть.\", \"Вводите яйца в тесто по одному, тщательно размешивая после каждого. Должно получиться глянцевое тесто.\", \"Готовое тесто переложите в кондитерский мешок, охладите и используйте для выпечки.\", \"Отсадите эклеры из заварного теста на жаропрочный коврик. Присыпьте эклеры сахарной пудрой. Выпекайте эклеры в разогретой до 180 градусов духовке до золотистой корочки.\", \"Для заварного крема: желтки отделите от белков.\", \"К желткам добавьте сахар, крахмал и хорошо перемешайте.\", \"Молоко налейте в сотейник, добавьте семечки половины стручка ванили. Молоко с ванилью доведите до кипения.\", \"Влейте молоко в яичную смесь тонкой струйкой.\", \"Перелейте полученную смесь в сотейник и нагревайте крем, постоянно помешивая венчиком. Крем доведите до кипения, продолжайте помешивать.\", \"Переложите в миску. Добавьте в крем сливочное масло, размешайте. Готовый крем накройте пленкой «в контакт», уберите в холодильник до полного остывания.\", \"Готовые эклеры остудите. Проделайте отверстия.\", \"Крем переложите в кондитерский мешок. Заполните эклеры кремом.\", \"В сотейнике разогрейте сливки и вылейте в миску. Добавьте к сливкам шоколад и размешайте венчиком до однородности. Ганаш готов.\", \"Окуните эклеры в ганаш и оставьте застывать. Подавайте эклеры охлажденными.\"]'),(18,'Фраппучино','',10,81,'published','2025-02-14 15:52:18.211000','2026-06-05 09:26:39.888797',2,'[\"В чашу блендера поместите: 70г льда, холодное молоко, холодное эспрессо, растворимый кофе, сироп.\", \"Взбейте до однородности, 2-3 минуты, на максимальной скорости.\", \"В стакан для подачи добавьте лед. Влейте фраппучино и украсьте взбитыми сливками.\", \"Подавайте кофе с трубочкой, украсьте гранулами растворимого кофе.\"]'),(19,'Клюквенный морс','',60,35,'published','2025-02-14 15:52:33.147000','2026-06-05 09:26:39.896671',2,'[\"В сотейник влейте 500мл воды, всыпьте сахар. С пяти веточек розмарина снимите листья и отправьте в сотейник. Варите до растворения сахара и закипания.\", \"В кастрюлю влейте 2л воды, добавьте клюкву и варите до закипания.\", \"Через сито влейте воду с розмарином в воду с клюквой, продолжайте варить морс.\", \"Погружным блендером пробейте морс и добавьте веточку розмарина. Охладите морс.\", \"Процедите морс через сито и подавайте. При подаче украсьте веточкой розмарина.\"]'),(20,'Мясной пирог с пивом','',150,267,'published','2025-02-14 15:52:55.597000','2026-06-05 09:26:39.904422',3,'[\"Порей и морковь крупно нарежьте.\", \"Чеснок нарубите на небольшие кусочки.\", \"Вырезку нарежьте бруском, а затем кубиком.\", \"Растительное масло нагрейте в кастрюле, добавьте мясо и слегка обжарьте со всех сторон.\", \"Добавьте к мясу чеснок, морковь. Перемешайте и обжаривайте 3 минуты.\", \"Добавьте в кастрюлю лук, зиру и снова перемешайте.\", \"Влейте в кастрюлю говяжий бульон и пиво.\", \"Добавьте горчицу и перемешайте.\", \"Добавьте веточку тимьяна и розмарина. Доведите смесь до кипения и уменьшите огонь. Томите 1,5 часа под крышкой.\", \"В готовое рагу всыпьте муку и перемешайте. Проварите до загустения. Посолите и поперчите.\", \"Слоеное тесто заранее разморозьте, выложите в жаропрочную форму, формируя дно и бортики.\", \"Переложите в форму с тестом мясную начинку.\", \"Яйцо разбейте в небольшую миску и перемешайте, смажьте края теста.\", \"Накройте пирог вторым куском теста. Срежьте лишнее тесто.\", \"Залепите края и смажьте пирог яйцом.\", \"Отправьте пирог выпекаться в разогретой до 180 градусов духовке, 15 минут в режиме конвекция.\", \"Готовому пирогу дайте немного остыть и подавайте к столу.\"]'),(21,'Морковные котлеты','',95,149,'published','2025-02-14 15:53:08.954000','2026-06-05 09:26:39.913728',2,'[\"Морковь заранее очистите, отварите и остудите. Пюрируйте блендером.\", \"Переложите пюре в миску, добавьте 3/4 манной крупы, соль, сахар. Перемешайте и оставьте на 20 минут.\", \"Сформируйте котлеты и обваляйте в манке.\", \"На сковороде разогрейте масло, обжарьте котлеты до золотистости.\", \"Готовые котлеты обсушите от масла салфеткой.\", \"Украсьте микрозеленью, копченой паприкой и подавайте к столу.\"]'),(22,'Овсянка на молоке с ягодами и ванилью','',20,75,'published','2025-02-14 15:53:25.427000','2026-06-05 09:37:58.286193',3,'[\"В сотейник достаточного объема влейте необходимое количество свежего молока и чистой питьевой воды в пропорциях согласно рецепту. Поставьте на средний огонь и доведите смесь до равномерного кипения.  Добавьте ванилин для аромата, небольшую щепотку соли и необходимое количество сахара, тщательно перемешивая до полного растворения всех ингредиентов.\", \"В кипящую молочную основу медленно всыпьте необходимое количество овсяных хлопьев, постоянно помешивая ложкой для предотвращения образования комков.  Уменьшите интенсивность нагрева до минимального уровня и продолжайте варить кашу в течение 7-10 минут, регулярно помешивая до достижения однородной консистенции и полной готовности хлопьев.\", \"Готовую овсяную кашу снимите с огня и дайте настояться под крышкой в течение нескольких минут для раскрытия вкуса.  При подаче разложите кашу по порционным тарелкам и украсьте свежими или размороженными ягодами по сезону, которые можно слегка заглубить в горячую массу для дополнительного аромата.\"]'),(23,'Бургер куринный','',18,175,'published','2025-02-14 15:53:56.864000','2026-06-05 09:26:39.928529',2,'[\"Грудку нарежьте на тонкие ломтики, замаринуйте в оливковом масле, 30мл соевого соуса, в соке четверти лайма и соусе барбекю.\", \"Огурец нарежьте тонкими ломтиками овощечисткой. Добавьте оливковое масло, маринованный имбирь, перец чили и нарезанный слайсами чеснок.\", \"Добавьте нарезанные перья зеленого лука, кунжут, 15мл соевого соуса и сок четверти лайма. По желанию можете добавить мед. Посолите, тщательно отбейте и оставьте мариноваться.\", \"На сковороде разогрейте растительное масло и обжарьте курицу. Выложите готовую курицу на пергамент и смажьте 15г соуса барбекю\", \"Булочку разрежьте на половины. Обжарьте на сухой сковороде до золотистости.\", \"Смажьте нижнюю половину булочки японским майонезом. Выложите листья салата, курицу, замаринованные огурцы. Смажьте майонезом верхнюю половину булочки и накройте бургер.\", \"Подавайте бургер горячим.\"]'),(24,'Хинкали','',90,180,'published','2025-02-14 15:54:15.197000','2026-06-05 09:26:39.935467',2,'[\"Смешайте муку воду и соль для приготовления теста.\", \"Вымесить тесто руками до тугого состояния.\", \"Заверните тесто в пленку, и оставьте на 30-40 минут.\", \"Для начинки мелко порубите и посолите репчатый лук, и кинзу после чего смешайте их с мясным фаршем, не забудьте добавить немного воды\", \"Тесто толщиной 1,5 см нарежьте на кружки стаканом, после чего тонко раскатайте каждый кружок\", \"В каждый кружок теста положите по 1,5 столовые ложки начинки, после чего поднимите края кружка вверх и соберите гармошкой. Также можете немного повернуть хвостик.\", \"В кипящую хорошо подсоленную воду в кастрюле, положите хинкали. Варите до тех пор пока они не перевернуться хвостиками вниз, после доварите еще 10 минут.\", \"Перед подачей можно присыпать свежемолотым перцем. Кушать хинкали принято руками, браться нужно за хвостики.\"]'),(25,'Сэндвич с беконом','',20,275,'published','2025-02-14 15:55:26.602000','2026-06-05 09:26:39.944056',2,'[\"Разогрейте сковороду, положите в нее бекон и влейте воду, обжарьте бекон до сильного румянца и вытапливания жира.\", \"Готовый бекон выложите на салфетку, чтобы убрать излишки жира.\", \"Хлеб смажьте маслом и выложите на сковороду.\", \"Обжарьте до румяной корочки.\", \"На готовые тосты 2 шт намажьте арахисовую пасту, на оставшиеся 2 шт намажьте джем.\", \"На тосты выложите бекон и соберите сэндвич.\", \"Готовые сэндвичи разрежьте по диагонали и подавайте.\"]'),(26,'Грибной суп-пюре','',40,87,'published','2025-02-17 21:31:15.351000','2026-06-05 09:26:39.950106',2,'[\"Батон нарежьте средним кубиком, отправьте в жаропрочную форму, сбрызните растительным маслом, добавьте рубленный чеснок. Посолите и поперчите. Запекайте до золотистости.\", \"Лук нарежьте тонкими перьями. Картофель нарежьте тонкими полукольцами и поместите в миску с холодной водой. Грибы нарубите тонкими пластинами.\", \"В сотейнике нагрейте растительное масло, добавьте лук и обжарьте минуту, помешивая. К луку отправьте шампиньоны, перемешайте. Посолите, поперчите, добавьте листья веточки тимьяна. Томите 3 минуты.\", \"Картофель достаньте из воды, добавьте в сотейник к луку и грибам. Залейте все овощи 300мл воды и варите 8 минут.\", \"Влейте в сотейник сливки и снова доведите суп до кипения. Выключите нагрев и пробейте суп блендером до состояния пюре и снова доведите до кипения.\", \"Готовый суп-пюре подайте порционно, украсьте сухариками и тимьяном.\"]'),(27,'Овсяные блины','',30,220,'draft','2026-06-05 09:48:53.633476','2026-06-05 09:54:46.768433',3,'[\"В глубокой миске тщательно соедините яйца, первую часть молока, сахар и соль. Размешивайте смесь венчиком до полного растворения всех кристаллов сахара и соли. Это важный этап, так как равномерное распределение сахара в жидкости влияет на последующее карамелизирование корочки на сковороде и обеспечивает сбалансированный вкус каждого овсяного блина.\", \"Засыпьте в миску с жидкой основу просеянную овсяную муку вместе с разрыхлителем. Размешивайте массу до состояния однородного, достаточно густого теста без единого комочка. Просеивание муки обогащает ее кислородом, что делает будущие блины на завтрак более воздушными. На этом этапе консистенция будет плотной, что является нормой для правильного рецепта.\", \"Тонкой струйкой влейте в миску оставшееся молоко, продолжая активно перемешивать массу. Затем добавьте растительное или растопленное сливочное масло. Масло делает тесто более эластичным и предотвращает прилипание к поверхности сковороды. Дайте готовому тесту для овсяных блинов постоять 10-15 минут. Это позволит муке полностью гидратироваться, а клейковине – активизироваться.\", \"Хорошо разогрейте сковороду на среднем огне и слегка смажьте ее поверхность растительным маслом с помощью кисточки или салфетки. Для каждого блина наливайте половником порцию теста и распределяйте его по дну, наклоняя сковороду. Обжаривайте с одной стороны до появления пузырьков и золотистого края, затем переверните и обжарьте с другой стороны до румяного цвета.\", \"Подавайте теплые овсяные блины сразу после приготовления, сохраняя их температуру. Классическим и вкусным сочетанием является карамельный сироп, который можно полить сверху. Добавьте тонкие ломтики яблок, обжаренных на сливочном масле с корицей. Украсьте веточкой свежей мяты для цветового акцента и свежего аромата. Также прекрасно подойдут свежие ягоды, взбитые сливки или ложка греческого йогурта.\"]');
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
INSERT INTO `recipes_user` VALUES (1,'pbkdf2_sha256$1200000$UrXW7w2yALfOTTwyQQzo7U$CiG2g4hqppVhq90ARjDDvjwD22yJ2CyY7OGjW9qPdTs=','2026-11-02 09:36:54.761565',1,'sosindi@yandex.ru','','',1,1,'2026-06-01 14:11:27.591261','sosindi@yandex.ru','2026-06-01 14:11:28.170408',NULL),(2,'pbkdf2_sha256$1200000$w2tl5UX87E90Muqdh4tqN4$bQXf3+V7OgaOhBhyAzPU1BwvTCmU6lqHO3ZNALuBr7g=','2026-06-01 14:15:27.000000',0,'sosindima5@gmail.ru','Дмитрий','Сосин',0,1,'2026-06-01 14:14:32.000000','sosindima5@gmail.ru','2026-06-01 14:15:53.184210',NULL),(3,'pbkdf2_sha256$1200000$8LXcl3a0wA41NQgaZ0EDGY$Eu0zgf/+oy4jTDW2IefX2TwzOF1LZ2rnnx3vBuiFcNs=','2026-06-01 14:16:08.000000',0,'ivanov@gmail.com','Иван','Иванов',0,1,'2026-06-01 14:15:56.000000','ivanov@gmail.com','2026-06-01 14:16:21.024853','eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZXhwIjoxNzgyNzI3MzU0LCJpYXQiOjE3ODE1MTc3NTQsInR5cGUiOiJyZWZyZXNoIn0.f9VkKlIP-yvehZWEEHV3Xsn5F2jnrtFMFUJO_eRuFXo'),(4,'pbkdf2_sha256$1200000$xupE9Zf3XMCYnfqvsoYm6d$8wvq6iMvfMzN4thZ/sy/D018+EZ+m/vizzkzN/iPzOk=',NULL,0,'petrov@example.com','Петр','Петров',0,1,'2026-06-04 08:21:38.636393','petrov@example.com','2026-06-04 08:21:39.477905','eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwiZXhwIjoxNzgxNzcwODk5LCJpYXQiOjE3ODA1NjEyOTksInR5cGUiOiJyZWZyZXNoIn0.GWTbLoqBvDMPAoDP64pNG4n5MXjqd3CtCutGq3L7ITE');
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
