-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: selfora_db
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
-- Table structure for table `activities`
--

DROP TABLE IF EXISTS `activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activities` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category_id` bigint NOT NULL,
  `title` varchar(150) NOT NULL,
  `title_ta` varchar(150) DEFAULT NULL,
  `target_gender` varchar(20) DEFAULT 'ALL',
  `starting_position` varchar(500) DEFAULT NULL,
  `starting_position_ta` text,
  `description` text,
  `description_ta` text,
  `icon_url` varchar(500) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_act_category` (`category_id`),
  CONSTRAINT `fk_act_category` FOREIGN KEY (`category_id`) REFERENCES `activity_categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activities`
--

LOCK TABLES `activities` WRITE;
/*!40000 ALTER TABLE `activities` DISABLE KEYS */;
INSERT INTO `activities` VALUES (1,1,'T-Shirt','டி-சர்ட்','BOYS','T-shirt is placed in front of the child with the front side facing upward.','டி-சர்ட் குழந்தையின் முன் முன்புறம் மேல்நோக்கி வைக்கப்பட்டுள்ளது.','Putting on a standard round-neck T-shirt step by step.','வட்டக் கழுத்து டி-சர்ட்டை முறையாக அணிதல்.','ic_tshirt',1,'2026-09-28 04:10:49'),(2,1,'Shirt','சட்டை','BOYS','Shirt is placed flat with the front side facing upward and buttons undone. Stand or sit in front of the shirt.','சட்டை பொத்தான்கள் திறக்கப்பட்டு முன்புறம் மேல்நோக்கி வைக்கப்பட்டுள்ளது. சட்டைக்கு முன் நிற்கவும் அல்லது அமரவும்.','Putting on a button-down shirt.','பொத்தான்கள் கொண்ட சட்டையை அணிதல்.','ic_shirt',1,'2026-09-28 04:10:49'),(3,1,'Zip-Up Jacket','ஜிப் ஜாக்கெட்','BOYS','Jacket is placed in front of the child with the front side facing upward and zipper completely open.','ஜாக்கெட் ஜிப் முழுமையாக திறக்கப்பட்டு முன்புறம் மேல்நோக்கி வைக்கப்பட்டுள்ளது.','Donning and zipping a jacket.','ஜிப் கொண்ட ஜாக்கெட்டை அணிந்து ஜிப் போடுதல்.','ic_jacket',1,'2026-09-28 04:10:49'),(4,1,'Undergarment – Vest','உள்ளாடை – பனியன்','BOYS','Child is in a private changing area. The vest is placed within reach with the front side visible.','குழந்தை தனிப்பட்ட உடை மாற்றும் அறையில் உள்ளது. பனியன் முன்புறம் தெரியுமாறு வைக்கப்பட்டுள்ளது.','Putting on an inner vest in a private changing area.','தனிப்பட்ட அறையில் பனியன் உள்ளாடையை அணிதல்.','ic_vest',1,'2026-09-28 04:10:49'),(5,3,'Trousers','கால்சட்டை','BOYS','Trousers are placed flat in front of the child with the waistband open and the front side facing upward.','கால்சட்டை இடுப்புப் பகுதி திறக்கப்பட்டு முன்புறம் மேல்நோக்கி வைக்கப்பட்டுள்ளது.','10 Clinical task-analysis steps for wearing trousers independently.','கால்சட்டை அணியும் 10 படிநிலை பயிற்சிகள்.','ic_trousers',1,'2026-09-28 04:10:49'),(6,3,'Jeans with Zipper','ஜிப் கொண்ட ஜீன்ஸ்','BOYS','Jeans are placed flat with the front side facing upward. The zipper is open and the button is undone.','ஜீன்ஸ் பொத்தான் மற்றும் ஜிப் திறக்கப்பட்டு முன்புறம் மேல்நோக்கி வைக்கப்பட்டுள்ளது.','Donning jeans with button and zipper.','பொத்தான் மற்றும் ஜிப் கொண்ட ஜீன்ஸ் அணிதல்.','ic_jeans',1,'2026-09-28 04:10:49'),(7,3,'Elastic Shorts','எலாஸ்டிக் அரைக்கால் சட்டை','BOYS','Shorts are placed flat with the front side facing upward.','அரைக்கால் சட்டை முன்புறம் மேல்நோக்கி தட்டையாக வைக்கப்பட்டுள்ளது.','Pulling up elastic waistband shorts.','எலாஸ்டிக் இடுப்புப் பட்டை கொண்ட அரைக்கால் சட்டை அணிதல்.','ic_shorts',1,'2026-09-28 04:10:49'),(8,5,'Wearing Socks','காலுறை அணிதல்','ALL','Child is seated safely. Socks are placed in front of the child with the opening facing upward.','குழந்தை பாதுகாப்பாக அமர்ந்துள்ளது. காலுறைகள் திறப்பு மேல்நோக்கி வைக்கப்பட்டுள்ளன.','Putting on left and right socks step by step.','இரு கால்களிலும் காலுறைகளை முறையாக அணிதல்.','ic_socks',1,'2026-09-28 04:10:49'),(9,5,'Velcro Shoes','வெல்க்ரோ காலணிகள்','ALL','Child is seated. Shoes are placed in front with the openings accessible.','குழந்தை அமர்ந்துள்ளது. காலணிகள் முன் வைக்கப்பட்டுள்ளன.','Putting on velcro shoes and securing straps.','வெல்க்ரோ காலணிகளை அணிந்து பட்டையை ஒட்டுதல்.','ic_shoes',1,'2026-09-28 04:10:49'),(10,5,'Shoes with Shoelaces','கயிறு கொண்ட காலணிகள்','ALL','Sit in a stable position. Putting on the shoe.','நிலையாக அமர்ந்து காலணியை அணியத் தொடங்கவும்.','Putting on shoes with laces and tightening.','கயிறு கொண்ட காலணிகளை அணிந்து சரிசெய்தல்.','ic_shoelaces',1,'2026-09-28 04:10:49'),(11,6,'Eating Rice with Gravy/Curry','குழம்பு சாதம் சாப்பிடுதல்','ALL','Child is seated appropriately with a plate of rice and suitable gravy/curry.','குழந்தை தட்டில் சாதம் மற்றும் குழம்புடன் சரியாக அமர்ந்துள்ளது.','Mixing and eating rice with hands.','கையால் சாதமும் குழம்பும் பிசைந்து சாப்பிடுதல்.','ic_eating_hands',1,'2026-09-28 04:10:49'),(12,6,'Eating Breakfast Items with Hands','சிற்றுண்டி சாப்பிடுதல்','ALL','Child is seated appropriately with the breakfast item and suitable accompaniment on the plate. Sit upright at the table.','குழந்தை தட்டில் சிற்றுண்டி மற்றும் சட்னி/சாம்பாருடன் நேராக அமர்ந்துள்ளது.','Breaking and eating idli/dosa/roti with accompaniment.','இட்லி, தோசை, சப்பாத்தி போன்றவற்றை பிய்த்து தொட்டு சாப்பிடுதல்.','ic_breakfast',1,'2026-09-28 04:10:49'),(13,6,'Eating with Spoon','கரண்டியால் சாப்பிடுதல்','ALL','Child is seated upright at a table. Food is placed in a suitable bowl/plate, and a spoon is within reach.','குழந்தை மேஜையில் நேராக அமர்ந்துள்ளது. கிண்ணத்தில் உணவும் கரண்டியும் உள்ளன.','Scooping and eating food with a spoon.','கரண்டியால் உணவை அள்ளி வாயில் வைத்து சாப்பிடுதல்.','ic_spoon',1,'2026-09-28 04:10:49'),(14,7,'Toothbrushing',NULL,'ALL',NULL,NULL,'Brushing teeth step by step independently.',NULL,'ic_brush',0,'2026-11-02 05:33:51'),(15,7,'Handwashing',NULL,'ALL',NULL,NULL,'Washing hands with soap and water step by step.',NULL,'ic_handwashing',0,'2026-11-02 05:33:51'),(16,3,'Undergarment – Briefs','உள்ளாடை – ஜட்டி','BOYS','Child is in a private changing area. Clean underwear is placed within reach.','குழந்தை தனிப்பட்ட உடை மாற்றும் அறையில் உள்ளது. சுத்தமான உள்ளாடை வைக்கப்பட்டுள்ளது.','Putting on briefs in a private changing area.','தனிப்பட்ட அறையில் ஜட்டி உள்ளாடையை அணிதல்.','ic_briefs',1,'2026-11-03 09:20:48'),(17,2,'T-Shirt','டி-சர்ட்','GIRLS','T-shirt is placed flat in front of the child with the front side facing upward. Stand or sit in front of the T-shirt.','டி-சர்ட் முன்புறம் மேல்நோக்கி தட்டையாக வைக்கப்பட்டுள்ளது. அதற்கு முன் நிற்கவும் அல்லது அமரவும்.','Putting on a standard T-shirt for girls.','சிறுமிகளுக்கான டி-சர்ட்டை முறையாக அணிதல்.','ic_tshirt',1,'2026-11-03 09:20:48'),(18,2,'Front-Open Top','முன் திறப்பு மேலாடை','GIRLS','Top is placed flat with the front side facing upward and all buttons undone.','மேலாடை அனைத்து பொத்தான்களும் திறக்கப்பட்டு முன்புறம் மேல்நோக்கி வைக்கப்பட்டுள்ளது.','Putting on a front-open button top.','முன் திறப்பு மற்றும் பொத்தான்கள் கொண்ட மேலாடை அணிதல்.','ic_top',1,'2026-11-03 09:20:48'),(19,2,'Zip-Up Jacket','ஜிப் ஜாக்கெட்','GIRLS','Jacket is placed flat with the front side facing upward and zipper completely open.','ஜாக்கெட் ஜிப் முழுமையாக திறக்கப்பட்டு முன்புறம் மேல்நோக்கி தட்டையாக வைக்கப்பட்டுள்ளது.','Donning and zipping a jacket for girls.','சிறுமிகளுக்கான ஜிப் ஜாக்கெட் அணிந்து ஜிப் போடுதல்.','ic_jacket',1,'2026-11-03 09:20:48'),(20,2,'Pullover Frock','பிராக் கவுன்','GIRLS','Frock is placed flat with the front side facing upward.','பிராக் ஆடை முன்புறம் மேல்நோக்கி தட்டையாக வைக்கப்பட்டுள்ளது.','Putting on a pullover frock.','பிராக் கவுன் ஆடையை அணிதல்.','ic_frock',1,'2026-11-03 09:20:48'),(21,2,'Undergarment – Camisole','உள்ளாடை – கேமிசோல்','GIRLS','Child is in a private changing area. The clean vest/camisole is placed within reach with the front side visible.','குழந்தை தனிப்பட்ட உடை மாற்றும் அறையில் உள்ளது. சுத்தமான கேமிசோல் வைக்கப்பட்டுள்ளது.','Putting on a camisole in a private changing area.','தனிப்பட்ட அறையில் கேமிசோல் உள்சட்டை அணிதல்.','ic_camisole',1,'2026-11-03 09:20:48'),(22,4,'Drawstring Skirt','நாடா பாவாடை','GIRLS','Skirt is placed flat in front of the child with the front side facing upward and the drawstring untied/loose.','பாவாடை நாடா அவிழ்க்கப்பட்டு முன்புறம் மேல்நோக்கி வைக்கப்பட்டுள்ளது.','Donning skirt and tying drawstring knot.','நாடா கொண்ட பாவாடை அணிந்து முடிச்சு போடுதல்.','ic_skirt',1,'2026-11-03 09:20:48'),(23,4,'Elastic Shorts','எலாஸ்டிக் அரைக்கால் சட்டை','GIRLS','Shorts are placed flat with the front side facing upward.','அரைக்கால் சட்டை முன்புறம் மேல்நோக்கி தட்டையாக வைக்கப்பட்டுள்ளது.','Pulling up elastic shorts for girls.','சிறுமிகளுக்கான எலாஸ்டிக் அரைக்கால் சட்டை அணிதல்.','ic_shorts',1,'2026-11-03 09:20:48'),(24,4,'Jeans with Zipper','ஜிப் கொண்ட ஜீன்ஸ்','GIRLS','Jeans are placed flat with the front side facing upward, zipper open, and button undone.','ஜீன்ஸ் ஜிப் மற்றும் பொத்தான் திறக்கப்பட்டு முன்புறம் மேல்நோக்கி வைக்கப்பட்டுள்ளது.','Donning jeans with button and zipper for girls.','சிறுமிகளுக்கான ஜிப் மற்றும் பொத்தான் ஜீன்ஸ் அணிதல்.','ic_jeans',1,'2026-11-03 09:20:48'),(25,4,'Undergarment – Panties/Briefs','உள்ளாடை – பேண்டீஸ்','GIRLS','Child is in a private changing area. Clean underwear is placed within reach.','குழந்தை தனிப்பட்ட உடை மாற்றும் அறையில் உள்ளது. சுத்தமான உள்ளாடை வைக்கப்பட்டுள்ளது.','Putting on panties in a private changing area.','தனிப்பட்ட அறையில் பேண்டீஸ் உள்ளாடையை அணிதல்.','ic_panties',1,'2026-11-03 09:20:48'),(26,5,'Wearing Shoes – Slip-On Shoes','ஸ்லிப்-ஆன் காலணிகள்','ALL','Sit in a stable position and look at the shoes.','நிலையாக அமர்ந்து காலணிகளைப் பார்க்கவும்.','Putting on slip-on shoes without laces or straps.','கயிறு அல்லது பட்டை இல்லாத ஸ்லிப்-ஆன் காலணிகள் அணிதல்.','ic_slipon',1,'2026-11-03 09:20:48'),(27,5,'Shoelace Tying','காலணிக் கயிறு கட்டுதல்','ALL','Find both laces and hold one lace in each hand.','இரண்டு கயிறுகளையும் கண்டுபிடித்து கைகளில் பிடிக்கவும்.','Tying shoe laces with loops and knot.','காலணிக் கயிற்றை சுருக்குப் போட்டு முடிச்சு கட்டுதல்.','ic_shoelaces',1,'2026-11-03 09:20:48');
/*!40000 ALTER TABLE `activities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `activity_categories`
--

DROP TABLE IF EXISTS `activity_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_categories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `sub_category` varchar(100) DEFAULT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_categories`
--

LOCK TABLES `activity_categories` WRITE;
/*!40000 ALTER TABLE `activity_categories` DISABLE KEYS */;
INSERT INTO `activity_categories` VALUES (1,'DRESSING','UPPER_BODY_BOYS','Upper Body Dressing Activities for Boys','2026-09-28 04:10:49'),(2,'DRESSING','UPPER_BODY_GIRLS','Upper Body Dressing Activities for Girls','2026-09-28 04:10:49'),(3,'DRESSING','LOWER_BODY_BOYS','Lower Body Dressing Activities for Boys','2026-09-28 04:10:49'),(4,'DRESSING','LOWER_BODY_GIRLS','Lower Body Dressing Activities for Girls','2026-09-28 04:10:49'),(5,'DRESSING','COMMON','Footwear and Socks ADL Skills','2026-09-28 04:10:49'),(6,'EATING','COMMON','Independent Feeding and Utensil Usage','2026-09-28 04:10:49'),(7,'GROOMING','COMMON','Personal hygiene, handwashing and toothbrushing ADL skills','2026-11-02 05:33:51');
/*!40000 ALTER TABLE `activity_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adaptive_plans`
--

DROP TABLE IF EXISTS `adaptive_plans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adaptive_plans` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `child_id` bigint NOT NULL,
  `therapist_id` bigint NOT NULL,
  `activity_id` bigint NOT NULL,
  `session_id` bigint NOT NULL,
  `current_prompt_level_id` int NOT NULL,
  `target_prompt_level_id` int NOT NULL,
  `target_step_ids` json NOT NULL,
  `clinical_rationale` text,
  `is_confirmed` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_ap_child` (`child_id`),
  KEY `fk_ap_therapist` (`therapist_id`),
  KEY `fk_ap_activity` (`activity_id`),
  KEY `fk_ap_session` (`session_id`),
  KEY `fk_ap_cur_prompt` (`current_prompt_level_id`),
  KEY `fk_ap_tgt_prompt` (`target_prompt_level_id`),
  CONSTRAINT `fk_ap_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`),
  CONSTRAINT `fk_ap_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`),
  CONSTRAINT `fk_ap_cur_prompt` FOREIGN KEY (`current_prompt_level_id`) REFERENCES `prompt_levels` (`id`),
  CONSTRAINT `fk_ap_session` FOREIGN KEY (`session_id`) REFERENCES `therapy_sessions` (`id`),
  CONSTRAINT `fk_ap_tgt_prompt` FOREIGN KEY (`target_prompt_level_id`) REFERENCES `prompt_levels` (`id`),
  CONSTRAINT `fk_ap_therapist` FOREIGN KEY (`therapist_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adaptive_plans`
--

LOCK TABLES `adaptive_plans` WRITE;
/*!40000 ALTER TABLE `adaptive_plans` DISABLE KEYS */;
INSERT INTO `adaptive_plans` VALUES (1,2,2500,17,1,8,0,'[1701, 1702, 1704, 1705, 1706, 1707, 1708, 1709, 1712, 1713, 1714, 1715, 1717, 1718, 1719]','kani performed T-Shirt with 22% independence (4/19 steps independent). Prompt levels used: VISUAL. | Plan: Fade from Not Assessed to Unable on targeted steps during next sessions.',1,'2026-11-17 02:50:36'),(2,2,2500,11,2,4,6,'[1101, 1102, 1104, 1105, 1108, 1109, 1110, 1112, 1114]','kani performed Eating Rice with Gravy/Curry with 35% independence (5/14 steps independent). Prompt levels used: VISUAL. | Plan: Fade from Level 4: Model / Video to Level 3: Verbal Prompt on targeted steps during next sessions.',1,'2026-11-17 22:42:29'),(3,2,2500,10,4,3,2,'[1001, 1002, 1003, 1007, 1008, 1009, 1010, 1011, 1012]','kani performed Shoes with Shoelaces with 30% independence (4/13 steps independent). Prompt levels used: INDEPENDENT. | Plan: Fade from Level 3: Verbal Prompt to Level 2: Gesture Prompt on targeted steps during next sessions.',1,'2026-11-17 22:53:19'),(4,2,2500,17,6,6,1,'[1702, 1703, 1705, 1706, 1708, 1709, 1710, 1713, 1714, 1715, 1716, 1717, 1718, 1719]','kani performed T-Shirt with 26% independence (5/19 steps independent). Prompt levels used: INDEPENDENT. | Plan: Fade from Level 6: Full Physical to Level 5: Partial Physical on targeted steps during next sessions.',1,'2026-12-02 04:04:04'),(5,1,2502,1,7,5,3,'[2, 3, 5, 6, 7, 8, 11, 12, 13, 14, 15, 16, 17, 18, 19]','akash performed T-Shirt with 25% independence (5/20 steps independent). Prompt levels used: INDEPENDENT. | Plan: Fade from Level 5: Partial Physical to Level 4: Model / Video on targeted steps during next sessions.',1,'2026-12-02 04:10:51'),(6,3,2502,17,8,4,3,'[1701, 1702, 1703, 1704, 1705, 1706, 1707, 1708, 1709, 1710, 1711, 1712, 1713, 1714, 1715, 1716, 1717, 1718, 1719]','Priya performed T-Shirt with 0% independence (0/19 steps independent). Prompt levels used: VERBAL. | Plan: Fade from Level 4: Model / Video to Level 3: Verbal Prompt on targeted steps during next sessions.',1,'2026-12-08 01:08:30');
/*!40000 ALTER TABLE `adaptive_plans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment_results`
--

DROP TABLE IF EXISTS `assessment_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment_results` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `assessment_id` bigint NOT NULL,
  `step_id` bigint NOT NULL,
  `baseline_prompt_level_id` int NOT NULL,
  `outcome` varchar(30) NOT NULL,
  `notes` text,
  PRIMARY KEY (`id`),
  KEY `fk_ar_assessment` (`assessment_id`),
  KEY `fk_ar_step` (`step_id`),
  KEY `fk_ar_prompt` (`baseline_prompt_level_id`),
  CONSTRAINT `fk_ar_assessment` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ar_prompt` FOREIGN KEY (`baseline_prompt_level_id`) REFERENCES `prompt_levels` (`id`),
  CONSTRAINT `fk_ar_step` FOREIGN KEY (`step_id`) REFERENCES `task_steps` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_results`
--

LOCK TABLES `assessment_results` WRITE;
/*!40000 ALTER TABLE `assessment_results` DISABLE KEYS */;
/*!40000 ALTER TABLE `assessment_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessments`
--

DROP TABLE IF EXISTS `assessments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `child_id` bigint NOT NULL,
  `therapist_id` bigint NOT NULL,
  `activity_id` bigint NOT NULL,
  `assessment_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `notes` text,
  PRIMARY KEY (`id`),
  KEY `fk_ass_child` (`child_id`),
  KEY `fk_ass_therapist` (`therapist_id`),
  KEY `fk_ass_activity` (`activity_id`),
  CONSTRAINT `fk_ass_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`),
  CONSTRAINT `fk_ass_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`),
  CONSTRAINT `fk_ass_therapist` FOREIGN KEY (`therapist_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessments`
--

LOCK TABLES `assessments` WRITE;
/*!40000 ALTER TABLE `assessments` DISABLE KEYS */;
/*!40000 ALTER TABLE `assessments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `actor_id` bigint DEFAULT NULL,
  `actor_role` varchar(50) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `affected_entity` varchar(100) DEFAULT NULL,
  `change_summary` text,
  `timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_al_actor` (`actor_id`),
  KEY `idx_audit_logs_timestamp` (`timestamp`),
  KEY `idx_audit_logs_action` (`action`),
  CONSTRAINT `fk_al_actor` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=114 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (109,4,'ROLE_SUPER_ADMIN','DEACTIVATE_CAREGIVER','Caregiver ID: 2501','Updated active status to: false','2026-11-17 00:38:28'),(110,4,'ROLE_SUPER_ADMIN','ACTIVATE_CAREGIVER','Caregiver ID: 2501','Updated active status to: true','2026-11-17 00:38:34'),(111,4,'ROLE_SUPER_ADMIN','CREATE_THERAPIST','Therapist ID: 2502','Created therapist: Layn','2026-11-17 00:39:40'),(112,4,'ROLE_SUPER_ADMIN','DEACTIVATE_THERAPIST','Therapist ID: 2502','Updated active status to: false','2026-11-17 02:21:41'),(113,4,'ROLE_SUPER_ADMIN','ACTIVATE_THERAPIST','Therapist ID: 2502','Updated active status to: true','2026-11-17 02:23:17');
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `caregiver_children`
--

DROP TABLE IF EXISTS `caregiver_children`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caregiver_children` (
  `caregiver_id` bigint NOT NULL,
  `child_id` bigint NOT NULL,
  `relationship` varchar(50) DEFAULT 'PARENT',
  PRIMARY KEY (`caregiver_id`,`child_id`),
  KEY `fk_cc_child` (`child_id`),
  CONSTRAINT `fk_cc_caregiver` FOREIGN KEY (`caregiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cc_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caregiver_children`
--

LOCK TABLES `caregiver_children` WRITE;
/*!40000 ALTER TABLE `caregiver_children` DISABLE KEYS */;
INSERT INTO `caregiver_children` VALUES (2503,1,'Mother'),(2504,2,'Guardian'),(2505,3,'Mother');
/*!40000 ALTER TABLE `caregiver_children` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `caregiver_practice_sessions`
--

DROP TABLE IF EXISTS `caregiver_practice_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caregiver_practice_sessions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `home_program_id` bigint NOT NULL,
  `child_id` bigint NOT NULL,
  `caregiver_id` bigint NOT NULL,
  `activity_id` bigint NOT NULL,
  `practice_date` date NOT NULL,
  `duration_minutes` int NOT NULL DEFAULT '15',
  `caregiver_notes` text,
  `status` varchar(30) NOT NULL DEFAULT 'SUBMITTED',
  `submitted_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `reviewing_therapist_id` bigint DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `therapist_feedback` text,
  `flagged_for_followup` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `client_session_id` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_cps_program` (`home_program_id`),
  KEY `fk_cps_child` (`child_id`),
  KEY `fk_cps_caregiver` (`caregiver_id`),
  KEY `fk_cps_activity` (`activity_id`),
  KEY `fk_cps_therapist` (`reviewing_therapist_id`),
  CONSTRAINT `fk_cps_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`),
  CONSTRAINT `fk_cps_caregiver` FOREIGN KEY (`caregiver_id`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_cps_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`),
  CONSTRAINT `fk_cps_program` FOREIGN KEY (`home_program_id`) REFERENCES `home_programs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cps_therapist` FOREIGN KEY (`reviewing_therapist_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caregiver_practice_sessions`
--

LOCK TABLES `caregiver_practice_sessions` WRITE;
/*!40000 ALTER TABLE `caregiver_practice_sessions` DISABLE KEYS */;
INSERT INTO `caregiver_practice_sessions` VALUES (1,1,2,2504,17,'2026-11-17',15,'Home practice completed successfully.','REVIEWED','2026-11-17 03:09:06',2500,'2026-11-17 05:16:44','nize',0,'2026-11-17 03:09:06','68234c93-bc73-4df2-aa7c-b897ab922740'),(2,2,2,2504,8,'2026-11-17',15,'Home practice completed successfully.','REVIEWED','2026-11-17 05:15:40',2500,'2026-11-17 05:16:37','good',0,'2026-11-17 05:15:40','22f6640d-af8c-4a12-a66b-8957a065138c'),(3,1,2,2504,17,'2026-11-18',15,'Home practice completed successfully.','SUBMITTED','2026-11-17 23:38:51',NULL,NULL,NULL,0,'2026-11-17 23:38:51','68f6b126-613b-4881-a7f3-b70b6fbdd6de'),(4,6,1,2503,1,'2026-12-02',15,'Home practice completed successfully.','REVIEWED','2026-12-02 04:13:45',2502,'2026-12-02 04:15:11','ok good',0,'2026-12-02 04:13:45','69d5bcf1-3802-43ce-be40-ffa330b48a4a'),(5,7,3,2505,17,'2026-12-08',15,'Home practice completed successfully.','REVIEWED','2026-12-08 01:10:32',2502,'2026-12-08 01:11:21','good',0,'2026-12-08 01:10:32','1417c516-18f4-4b9c-a823-39dc1c9c7ca0');
/*!40000 ALTER TABLE `caregiver_practice_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `caregiver_practice_step_results`
--

DROP TABLE IF EXISTS `caregiver_practice_step_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caregiver_practice_step_results` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `practice_session_id` bigint NOT NULL,
  `step_id` bigint NOT NULL,
  `outcome` varchar(50) NOT NULL,
  `observation` text,
  PRIMARY KEY (`id`),
  KEY `fk_cpsr_session` (`practice_session_id`),
  KEY `fk_cpsr_step` (`step_id`),
  CONSTRAINT `fk_cpsr_session` FOREIGN KEY (`practice_session_id`) REFERENCES `caregiver_practice_sessions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cpsr_step` FOREIGN KEY (`step_id`) REFERENCES `task_steps` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caregiver_practice_step_results`
--

LOCK TABLES `caregiver_practice_step_results` WRITE;
/*!40000 ALTER TABLE `caregiver_practice_step_results` DISABLE KEYS */;
INSERT INTO `caregiver_practice_step_results` VALUES (1,1,1701,'NOT_PRACTISED',''),(2,1,1702,'LITTLE_HELP',''),(3,1,1703,'LITTLE_HELP',''),(4,1,1704,'LITTLE_HELP',''),(5,1,1705,'LITTLE_HELP',''),(6,1,1706,'LITTLE_HELP',''),(7,1,1707,'LOT_HELP',''),(8,1,1708,'COULD_NOT_COMPLETE',''),(9,1,1709,'LITTLE_HELP',''),(10,1,1710,'LITTLE_HELP',''),(11,1,1711,'INDEPENDENT',''),(12,1,1712,'INDEPENDENT',''),(13,1,1713,'INDEPENDENT',''),(14,1,1714,'INDEPENDENT',''),(15,1,1715,'INDEPENDENT',''),(16,1,1716,'LITTLE_HELP',''),(17,1,1717,'LITTLE_HELP',''),(18,1,1718,'INDEPENDENT',''),(19,1,1719,'INDEPENDENT',''),(20,2,801,'INDEPENDENT',''),(21,2,802,'INDEPENDENT',''),(22,3,1702,'NOT_PRACTISED',''),(23,3,1704,'LOT_HELP',''),(24,3,1706,'LOT_HELP',''),(25,3,1707,'INDEPENDENT',''),(26,3,1708,'INDEPENDENT',''),(27,3,1709,'INDEPENDENT',''),(28,3,1710,'INDEPENDENT',''),(29,3,1711,'INDEPENDENT',''),(30,3,1712,'INDEPENDENT',''),(31,3,1713,'INDEPENDENT',''),(32,3,1714,'INDEPENDENT',''),(33,3,1715,'INDEPENDENT',''),(34,3,1716,'INDEPENDENT',''),(35,3,1717,'INDEPENDENT',''),(36,3,1718,'INDEPENDENT',''),(37,4,2,'INDEPENDENT',''),(38,4,4,'NOT_PRACTISED',''),(39,4,5,'COULD_NOT_COMPLETE',''),(40,4,7,'LITTLE_HELP',''),(41,4,8,'LOT_HELP',''),(42,4,10,'LOT_HELP',''),(43,4,12,'LOT_HELP',''),(44,4,13,'INDEPENDENT',''),(45,4,15,'INDEPENDENT',''),(46,4,16,'LITTLE_HELP',''),(47,4,17,'COULD_NOT_COMPLETE',''),(48,4,18,'LOT_HELP',''),(49,4,19,'INDEPENDENT',''),(50,4,20,'INDEPENDENT',''),(51,5,1701,'COULD_NOT_COMPLETE',''),(52,5,1702,'INDEPENDENT','');
/*!40000 ALTER TABLE `caregiver_practice_step_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `child_activity_progress`
--

DROP TABLE IF EXISTS `child_activity_progress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `child_activity_progress` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `child_id` bigint NOT NULL,
  `activity_id` bigint NOT NULL,
  `last_step_number` int DEFAULT '1',
  `total_steps_completed` int DEFAULT '0',
  `is_completed` tinyint(1) DEFAULT '0',
  `stars_earned` int DEFAULT '0',
  `last_practiced_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cap_child_activity` (`child_id`,`activity_id`),
  KEY `fk_cap_activity` (`activity_id`),
  CONSTRAINT `fk_cap_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cap_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=814 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `child_activity_progress`
--

LOCK TABLES `child_activity_progress` WRITE;
/*!40000 ALTER TABLE `child_activity_progress` DISABLE KEYS */;
/*!40000 ALTER TABLE `child_activity_progress` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `child_mode_preferences`
--

DROP TABLE IF EXISTS `child_mode_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `child_mode_preferences` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `child_id` bigint NOT NULL,
  `preferred_name` varchar(100) DEFAULT NULL,
  `audio_enabled` tinyint(1) DEFAULT '1',
  `animation_enabled` tinyint(1) DEFAULT '1',
  `reduced_motion` tinyint(1) DEFAULT '0',
  `language` varchar(20) DEFAULT 'EN',
  `reward_sounds` tinyint(1) DEFAULT '1',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `child_id` (`child_id`),
  CONSTRAINT `fk_cmp_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `child_mode_preferences`
--

LOCK TABLES `child_mode_preferences` WRITE;
/*!40000 ALTER TABLE `child_mode_preferences` DISABLE KEYS */;
/*!40000 ALTER TABLE `child_mode_preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `child_rewards`
--

DROP TABLE IF EXISTS `child_rewards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `child_rewards` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `child_id` bigint NOT NULL,
  `badge_type` varchar(50) NOT NULL,
  `badge_title` varchar(100) NOT NULL,
  `badge_icon` varchar(100) DEFAULT NULL,
  `earned_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cr_child_badge` (`child_id`,`badge_type`),
  CONSTRAINT `fk_cr_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `child_rewards`
--

LOCK TABLES `child_rewards` WRITE;
/*!40000 ALTER TABLE `child_rewards` DISABLE KEYS */;
/*!40000 ALTER TABLE `child_rewards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `children`
--

DROP TABLE IF EXISTS `children`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `children` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` varchar(20) NOT NULL,
  `avatar_url` varchar(500) DEFAULT NULL,
  `diagnosis_notes` text,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `children`
--

LOCK TABLES `children` WRITE;
/*!40000 ALTER TABLE `children` DISABLE KEYS */;
INSERT INTO `children` VALUES (1,'akash','','2026-05-14','BOY','ic_avatar_default','testing ',1,'2026-11-17 02:25:33','2026-11-17 02:25:33'),(2,'kani','','2018-05-14','GIRL','ic_avatar_default','Mild ASD, Working on self-care Dressing & Eating ADLs',1,'2026-11-17 02:45:36','2026-11-17 02:45:36'),(3,'Priya','','2018-05-14','GIRL','ic_avatar_default','Mild ASD, Working on self-care Dressing & Eating ADLs',1,'2026-12-08 01:03:37','2026-12-08 01:03:37');
/*!40000 ALTER TABLE `children` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flyway_schema_history`
--

DROP TABLE IF EXISTS `flyway_schema_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flyway_schema_history` (
  `installed_rank` int NOT NULL,
  `version` varchar(50) DEFAULT NULL,
  `description` varchar(200) NOT NULL,
  `type` varchar(20) NOT NULL,
  `script` varchar(1000) NOT NULL,
  `checksum` int DEFAULT NULL,
  `installed_by` varchar(100) NOT NULL,
  `installed_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `execution_time` int NOT NULL,
  `success` tinyint(1) NOT NULL,
  PRIMARY KEY (`installed_rank`),
  KEY `flyway_schema_history_s_idx` (`success`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flyway_schema_history`
--

LOCK TABLES `flyway_schema_history` WRITE;
/*!40000 ALTER TABLE `flyway_schema_history` DISABLE KEYS */;
INSERT INTO `flyway_schema_history` VALUES (1,'1','Initial Schema','SQL','V1__Initial_Schema.sql',2047786707,'root','2026-09-28 04:10:49',835,1),(2,'2','Seed Data','SQL','V2__Seed_Data.sql',295500137,'root','2026-09-28 04:10:49',29,1),(3,'3','Add Must Change Password','SQL','V3__Add_Must_Change_Password.sql',1682021070,'root','2026-10-01 08:53:36',246,1),(4,'4','Stage6 Home Programme','SQL','V4__Stage6_Home_Programme.sql',1597562834,'root','2026-10-03 05:59:22',301,1),(5,'5','Stage6 Prompt Fading And Home Programme','SQL','V5__Stage6_Prompt_Fading_And_Home_Programme.sql',-1613284396,'root','2026-10-03 06:18:24',93,1),(6,'6','Stage7 Child Mode Enhancement','SQL','V6__Stage7_Child_Mode_Enhancement.sql',1257871277,'root','2026-10-03 07:19:58',86,1),(7,'7','Stage7 Fix Child Rewards Columns','SQL','V7__Stage7_Fix_Child_Rewards_Columns.sql',813713180,'root','2026-10-03 07:24:43',68,1),(8,'8','Stage7 Fix All Child Mode Tables','SQL','V8__Stage7_Fix_All_Child_Mode_Tables.sql',2048532379,'root','2026-10-03 07:26:08',229,1),(9,'9','Stage10 Super Admin And Audit Logs','SQL','V9__Stage10_Super_Admin_And_Audit_Logs.sql',-1204799164,'root','2026-10-05 03:13:16',155,1),(10,'10','Add Client Session Id To Caregiver Practice Sessions','SQL','V10__Add_Client_Session_Id_To_Caregiver_Practice_Sessions.sql',-1276117867,'root','2026-10-10 04:35:36',128,1),(11,'11','Add Child Mode Unique Constraints','SQL','V11__Add_Child_Mode_Unique_Constraints.sql',-1730719665,'root','2026-10-10 05:17:38',142,1),(12,'12','Seed ADL Activities And Task Steps','SQL','V12__Seed_ADL_Activities_And_Task_Steps.sql',358012485,'root','2026-11-02 05:33:51',16,1),(13,'13','Seed Handwashing Task Steps','SQL','V13__Seed_Handwashing_Task_Steps.sql',1933158706,'root','2026-11-02 08:16:05',8,1),(14,'14','Add Unable And Not Assessed Prompt Levels','SQL','V14__Add_Unable_And_Not_Assessed_Prompt_Levels.sql',-1212461841,'root','2026-11-02 10:34:18',16,1),(15,'15','Add Gender Dressing And Tamil Translations','SQL','V15__Add_Gender_Dressing_And_Tamil_Translations.sql',2010558638,'root','2026-11-03 09:20:49',1429,1),(16,'16','Seed Female Child For Bilingual Testing','SQL','V16__Seed_Female_Child_For_Bilingual_Testing.sql',1897308583,'root','2026-11-05 03:01:56',25,1),(17,'17','Update Boy Trousers To 10 Steps','SQL','V17__Update_Boy_Trousers_To_10_Steps.sql',456495610,'root','2026-11-10 06:19:28',77,1),(18,'18','Clean Children And Therapists Keep Admin Only','SQL','V18__Clean_Children_And_Therapists_Keep_Admin_Only.sql',-1534733010,'root','2026-11-17 06:07:10',312,1),(19,'19','Add Therapist Professional Profile Fields','SQL','V19__Add_Therapist_Professional_Profile_Fields.sql',303571523,'root','2026-11-17 06:37:46',85,1);
/*!40000 ALTER TABLE `flyway_schema_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `generalization_records`
--

DROP TABLE IF EXISTS `generalization_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `generalization_records` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `performance_record_id` bigint NOT NULL,
  `environment` varchar(50) NOT NULL,
  `recorded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_gen_performance` (`performance_record_id`),
  CONSTRAINT `fk_gen_performance` FOREIGN KEY (`performance_record_id`) REFERENCES `performance_records` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=379 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `generalization_records`
--

LOCK TABLES `generalization_records` WRITE;
/*!40000 ALTER TABLE `generalization_records` DISABLE KEYS */;
INSERT INTO `generalization_records` VALUES (268,1,'CLINIC','2026-11-17 02:47:43'),(269,2,'CLINIC','2026-11-17 02:47:49'),(270,3,'CLINIC','2026-11-17 02:47:53'),(271,4,'CLINIC','2026-11-17 02:47:56'),(272,5,'CLINIC','2026-11-17 02:48:00'),(273,6,'CLINIC','2026-11-17 02:48:03'),(274,7,'CLINIC','2026-11-17 02:48:06'),(275,8,'CLINIC','2026-11-17 02:48:10'),(276,9,'CLINIC','2026-11-17 02:48:15'),(277,10,'CLINIC','2026-11-17 02:48:18'),(278,11,'CLINIC','2026-11-17 02:48:22'),(279,12,'CLINIC','2026-11-17 02:48:25'),(280,13,'CLINIC','2026-11-17 02:48:30'),(281,14,'CLINIC','2026-11-17 02:48:33'),(282,15,'CLINIC','2026-11-17 02:48:36'),(283,16,'CLINIC','2026-11-17 02:48:40'),(284,17,'CLINIC','2026-11-17 02:48:44'),(285,18,'CLINIC','2026-11-17 02:48:48'),(286,19,'CLINIC','2026-11-17 02:48:51'),(287,20,'CLINIC','2026-11-17 22:39:27'),(288,21,'CLINIC','2026-11-17 22:39:31'),(289,22,'CLINIC','2026-11-17 22:39:36'),(290,23,'CLINIC','2026-11-17 22:39:40'),(291,24,'CLINIC','2026-11-17 22:39:43'),(292,25,'CLINIC','2026-11-17 22:39:47'),(293,26,'CLINIC','2026-11-17 22:39:50'),(294,27,'CLINIC','2026-11-17 22:39:54'),(295,28,'CLINIC','2026-11-17 22:39:57'),(296,29,'CLINIC','2026-11-17 22:40:09'),(297,30,'CLINIC','2026-11-17 22:40:12'),(298,31,'CLINIC','2026-11-17 22:40:16'),(299,32,'CLINIC','2026-11-17 22:40:20'),(300,33,'CLINIC','2026-11-17 22:40:23'),(301,34,'CLINIC','2026-11-17 22:43:52'),(302,35,'CLINIC','2026-11-17 22:43:59'),(303,36,'CLINIC','2026-11-17 22:51:19'),(304,37,'CLINIC','2026-11-17 22:51:23'),(305,38,'CLINIC','2026-11-17 22:51:29'),(306,39,'CLINIC','2026-11-17 22:51:32'),(307,40,'CLINIC','2026-11-17 22:51:36'),(308,41,'CLINIC','2026-11-17 22:51:39'),(309,42,'CLINIC','2026-11-17 22:51:44'),(310,43,'CLINIC','2026-11-17 22:51:48'),(311,44,'CLINIC','2026-11-17 22:51:52'),(312,45,'CLINIC','2026-11-17 22:52:45'),(313,46,'CLINIC','2026-11-17 22:52:48'),(314,47,'CLINIC','2026-11-17 22:52:52'),(315,48,'CLINIC','2026-11-17 22:52:59'),(317,50,'CLINIC','2026-12-02 04:02:22'),(318,51,'CLINIC','2026-12-02 04:02:25'),(319,52,'CLINIC','2026-12-02 04:02:29'),(320,53,'CLINIC','2026-12-02 04:02:32'),(321,54,'CLINIC','2026-12-02 04:02:36'),(322,55,'CLINIC','2026-12-02 04:02:39'),(323,56,'CLINIC','2026-12-02 04:02:42'),(324,57,'CLINIC','2026-12-02 04:02:46'),(325,58,'CLINIC','2026-12-02 04:02:49'),(326,59,'CLINIC','2026-12-02 04:02:53'),(327,60,'CLINIC','2026-12-02 04:02:56'),(328,61,'CLINIC','2026-12-02 04:02:59'),(329,62,'CLINIC','2026-12-02 04:03:03'),(330,63,'CLINIC','2026-12-02 04:03:06'),(331,64,'CLINIC','2026-12-02 04:03:09'),(332,65,'CLINIC','2026-12-02 04:03:13'),(333,66,'CLINIC','2026-12-02 04:03:17'),(334,67,'CLINIC','2026-12-02 04:03:22'),(335,68,'CLINIC','2026-12-02 04:03:26'),(336,69,'CLINIC','2026-12-02 04:09:02'),(337,70,'CLINIC','2026-12-02 04:09:05'),(338,71,'CLINIC','2026-12-02 04:09:10'),(339,72,'CLINIC','2026-12-02 04:09:13'),(340,73,'CLINIC','2026-12-02 04:09:16'),(341,74,'CLINIC','2026-12-02 04:09:19'),(342,75,'CLINIC','2026-12-02 04:09:23'),(343,76,'CLINIC','2026-12-02 04:09:26'),(344,77,'CLINIC','2026-12-02 04:09:30'),(345,78,'CLINIC','2026-12-02 04:09:33'),(346,79,'CLINIC','2026-12-02 04:09:36'),(347,80,'CLINIC','2026-12-02 04:09:40'),(348,81,'CLINIC','2026-12-02 04:09:43'),(349,82,'CLINIC','2026-12-02 04:09:47'),(350,83,'CLINIC','2026-12-02 04:09:51'),(351,84,'CLINIC','2026-12-02 04:09:55'),(352,85,'CLINIC','2026-12-02 04:09:59'),(353,86,'CLINIC','2026-12-02 04:10:03'),(354,87,'CLINIC','2026-12-02 04:10:07'),(355,88,'CLINIC','2026-12-02 04:10:13'),(356,89,'CLINIC','2026-12-08 01:06:11'),(357,90,'CLINIC','2026-12-08 01:06:28'),(358,91,'CLINIC','2026-12-08 01:06:35'),(359,92,'CLINIC','2026-12-08 01:06:40'),(360,93,'CLINIC','2026-12-08 01:06:46'),(361,94,'CLINIC','2026-12-08 01:06:53'),(362,95,'CLINIC','2026-12-08 01:06:56'),(363,96,'CLINIC','2026-12-08 01:07:02'),(364,97,'CLINIC','2026-12-08 01:07:06'),(365,98,'CLINIC','2026-12-08 01:07:09'),(366,99,'CLINIC','2026-12-08 01:07:13'),(367,100,'CLINIC','2026-12-08 01:07:18'),(368,101,'CLINIC','2026-12-08 01:07:21'),(369,102,'CLINIC','2026-12-08 01:07:25'),(370,103,'CLINIC','2026-12-08 01:07:29'),(371,104,'CLINIC','2026-12-08 01:07:32'),(372,105,'CLINIC','2026-12-08 01:07:41'),(373,106,'CLINIC','2026-12-08 01:07:45'),(374,107,'CLINIC','2026-12-08 01:07:49');
/*!40000 ALTER TABLE `generalization_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `home_program_steps`
--

DROP TABLE IF EXISTS `home_program_steps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `home_program_steps` (
  `home_program_id` bigint NOT NULL,
  `step_id` bigint NOT NULL,
  PRIMARY KEY (`home_program_id`,`step_id`),
  KEY `fk_hps_step` (`step_id`),
  CONSTRAINT `fk_hps_program` FOREIGN KEY (`home_program_id`) REFERENCES `home_programs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_hps_step` FOREIGN KEY (`step_id`) REFERENCES `task_steps` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `home_program_steps`
--

LOCK TABLES `home_program_steps` WRITE;
/*!40000 ALTER TABLE `home_program_steps` DISABLE KEYS */;
INSERT INTO `home_program_steps` VALUES (6,2),(6,4),(6,5),(6,7),(6,8),(6,10),(6,12),(6,13),(6,15),(6,16),(6,17),(6,18),(6,19),(6,20),(2,801),(2,802),(3,1101),(3,1102),(3,1103),(3,1104),(3,1105),(3,1106),(3,1107),(3,1108),(3,1109),(3,1110),(3,1111),(3,1112),(4,1701),(7,1701),(1,1702),(4,1702),(5,1702),(7,1702),(4,1703),(5,1703),(1,1704),(4,1704),(4,1705),(5,1705),(1,1706),(4,1706),(1,1707),(4,1707),(5,1707),(1,1708),(4,1708),(5,1708),(1,1709),(4,1709),(5,1709),(1,1710),(4,1710),(1,1711),(4,1711),(5,1711),(1,1712),(4,1712),(5,1712),(1,1713),(4,1713),(1,1714),(4,1714),(5,1714),(1,1715),(4,1715),(5,1715),(1,1716),(4,1716),(5,1716),(1,1717),(4,1717),(1,1718),(4,1718),(5,1718),(4,1719),(5,1719);
/*!40000 ALTER TABLE `home_program_steps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `home_programs`
--

DROP TABLE IF EXISTS `home_programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `home_programs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `child_id` bigint NOT NULL,
  `therapist_id` bigint NOT NULL,
  `activity_id` bigint NOT NULL,
  `frequency_per_week` int NOT NULL DEFAULT '3',
  `target_duration_minutes` int DEFAULT '15',
  `target_prompt_level_id` int NOT NULL,
  `goal_statement` text,
  `caregiver_instructions` text,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `title` varchar(150) DEFAULT NULL,
  `description` text,
  `status` varchar(30) DEFAULT 'ASSIGNED',
  `priority` varchar(20) DEFAULT 'HIGH',
  `schedule_type` varchar(30) DEFAULT 'DAILY',
  `preferred_time` varchar(30) DEFAULT 'MORNING',
  `step_specific_instructions` text,
  `safety_considerations` text,
  `things_to_avoid` text,
  `encouragement_suggestions` text,
  PRIMARY KEY (`id`),
  KEY `fk_hp_child` (`child_id`),
  KEY `fk_hp_therapist` (`therapist_id`),
  KEY `fk_hp_activity` (`activity_id`),
  KEY `fk_hp_prompt` (`target_prompt_level_id`),
  CONSTRAINT `fk_hp_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`),
  CONSTRAINT `fk_hp_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`),
  CONSTRAINT `fk_hp_prompt` FOREIGN KEY (`target_prompt_level_id`) REFERENCES `prompt_levels` (`id`),
  CONSTRAINT `fk_hp_therapist` FOREIGN KEY (`therapist_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `home_programs`
--

LOCK TABLES `home_programs` WRITE;
/*!40000 ALTER TABLE `home_programs` DISABLE KEYS */;
INSERT INTO `home_programs` VALUES (1,2,2500,17,3,15,3,'Goal: Perform T-Shirt (15 focus steps) with Verbal Prompt during Morning Routine (3x per week).','1. Setup: T-shirt is placed flat in front of the child with the front side facing upward. Stand or sit in front of the T-shirt.\n2. The 5-Second Wait Rule: After giving the initial cue, wait 5–7 seconds before intervening to allow processing time.\n3. Prompt Level: Provide Verbal Prompt only if child pauses or requests help.\n4. Immediate Praise: Praise specific effort enthusiastically upon completion!','2026-11-17','2026-12-01',1,'2026-11-17 02:52:07','T-Shirt Home Practice (GIRL)','Therapist-prescribed ADL home practice.','ACTIVE','HIGH','DAILY','MORNING','Follow visual cues and celebrate independent attempts.','Ensure child is seated comfortably on a stable chair or bed with safe footing. Ensure clothing fits comfortably.','• Do not rush or complete the step for the child.\n• Do not repeat instructions constantly without waiting 5 seconds.\n• Avoid expressing frustration or scolding.\n• Do not jump to full physical assistance immediately.','Enthusiastically praise effort with high-fives and words of encouragement!'),(2,2,2500,8,7,10,0,'Goal: Perform Wearing Socks (2 focus steps) with Independent during Practice Session (7x per week).','1. Setup: Child is seated safely. Socks are placed in front of the child with the opening facing upward.\n2. The 5-Second Wait Rule: After giving the initial cue, wait 5–7 seconds before intervening to allow processing time.\n3. Prompt Level: Provide Independent only if child pauses or requests help.\n4. Immediate Praise: Praise specific effort enthusiastically upon completion!','2026-11-17','2026-12-01',1,'2026-11-17 03:11:11','Wearing Socks Home Practice (GIRL)','Therapist-prescribed ADL home practice.','ACTIVE','HIGH','DAILY','PRACTICE','Follow visual cues and celebrate independent attempts.','Ensure child is seated stably with heels flat on the floor or stool. Check for proper shoe fit and dry soles.','• Do not rush or complete the step for the child.\n• Do not repeat instructions constantly without waiting 5 seconds.\n• Avoid expressing frustration or scolding.\n• Do not jump to full physical assistance immediately.','Enthusiastically praise effort with high-fives and words of encouragement!'),(3,2,2500,11,3,15,3,'Goal: Perform Eating Rice with Gravy/Curry (12 focus steps) with Verbal Prompt during Morning Routine (3x per week).','1. Setup: Child is seated appropriately with a plate of rice and suitable gravy/curry.\n2. The 5-Second Wait Rule: After giving the initial cue, wait 5–7 seconds before intervening to allow processing time.\n3. Prompt Level: Provide Verbal Prompt only if child pauses or requests help.\n4. Immediate Praise: Praise specific effort enthusiastically upon completion!','2026-11-18','2026-12-02',1,'2026-11-17 22:43:00','Eating Rice with Gravy/Curry Home Practice (GIRL)','Therapist-prescribed ADL home practice.','ACTIVE','HIGH','DAILY','MORNING','FOCUS_STEPS:1101,1102,1103,1104,1105,1106,1107,1108,1109,1110,1111,1112','Ensure child is sitting upright with elbows supported on the table. Offer manageable food portions.','• Do not rush or complete the step for the child.\n• Do not repeat instructions constantly without waiting 5 seconds.\n• Avoid expressing frustration or scolding.\n• Do not jump to full physical assistance immediately.','Enthusiastically praise effort with high-fives and words of encouragement!'),(4,2,2500,17,3,15,3,'Goal: Perform T-Shirt (19 focus steps) with Verbal Prompt during Morning Routine (3x per week).','1. Setup: T-shirt is placed flat in front of the child with the front side facing upward. Stand or sit in front of the T-shirt.\n2. The 5-Second Wait Rule: After giving the initial cue, wait 5–7 seconds before intervening to allow processing time.\n3. Prompt Level: Provide Verbal Prompt only if child pauses or requests help.\n4. Immediate Praise: Praise specific effort enthusiastically upon completion!','2026-11-18','2026-12-02',1,'2026-11-17 22:53:24','T-Shirt Home Practice (GIRL)','Therapist-prescribed ADL home practice.','ACTIVE','HIGH','DAILY','MORNING','FOCUS_STEPS:1701,1702,1703,1704,1705,1706,1707,1708,1709,1710,1711,1712,1713,1714,1715,1716,1717,1718,1719','Ensure child is seated comfortably on a stable chair or bed with safe footing. Ensure clothing fits comfortably.','• Do not rush or complete the step for the child.\n• Do not repeat instructions constantly without waiting 5 seconds.\n• Avoid expressing frustration or scolding.\n• Do not jump to full physical assistance immediately.','Enthusiastically praise effort with high-fives and words of encouragement!'),(5,2,2500,17,7,10,3,'Goal: Perform T-Shirt (13 focus steps) with Verbal Prompt during Morning Routine (7x per week).','1. Setup: T-shirt is placed flat in front of the child with the front side facing upward. Stand or sit in front of the T-shirt.\n2. The 5-Second Wait Rule: After giving the initial cue, wait 5–7 seconds before intervening to allow processing time.\n3. Prompt Level: Provide Verbal Prompt only if child pauses or requests help.\n4. Immediate Praise: Praise specific effort enthusiastically upon completion!','2026-12-02','2026-12-16',1,'2026-12-02 04:04:27','T-Shirt Home Practice (GIRL)','Therapist-prescribed ADL home practice.','ACTIVE','HIGH','DAILY','MORNING','FOCUS_STEPS:1702,1703,1705,1707,1708,1709,1711,1712,1714,1715,1716,1718,1719','Ensure child is seated comfortably on a stable chair or bed with safe footing. Ensure clothing fits comfortably.','• Do not rush or complete the step for the child.\n• Do not repeat instructions constantly without waiting 5 seconds.\n• Avoid expressing frustration or scolding.\n• Do not jump to full physical assistance immediately.','Enthusiastically praise effort with high-fives and words of encouragement!'),(6,1,2502,1,7,10,3,'Goal: Perform T-Shirt (14 focus steps) with Verbal Prompt during Morning Routine (7x per week).','1. Setup: T-shirt is placed in front of the child with the front side facing upward.\n2. The 5-Second Wait Rule: After giving the initial cue, wait 5–7 seconds before intervening to allow processing time.\n3. Prompt Level: Provide Verbal Prompt only if child pauses or requests help.\n4. Immediate Praise: Praise specific effort enthusiastically upon completion!','2026-12-02','2026-12-16',1,'2026-12-02 04:11:15','T-Shirt Home Practice (BOY)','Therapist-prescribed ADL home practice.','ACTIVE','HIGH','DAILY','MORNING','FOCUS_STEPS:2,4,5,7,8,10,12,13,15,16,17,18,19,20','Ensure child is seated comfortably on a stable chair or bed with safe footing. Ensure clothing fits comfortably.','• Do not rush or complete the step for the child.\n• Do not repeat instructions constantly without waiting 5 seconds.\n• Avoid expressing frustration or scolding.\n• Do not jump to full physical assistance immediately.','Enthusiastically praise effort with high-fives and words of encouragement!'),(7,3,2502,17,3,15,3,'Goal: Perform T-Shirt (2 focus steps) with Verbal Prompt during Morning Routine (3x per week).','1. Setup: T-shirt is placed flat in front of the child with the front side facing upward. Stand or sit in front of the T-shirt.\n2. The 5-Second Wait Rule: After giving the initial cue, wait 5–7 seconds before intervening to allow processing time.\n3. Prompt Level: Provide Verbal Prompt only if child pauses or requests help.\n4. Immediate Praise: Praise specific effort enthusiastically upon completion!','2026-12-08','2026-12-22',1,'2026-12-08 01:09:21','T-Shirt Home Practice (GIRL)','Therapist-prescribed ADL home practice.','ACTIVE','HIGH','DAILY','MORNING','FOCUS_STEPS:1701,1702','Ensure child is seated comfortably on a stable chair or bed with safe footing. Ensure clothing fits comfortably.','• Do not rush or complete the step for the child.\n• Do not repeat instructions constantly without waiting 5 seconds.\n• Avoid expressing frustration or scolding.\n• Do not jump to full physical assistance immediately.','Enthusiastically praise effort with high-fives and words of encouragement!');
/*!40000 ALTER TABLE `home_programs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `sender_id` bigint NOT NULL,
  `receiver_id` bigint NOT NULL,
  `child_id` bigint NOT NULL,
  `message_text` text NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `sent_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_msg_sender` (`sender_id`),
  KEY `fk_msg_receiver` (`receiver_id`),
  KEY `fk_msg_child` (`child_id`),
  CONSTRAINT `fk_msg_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`),
  CONSTRAINT `fk_msg_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_msg_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (9,2502,2503,1,'hii',1,'2026-11-17 02:32:41'),(10,2500,2504,2,'hii',1,'2026-11-17 03:03:18'),(11,2500,2504,2,'Try Backward Chaining ?',1,'2026-11-17 23:27:37'),(12,2504,2500,2,'hii',1,'2026-11-17 23:35:31'),(13,2500,2504,2,'Wait 3-5s before next cue ⏱️',0,'2026-11-17 23:37:15'),(14,2500,2504,2,'Try Backward Chaining ?',0,'2026-11-17 23:37:18'),(15,2500,2504,2,'Wait 3-5s before next cue ⏱️',0,'2026-11-17 23:37:19'),(16,2500,2504,2,'Great independent progress! ?',0,'2026-11-17 23:37:21'),(17,2500,2504,2,'Great independent progress! ?',0,'2026-11-17 23:37:23'),(18,2502,2503,1,'i have assigned one program',1,'2026-12-02 04:11:56'),(19,2503,2502,1,'Child completed today\'s steps! ?',0,'2026-12-02 04:12:29');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `micro_skills`
--

DROP TABLE IF EXISTS `micro_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `micro_skills` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `step_id` bigint DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `sequence_order` int NOT NULL,
  `description` text,
  PRIMARY KEY (`id`),
  KEY `fk_micro_step` (`step_id`),
  CONSTRAINT `fk_micro_step` FOREIGN KEY (`step_id`) REFERENCES `task_steps` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `micro_skills`
--

LOCK TABLES `micro_skills` WRITE;
/*!40000 ALTER TABLE `micro_skills` DISABLE KEYS */;
INSERT INTO `micro_skills` VALUES (1,NULL,'BUTTONING - Find button',1,'Locate button on garment'),(2,NULL,'BUTTONING - Find buttonhole',2,'Locate buttonhole opening'),(3,NULL,'BUTTONING - Hold button',3,'Pinch button between thumb and index finger'),(4,NULL,'BUTTONING - Hold buttonhole',4,'Hold fabric around buttonhole'),(5,NULL,'BUTTONING - Push button',5,'Push button half-way through hole'),(6,NULL,'BUTTONING - Pull button through',6,'Grasp button from opposite side and pull'),(7,NULL,'BUTTONING - Check',7,'Verify button is secured'),(8,NULL,'ZIPPER - Find slider',1,'Locate zipper slider at bottom'),(9,NULL,'ZIPPER - Find insertion pin',2,'Locate pin on opposite edge'),(10,NULL,'ZIPPER - Hold slider',3,'Hold slider firmly at base'),(11,NULL,'ZIPPER - Hold pin',4,'Hold insertion pin securely'),(12,NULL,'ZIPPER - Insert pin',5,'Push pin completely into slider socket'),(13,NULL,'ZIPPER - Stabilize garment',6,'Hold bottom fabric firm'),(14,NULL,'ZIPPER - Pull slider upward',7,'Pull zipper tab straight up'),(15,NULL,'ZIPPER - Continue',8,'Zip to desired height'),(16,NULL,'ZIPPER - Release',9,'Let go of zipper tab'),(17,NULL,'ZIPPER - Check',10,'Verify smooth closure'),(18,NULL,'DRAWSTRING - Find strings',1,'Locate left and right drawstring ends'),(19,NULL,'DRAWSTRING - Hold both ends',2,'Hold left end in left hand, right end in right hand'),(20,NULL,'DRAWSTRING - Pull',3,'Pull outward to tighten waist'),(21,NULL,'DRAWSTRING - Cross',4,'Cross left string over right string'),(22,NULL,'DRAWSTRING - Make loop',5,'Form initial crossover loop'),(23,NULL,'DRAWSTRING - Wrap',6,'Wrap one string under'),(24,NULL,'DRAWSTRING - Push through',7,'Tuck string through loop'),(25,NULL,'DRAWSTRING - Pull to secure',8,'Pull both ends tight'),(26,NULL,'DRAWSTRING - Check',9,'Verify comfortable tension'),(27,NULL,'SHOELACES - Find laces',1,'Grasp laces on shoe'),(28,NULL,'SHOELACES - Hold one in each hand',2,'Hold left lace in left hand, right in right hand'),(29,NULL,'SHOELACES - Cross',3,'Cross laces forming an X'),(30,NULL,'SHOELACES - First knot',4,'Pass upper lace under and pull tight'),(31,NULL,'SHOELACES - Make loop',5,'Create first bow loop (bunny ear)'),(32,NULL,'SHOELACES - Wrap',6,'Wrap free lace around loop'),(33,NULL,'SHOELACES - Push through',7,'Push middle of free lace through hole'),(34,NULL,'SHOELACES - Second loop',8,'Grasp second loop'),(35,NULL,'SHOELACES - Pull tight',9,'Pull both loops in opposite directions'),(36,NULL,'SHOELACES - Check',10,'Check knot stability');
/*!40000 ALTER TABLE `micro_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `title` varchar(150) NOT NULL,
  `body` text NOT NULL,
  `type` varchar(50) NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_notif_user` (`user_id`),
  CONSTRAINT `fk_notif_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `performance_records`
--

DROP TABLE IF EXISTS `performance_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `performance_records` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `session_id` bigint NOT NULL,
  `step_id` bigint NOT NULL,
  `prompt_level_id` int NOT NULL,
  `outcome` varchar(30) NOT NULL,
  `attempts` int DEFAULT '1',
  `duration_seconds` int DEFAULT '0',
  `therapist_note` text,
  `caregiver_note` text,
  `recorded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_pr_session` (`session_id`),
  KEY `fk_pr_step` (`step_id`),
  KEY `fk_pr_prompt` (`prompt_level_id`),
  CONSTRAINT `fk_pr_prompt` FOREIGN KEY (`prompt_level_id`) REFERENCES `prompt_levels` (`id`),
  CONSTRAINT `fk_pr_session` FOREIGN KEY (`session_id`) REFERENCES `therapy_sessions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_pr_step` FOREIGN KEY (`step_id`) REFERENCES `task_steps` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `performance_records`
--

LOCK TABLES `performance_records` WRITE;
/*!40000 ALTER TABLE `performance_records` DISABLE KEYS */;
INSERT INTO `performance_records` VALUES (1,1,1701,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:47:43'),(2,1,1702,2,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:47:49'),(3,1,1703,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:47:53'),(4,1,1704,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:47:56'),(5,1,1705,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:00'),(6,1,1706,3,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:03'),(7,1,1707,8,'NOT_ASSESSED',1,15,NULL,NULL,'2026-11-17 02:48:06'),(8,1,1708,6,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:10'),(9,1,1709,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:15'),(10,1,1710,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:18'),(11,1,1711,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:22'),(12,1,1712,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:25'),(13,1,1713,2,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:30'),(14,1,1714,3,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:33'),(15,1,1715,3,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:36'),(16,1,1716,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:40'),(17,1,1717,7,'UNABLE',1,15,NULL,NULL,'2026-11-17 02:48:44'),(18,1,1718,4,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:48'),(19,1,1719,2,'COMPLETED',1,15,NULL,NULL,'2026-11-17 02:48:51'),(20,2,1101,4,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:39:27'),(21,2,1102,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:39:31'),(22,2,1103,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:39:35'),(23,2,1104,2,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:39:40'),(24,2,1105,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:39:43'),(25,2,1106,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:39:47'),(26,2,1107,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:39:50'),(27,2,1108,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:39:54'),(28,2,1109,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:39:57'),(29,2,1110,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:40:09'),(30,2,1111,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:40:12'),(31,2,1112,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:40:16'),(32,2,1113,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:40:20'),(33,2,1114,2,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:40:23'),(34,3,2701,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:43:52'),(35,3,2702,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:43:59'),(36,4,1001,2,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:51:19'),(37,4,1002,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:51:23'),(38,4,1003,3,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:51:29'),(39,4,1004,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:51:32'),(40,4,1005,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:51:36'),(41,4,1006,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:51:39'),(42,4,1007,3,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:51:44'),(43,4,1008,2,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:51:48'),(44,4,1009,2,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:51:52'),(45,4,1010,3,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:52:45'),(46,4,1011,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:52:48'),(47,4,1012,1,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:52:52'),(48,4,1013,0,'COMPLETED',1,15,NULL,NULL,'2026-11-17 22:52:59'),(50,6,1701,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:22'),(51,6,1702,2,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:25'),(52,6,1703,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:29'),(53,6,1704,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:32'),(54,6,1705,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:36'),(55,6,1706,5,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:39'),(56,6,1707,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:42'),(57,6,1708,2,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:46'),(58,6,1709,2,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:49'),(59,6,1710,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:53'),(60,6,1711,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:56'),(61,6,1712,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:02:59'),(62,6,1713,6,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:03:03'),(63,6,1714,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:03:06'),(64,6,1715,4,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:03:09'),(65,6,1716,2,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:03:13'),(66,6,1717,5,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:03:17'),(67,6,1718,5,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:03:22'),(68,6,1719,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:03:26'),(69,7,1,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:02'),(70,7,2,2,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:05'),(71,7,3,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:10'),(72,7,4,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:13'),(73,7,5,2,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:16'),(74,7,6,3,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:19'),(75,7,7,3,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:23'),(76,7,8,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:26'),(77,7,9,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:30'),(78,7,10,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:33'),(79,7,11,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:36'),(80,7,12,5,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:40'),(81,7,13,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:43'),(82,7,14,5,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:47'),(83,7,15,2,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:51'),(84,7,16,5,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:55'),(85,7,17,1,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:09:59'),(86,7,18,5,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:10:03'),(87,7,19,2,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:10:07'),(88,7,20,0,'COMPLETED',1,15,NULL,NULL,'2026-12-02 04:10:13'),(89,8,1701,4,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:06:11'),(90,8,1702,4,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:06:28'),(91,8,1703,4,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:06:35'),(92,8,1704,3,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:06:40'),(93,8,1705,2,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:06:46'),(94,8,1706,3,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:06:53'),(95,8,1707,2,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:06:56'),(96,8,1708,3,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:02'),(97,8,1709,3,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:06'),(98,8,1710,2,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:09'),(99,8,1711,3,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:13'),(100,8,1712,4,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:18'),(101,8,1713,2,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:21'),(102,8,1714,2,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:25'),(103,8,1715,3,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:29'),(104,8,1716,2,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:32'),(105,8,1717,4,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:41'),(106,8,1718,3,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:45'),(107,8,1719,2,'COMPLETED',1,15,NULL,NULL,'2026-12-08 01:07:49');
/*!40000 ALTER TABLE `performance_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programme_notifications`
--

DROP TABLE IF EXISTS `programme_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `programme_notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `title` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `notification_type` varchar(50) NOT NULL,
  `reference_id` bigint DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_pn_user` (`user_id`),
  CONSTRAINT `fk_pn_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=159 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programme_notifications`
--

LOCK TABLES `programme_notifications` WRITE;
/*!40000 ALTER TABLE `programme_notifications` DISABLE KEYS */;
INSERT INTO `programme_notifications` VALUES (132,2500,'New Home Practice Submission Received','A caregiver has submitted a completed home practice routine for review.','PRACTICE_SUBMITTED',1,1,'2026-11-17 00:37:28'),(133,2500,'Quarterly ADL Assessment Due','Clinical assessment for dressing and self-care skills is due this week.','ASSESSMENT_DUE',2,1,'2026-11-17 00:37:28'),(134,2500,'Activity Catalogue Synchronized','18 ADL activities with bilingual cues and GIFs are active.','SYSTEM',3,1,'2026-11-17 00:37:28'),(135,2502,'New Home Practice Submission Received','A caregiver has submitted a completed home practice routine for review.','PRACTICE_SUBMITTED',1,1,'2026-11-17 00:40:23'),(136,2502,'Quarterly ADL Assessment Due','Clinical assessment for dressing and self-care skills is due this week.','ASSESSMENT_DUE',2,1,'2026-11-17 00:40:23'),(137,2502,'Activity Catalogue Synchronized','18 ADL activities with bilingual cues and GIFs are active.','SYSTEM',3,1,'2026-11-17 00:40:23'),(138,2503,'New Home Programme Assigned','Your occupational therapist assigned a daily ADL dressing and self-care plan.','PROGRAMME_ASSIGNED',1,1,'2026-11-17 02:33:16'),(139,2503,'Daily Practice Reminder','Today\'s ADL self-care practice is ready. Practice steps to help your child thrive!','PRACTICE_REMINDER',2,1,'2026-11-17 02:33:16'),(140,2503,'Therapist Feedback Available','Clinical feedback for your recent session has been recorded.','FEEDBACK_AVAILABLE',3,1,'2026-11-17 02:33:16'),(141,2504,'New Home Programme Assigned','Your occupational therapist assigned a daily ADL dressing and self-care plan.','PROGRAMME_ASSIGNED',1,1,'2026-11-17 02:52:38'),(142,2504,'Daily Practice Reminder','Today\'s ADL self-care practice is ready. Practice steps to help your child thrive!','PRACTICE_REMINDER',2,1,'2026-11-17 02:52:38'),(143,2504,'Therapist Feedback Available','Clinical feedback for your recent session has been recorded.','FEEDBACK_AVAILABLE',3,1,'2026-11-17 02:52:38'),(144,2500,'New Home Practice Submission Received','layna submitted home practice for kani ','PRACTICE_SUBMITTED',1,1,'2026-11-17 03:09:07'),(145,2500,'New Home Practice Submission Received','layna submitted home practice for kani ','PRACTICE_SUBMITTED',2,1,'2026-11-17 05:15:40'),(146,2504,'Therapist Feedback Available','Dr. (OT) reviewed kani\'s home practice.','FEEDBACK_AVAILABLE',2,0,'2026-11-17 05:16:37'),(147,2504,'Therapist Feedback Available','Dr. (OT) reviewed kani\'s home practice.','FEEDBACK_AVAILABLE',1,0,'2026-11-17 05:16:44'),(148,2500,'New Home Practice Submission Received','layna submitted home practice for kani ','PRACTICE_SUBMITTED',3,0,'2026-11-17 23:38:51'),(149,2501,'New Home Programme Assigned','Your occupational therapist assigned a daily ADL dressing and self-care plan.','PROGRAMME_ASSIGNED',1,0,'2026-12-02 04:05:24'),(150,2501,'Daily Practice Reminder','Today\'s ADL self-care practice is ready. Practice steps to help your child thrive!','PRACTICE_REMINDER',2,0,'2026-12-02 04:05:24'),(151,2501,'Therapist Feedback Available','Clinical feedback for your recent session has been recorded.','FEEDBACK_AVAILABLE',3,0,'2026-12-02 04:05:24'),(152,2502,'New Home Practice Submission Received','mother submitted home practice for akash ','PRACTICE_SUBMITTED',4,0,'2026-12-02 04:13:45'),(153,2503,'Therapist Feedback Available','Dr.  reviewed akash\'s home practice.','FEEDBACK_AVAILABLE',4,1,'2026-12-02 04:15:11'),(154,2505,'New Home Programme Assigned','Your occupational therapist assigned a daily ADL dressing and self-care plan.','PROGRAMME_ASSIGNED',1,0,'2026-12-08 01:04:26'),(155,2505,'Daily Practice Reminder','Today\'s ADL self-care practice is ready. Practice steps to help your child thrive!','PRACTICE_REMINDER',2,0,'2026-12-08 01:04:27'),(156,2505,'Therapist Feedback Available','Clinical feedback for your recent session has been recorded.','FEEDBACK_AVAILABLE',3,0,'2026-12-08 01:04:27'),(157,2502,'New Home Practice Submission Received','Varshini.B submitted home practice for Priya ','PRACTICE_SUBMITTED',5,0,'2026-12-08 01:10:32'),(158,2505,'Therapist Feedback Available','Dr.  reviewed Priya\'s home practice.','FEEDBACK_AVAILABLE',5,0,'2026-12-08 01:11:21');
/*!40000 ALTER TABLE `programme_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `progress_snapshots`
--

DROP TABLE IF EXISTS `progress_snapshots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `progress_snapshots` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `child_id` bigint NOT NULL,
  `activity_id` bigint NOT NULL,
  `snapshot_date` date NOT NULL,
  `independence_percentage` double NOT NULL,
  `prompt_distribution_json` json NOT NULL,
  `steps_total` int NOT NULL,
  `steps_independent` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_ps_child` (`child_id`),
  KEY `fk_ps_activity` (`activity_id`),
  CONSTRAINT `fk_ps_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`),
  CONSTRAINT `fk_ps_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `progress_snapshots`
--

LOCK TABLES `progress_snapshots` WRITE;
/*!40000 ALTER TABLE `progress_snapshots` DISABLE KEYS */;
/*!40000 ALTER TABLE `progress_snapshots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prompt_fading_histories`
--

DROP TABLE IF EXISTS `prompt_fading_histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prompt_fading_histories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `child_id` bigint NOT NULL,
  `step_id` bigint NOT NULL,
  `approved_by_therapist_id` bigint NOT NULL,
  `previous_prompt_level_id` int NOT NULL,
  `new_prompt_level_id` int NOT NULL,
  `change_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reason` text,
  `subsequent_performance_notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_pfh_child` (`child_id`),
  KEY `fk_pfh_step` (`step_id`),
  KEY `fk_pfh_therapist` (`approved_by_therapist_id`),
  KEY `fk_pfh_prev_prompt` (`previous_prompt_level_id`),
  KEY `fk_pfh_new_prompt` (`new_prompt_level_id`),
  CONSTRAINT `fk_pfh_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`),
  CONSTRAINT `fk_pfh_new_prompt` FOREIGN KEY (`new_prompt_level_id`) REFERENCES `prompt_levels` (`id`),
  CONSTRAINT `fk_pfh_prev_prompt` FOREIGN KEY (`previous_prompt_level_id`) REFERENCES `prompt_levels` (`id`),
  CONSTRAINT `fk_pfh_step` FOREIGN KEY (`step_id`) REFERENCES `task_steps` (`id`),
  CONSTRAINT `fk_pfh_therapist` FOREIGN KEY (`approved_by_therapist_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prompt_fading_histories`
--

LOCK TABLES `prompt_fading_histories` WRITE;
/*!40000 ALTER TABLE `prompt_fading_histories` DISABLE KEYS */;
/*!40000 ALTER TABLE `prompt_fading_histories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prompt_fading_plans`
--

DROP TABLE IF EXISTS `prompt_fading_plans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prompt_fading_plans` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `child_id` bigint NOT NULL,
  `therapist_id` bigint NOT NULL,
  `activity_id` bigint NOT NULL,
  `step_id` bigint NOT NULL,
  `current_prompt_level_id` int NOT NULL,
  `target_prompt_level_id` int NOT NULL,
  `clinical_reason` text,
  `review_criteria` text,
  `notes` text,
  `status` varchar(30) NOT NULL DEFAULT 'SUGGESTED',
  `approved_by_therapist_id` bigint DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_pfp_child` (`child_id`),
  KEY `fk_pfp_therapist` (`therapist_id`),
  KEY `fk_pfp_activity` (`activity_id`),
  KEY `fk_pfp_step` (`step_id`),
  KEY `fk_pfp_cur_prompt` (`current_prompt_level_id`),
  KEY `fk_pfp_tgt_prompt` (`target_prompt_level_id`),
  KEY `fk_pfp_app_therapist` (`approved_by_therapist_id`),
  CONSTRAINT `fk_pfp_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`),
  CONSTRAINT `fk_pfp_app_therapist` FOREIGN KEY (`approved_by_therapist_id`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_pfp_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`),
  CONSTRAINT `fk_pfp_cur_prompt` FOREIGN KEY (`current_prompt_level_id`) REFERENCES `prompt_levels` (`id`),
  CONSTRAINT `fk_pfp_step` FOREIGN KEY (`step_id`) REFERENCES `task_steps` (`id`),
  CONSTRAINT `fk_pfp_tgt_prompt` FOREIGN KEY (`target_prompt_level_id`) REFERENCES `prompt_levels` (`id`),
  CONSTRAINT `fk_pfp_therapist` FOREIGN KEY (`therapist_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prompt_fading_plans`
--

LOCK TABLES `prompt_fading_plans` WRITE;
/*!40000 ALTER TABLE `prompt_fading_plans` DISABLE KEYS */;
/*!40000 ALTER TABLE `prompt_fading_plans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prompt_levels`
--

DROP TABLE IF EXISTS `prompt_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prompt_levels` (
  `id` int NOT NULL,
  `level_code` varchar(50) NOT NULL,
  `level_name` varchar(100) NOT NULL,
  `description` text,
  `hierarchy_order` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `level_code` (`level_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prompt_levels`
--

LOCK TABLES `prompt_levels` WRITE;
/*!40000 ALTER TABLE `prompt_levels` DISABLE KEYS */;
INSERT INTO `prompt_levels` VALUES (0,'INDEPENDENT','Independent','Child completes step independently after natural instruction/cue',0),(1,'VISUAL','Visual Prompt','Picture, visual cue, step photograph, or short visual sequence',1),(2,'GESTURE','Gesture Prompt','Point toward sleeve/spoon/action',2),(3,'VERBAL','Verbal Prompt','Short, clear spoken instruction',3),(4,'MODEL_VIDEO','Model / Video Prompt','Therapist demonstration or short step video',4),(5,'PARTIAL_PHYSICAL','Partial Physical Assistance','Minimal physical guidance at elbow/wrist',5),(6,'FULL_PHYSICAL','Full Physical Assistance','Hand-over-hand physical assistance',6),(7,'UNABLE','Unable','Child could not complete step during session',7),(8,'NOT_ASSESSED','Not Assessed','Step skipped or not clinically assessed',8);
/*!40000 ALTER TABLE `prompt_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rewards`
--

DROP TABLE IF EXISTS `rewards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rewards` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `icon_url` varchar(500) NOT NULL,
  `stars_required` int NOT NULL DEFAULT '5',
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rewards`
--

LOCK TABLES `rewards` WRITE;
/*!40000 ALTER TABLE `rewards` DISABLE KEYS */;
INSERT INTO `rewards` VALUES (1,'Super Dresser Star','ic_star_gold',5,'Awarded for completing dressing steps!'),(2,'Independence Master','ic_badge_trophy',10,'Awarded for independent completion of ADL task!'),(3,'Eating Champion','ic_star_silver',5,'Awarded for great mealtime independence!');
/*!40000 ALTER TABLE `rewards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'ROLE_THERAPIST','Occupational Therapist managing clinical assessment and adaptation','2026-09-28 04:10:49','2026-09-28 04:10:49'),(2,'ROLE_CAREGIVER','Parent or caregiver carrying out home programs','2026-09-28 04:10:49','2026-09-28 04:10:49'),(3,'ROLE_CHILD','Child user mode with simplified interface','2026-09-28 04:10:49','2026-09-28 04:10:49'),(4,'ROLE_SUPER_ADMIN','System Super Administrator with full administrative access','2026-10-05 03:13:16','2026-10-05 03:13:16');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `step_media`
--

DROP TABLE IF EXISTS `step_media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `step_media` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `step_id` bigint NOT NULL,
  `media_type` varchar(20) NOT NULL,
  `media_url` varchar(500) NOT NULL,
  `thumbnail_url` varchar(500) DEFAULT NULL,
  `caption` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_media_step` (`step_id`),
  CONSTRAINT `fk_media_step` FOREIGN KEY (`step_id`) REFERENCES `task_steps` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `step_media`
--

LOCK TABLES `step_media` WRITE;
/*!40000 ALTER TABLE `step_media` DISABLE KEYS */;
INSERT INTO `step_media` VALUES (1,501,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_01.gif','file:///android_asset/dressing/boy/trousers/step_01.gif','Stand in front of the trousers'),(2,502,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_02.gif','file:///android_asset/dressing/boy/trousers/step_02.gif','Look at the trousers'),(3,503,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_03.gif','file:///android_asset/dressing/boy/trousers/step_03.gif','Pick up the trousers using both hands'),(4,504,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_04.gif','file:///android_asset/dressing/boy/trousers/step_04.gif','Identify the front and back'),(5,505,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_05.gif','file:///android_asset/dressing/boy/trousers/step_05.gif','Find the waistband'),(6,506,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_06.gif','file:///android_asset/dressing/boy/trousers/step_06.gif','Find the right leg opening'),(7,507,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_07.gif','file:///android_asset/dressing/boy/trousers/step_07.gif','Find the left leg opening'),(8,508,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_08.gif','file:///android_asset/dressing/boy/trousers/step_08.gif','Hold the waistband open with both hands'),(9,509,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_09.gif','file:///android_asset/dressing/boy/trousers/step_09.gif','Step your right leg into the right leg opening'),(10,510,'IMAGE_GIF','file:///android_asset/dressing/boy/trousers/step_10.gif','file:///android_asset/dressing/boy/trousers/step_10.gif','Step your left leg in and pull the trousers up');
/*!40000 ALTER TABLE `step_media` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task_steps`
--

DROP TABLE IF EXISTS `task_steps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `task_steps` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activity_id` bigint NOT NULL,
  `step_number` int NOT NULL,
  `title` varchar(150) NOT NULL,
  `title_ta` varchar(150) DEFAULT NULL,
  `instruction_text` text NOT NULL,
  `instruction_text_ta` text,
  `child_instruction` text NOT NULL,
  `child_instruction_ta` text,
  `audio_prompt_url` varchar(500) DEFAULT NULL,
  `audio_prompt_url_ta` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_activity_step` (`activity_id`,`step_number`),
  CONSTRAINT `fk_step_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2711 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task_steps`
--

LOCK TABLES `task_steps` WRITE;
/*!40000 ALTER TABLE `task_steps` DISABLE KEYS */;
INSERT INTO `task_steps` VALUES (1,1,1,'Stand or sit in front of the T-shirt','டி-சர்ட்டின் முன் நிற்கவும் அல்லது அமரவும்','Ask the child to stand or sit calmly facing the T-shirt.','குழந்தையை டி-சர்ட்டின் முன் நேராக நிற்க அல்லது அமர வைக்கவும்.','Stand or sit in front of your T-shirt!','உன் டி-சர்ட்டின் முன்னால் அமர்ந்து பார்!',NULL,NULL,'2026-09-28 04:10:49'),(2,1,2,'Look at the T-shirt','டி-சர்ட்டைப் பார்க்கவும்','Ask the child to focus attention on the T-shirt.','குழந்தையை டி-சர்ட்டை உற்றுப் பார்க்கச் சொல்லவும்.','Look at the T-shirt carefully!','டி-சர்ட்டை நன்றாகப் பார்!',NULL,NULL,'2026-09-28 04:10:49'),(3,1,3,'Pick up the T-shirt with both hands','இரு கைகளாலும் டி-சர்ட்டை எடுக்கவும்','Child picks up the T-shirt using both hands.','குழந்தை இரு கைகளாலும் டி-சர்ட்டை எடுக்க வேண்டும்.','Pick up your T-shirt with both hands!','இரு கைகளாலும் டி-சர்ட்டை எடு!',NULL,NULL,'2026-09-28 04:10:49'),(4,1,4,'Identify the front and back of the T-shirt','டி-சர்ட்டின் முன்புறம் மற்றும் பின்புறத்தை அடையாளம் காணவும்','Child identifies front graphic or back collar tag.','பின்பக்க லேபிள் அல்லது முன்பக்க படத்தை அடையாளம் காணவும்.','Find the tag on the back and picture on the front!','பின்பக்க லேபிளைக் கண்டுபிடி!',NULL,NULL,'2026-09-28 04:10:49'),(5,1,5,'Find the bottom edge of the T-shirt','டி-சர்ட்டின் கீழ் விளிம்பைக் கண்டறியவும்','Child locates the lower hem opening of the T-shirt.','டி-சர்ட்டின் கீழ் விளிம்புப் பகுதியைக் கண்டறியவும்.','Find the bottom opening of your shirt!','சட்டையின் கீழ் விளிம்பைத் தொடு!',NULL,NULL,'2026-09-28 04:10:49'),(6,1,6,'Find the neck opening','கழுத்துத் துவாரத்தைக் கண்டறியவும்','Child locates the main neck collar opening.','முக்கிய கழுத்துப் பகுதியை அடையாளம் காணவும்.','Look for the neck hole at the top!','மேலே உள்ள கழுத்துத் துவாரத்தைப் பார்!',NULL,NULL,'2026-09-28 04:10:49'),(7,1,7,'Hold the T-shirt at the shoulder areas','தோள்பட்டைப் பகுதிகளைப் பிடிக்கவும்','Child grips the left and right shoulder seams firmly.','இரு தோள்பட்டைப் பகுதியையும் கைகளால் பிடிக்கவும்.','Hold your shirt near both shoulders!','தோள்பட்டைப் பகுதியை கெட்டியாகப் பிடி!',NULL,NULL,'2026-09-28 04:10:49'),(8,1,8,'Lift the T-shirt to chest level','டி-சர்ட்டை மார்பு உயரத்திற்கு உயர்த்தவும்','Child raises the T-shirt upward toward chest level.','டி-சர்ட்டை மார்பு உயரத்திற்கு தூக்கவும்.','Lift the shirt up to your chest!','மார்பு உயரத்திற்கு சட்டையைத் தூக்கு!',NULL,NULL,'2026-09-28 04:10:49'),(9,1,9,'Put the head through the neck opening','தலையை கழுத்துத் துவாரத்திற்குள் நுழைக்கவும்','Child guides head through the collar opening.','தலையை கழுத்துப் பகுதி வழியே நுழைக்கவும்.','Pop your head through the neck hole! Peekaboo!','தலையை உள்ளே நுழை! எட்டிப் பார்!',NULL,NULL,'2026-09-28 04:10:49'),(10,1,10,'Pull the T-shirt down over the head','தலையைக் கடந்து கீழே இழுக்கவும்','Child pulls the collar opening down past the head onto the neck.','கழுத்து வழியாக சட்டையை கீழே இழுக்கவும்.','Pull the shirt down around your neck!','சட்டையைக் கழுத்துக்குக் கீழே இழு!',NULL,NULL,'2026-09-28 04:10:49'),(11,1,11,'Find the right sleeve opening','வலது கை துவாரத்தைக் கண்டறியவும்','Child locates the right sleeve armhole.','வலது கை சட்டைக் குழாயைக் கண்டறியவும்.','Find the right sleeve hole!','வலது கைத் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-09-28 04:10:49'),(12,1,12,'Put the right arm through the right sleeve','வலது கையை வலது கைக்குழாயில் நுழைக்கவும்','Child pushes right hand and arm through sleeve.','வலது கையை சட்டைக்குள் நுழைத்து வெளியே கொண்டு வரவும்.','Push your right arm through the sleeve!','வலது கையை உள்ளே நுழை!',NULL,NULL,'2026-09-28 04:10:49'),(13,1,13,'Pull the right sleeve up toward the shoulder','வலது கையை தோள்பட்டை வரை இழுக்கவும்','Child pulls the sleeve securely up onto the shoulder.','வலது கை சட்டையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the sleeve up on your right shoulder!','தோள்பட்டை வரை சட்டையை இழு!',NULL,NULL,'2026-09-28 04:10:49'),(14,1,14,'Find the left sleeve opening','இடது கை துவாரத்தைக் கண்டறியவும்','Child locates the left sleeve armhole.','இடது கை சட்டைக் குழாயைக் கண்டறியவும்.','Find the left sleeve hole!','இடது கைத் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-09-28 04:10:49'),(15,1,15,'Put the left arm through the left sleeve','இடது கையை இடது கைக்குழாயில் நுழைக்கவும்','Child pushes left hand and arm through sleeve.','இடது கையை சட்டைக்குள் நுழைத்து வெளியே கொண்டு வரவும்.','Push your left arm through the sleeve!','இடது கையை உள்ளே நுழை!',NULL,NULL,'2026-09-28 04:10:49'),(16,1,16,'Pull the left sleeve up toward the shoulder','இடது கையை தோள்பட்டை வரை இழுக்கவும்','Child pulls the left sleeve securely up onto the shoulder.','இடது கை சட்டையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the sleeve up on your left shoulder!','தோள்பட்டை வரை சட்டையை இழு!',NULL,NULL,'2026-09-28 04:10:49'),(17,1,17,'Pull the front of the T-shirt down','டி-சர்ட்டின் முன்பகுதியை கீழே இழுக்கவும்','Child grasps front hem and pulls down over torso.','முன்பக்க விளிம்பைப் பிடித்து வயிற்றுக்கு கீழே இழுக்கவும்.','Pull the front of your shirt down!','முன்பக்கத்தை கீழே இழு!',NULL,NULL,'2026-09-28 04:10:49'),(18,1,18,'Pull the back of the T-shirt down','டி-சர்ட்டின் பின்பகுதியை கீழே இழுக்கவும்','Child reaches back and pulls hem down smoothly.','பின்பக்க விளிம்பைப் பிடித்து கீழ்நோக்கி இழுக்கவும்.','Pull the back of your shirt down smooth!','பின்பக்கத்தை கீழே இழுத்து விடு!',NULL,NULL,'2026-09-28 04:10:49'),(19,1,19,'Straighten the T-shirt around the shoulders and waist','தோள்பட்டை மற்றும் இடுப்பில் நேராக்கவும்','Child adjusts and straightens fabric across shoulders and waist.','தோள்பட்டை மற்றும் இடுப்பில் உள்ள சுருக்கங்களை சரிசெய்யவும்.','Straighten your shirt nicely!','சட்டையை நேராக சரிசெய்!',NULL,NULL,'2026-11-03 09:20:48'),(20,1,20,'Check that the T-shirt is worn comfortably and correctly','டி-சர்ட் வசதியாகவும் சரியாகவும் உள்ளதா என சரிபார்க்கவும்','Child inspects fit in mirror or looks down to ensure comfort.','சட்டை வசதியாக உள்ளதா என சரிபார்த்து மகிழவும்.','Look in the mirror! You look great in your T-shirt!','கண்ணாடியில் பார்! அருமையாக உள்ளது!',NULL,NULL,'2026-11-03 09:20:48'),(101,9,1,'Sit in a stable position and look at the shoes','நிலையாக அமர்ந்து காலணிகளைப் பார்க்கவும்','Child sits securely facing pair of shoes.','குழந்தை நிலையாக அமர்ந்து காலணிகளைப் பார்க்க வேண்டும்.','Sit steady and look at your shoes!','நிலையாக அமர்ந்து காலணிகளைப் பார்!',NULL,NULL,'2026-11-02 05:33:51'),(102,9,2,'Identify the right and left shoe','வலது மற்றும் இடது காலணியை அடையாளம் காணவும்','Child distinguishes left from right shoe orientation.','வலது மற்றும் இடது காலணிகளை அடையாளம் காணவும்.','Find the right shoe and the left shoe!','வலது மற்றும் இடது காலணியைக் கண்டுபிடி!',NULL,NULL,'2026-11-02 05:33:51'),(103,9,3,'Pick up the correct shoe','சரியான காலணியை எடுக்கவும்','Child selects shoe corresponding to chosen foot.','அணிய வேண்டிய காலணியைக் கையில் எடுக்கவும்.','Pick up the shoe for your foot!','காலணியை எடு!',NULL,NULL,'2026-11-02 05:33:51'),(104,9,4,'Identify the front and back of the shoe','காலணியின் முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child identifies toe box and heel counter.','காலணியின் முன் மற்றும் பின் பகுதியை அடையாளம் காணவும்.','Find the front toes and back heel of the shoe!','முன் விரல் பகுதியையும் பின் குதிக்காலையும் கண்டுபிடி!',NULL,NULL,'2026-11-02 05:33:51'),(105,9,5,'Open the Velcro strap','வெல்க்ரோ பட்டையைத் திறக்கவும்','Child peels velcro strap open with a pull.','வெல்க்ரோ பட்டையை இழுத்துத் திறக்கவும்.','Pull the velcro strap open! Rrrrrip!','வெல்க்ரோ பட்டையை இழுத்துத் திற!',NULL,NULL,'2026-11-02 05:33:51'),(106,9,6,'Hold the shoe open','காலணியை அகலமாகத் திறந்து பிடிக்கவும்','Child holds collar and tongue forward.','நாக்குப் பகுதியை முன்னோக்கி இழுத்து அகலமாகப் பிடிக்கவும்.','Hold the shoe open wide!','காலணியை அகலமாகப் பிடி!',NULL,NULL,'2026-11-02 05:33:51'),(107,9,7,'Lift the corresponding foot','பாதத்தை உயர்த்தவும்','Child raises foot to shoe opening.','பாதத்தை காலணியின் முன் உயர்த்தவும்.','Lift your foot up to the shoe!','பாதத்தை மேலே தூக்கு!',NULL,NULL,'2026-11-02 05:33:51'),(108,9,8,'Place the toes into the shoe','கால் விரல்களை காலணிக்குள் வைக்கவும்','Child inserts toes into front toe box.','கால் விரல்களை காலணியின் முன் பகுதிக்குள் வைக்கவும்.','Put your toes right into the shoe!','விரல்களை உள்ளே வை!',NULL,NULL,'2026-11-02 05:33:51'),(109,9,9,'Slide the foot forward into the shoe','பாதத்தை காலணிக்குள் முன்னோக்கி தள்ளவும்','Child slides foot forward towards toe cap.','பாதத்தை காலணிக்குள் முன்னோக்கி நகர்த்தவும்.','Slide your foot forward!','பாதத்தை முன்னால் தள்ளு!',NULL,NULL,'2026-11-02 05:33:51'),(110,9,10,'Push the heel down into the shoe','குதிக்காலை காலணிக்குள் கீழே அழுத்தவும்','Child presses heel down firmly into shoe bed.','குதிக்காலை காலணியின் தரைப்பகுதி வரை கீழே அழுத்தவும்.','Push your heel all the way down!','குதிக்காலை கீழே அழுத்து!',NULL,NULL,'2026-11-02 05:33:51'),(121,13,1,'Sit upright at the table','மேஜையில் நேராக அமரவும்','Child sits upright with elbows relaxed.','குழந்தை நாற்காலியில் மேஜை முன் நேராக அமர வேண்டும்.','Sit up tall and straight at the table!','மேஜை முன் நேராக அமர்ந்து கொள்!',NULL,NULL,'2026-11-02 05:33:51'),(122,13,2,'Position the bowl/plate within comfortable reach and look at the food','கிண்ணத்தை வசதியாக வைத்து உணவைப் பார்க்கவும்','Child centers bowl on table and looks at food.','உணவு உள்ள கிண்ணத்தை எட்டும் தூரத்தில் வைத்து உணவைப் பார்க்கவும்.','Place your bowl in front and look at the food!','கிண்ணத்தை முன்னால் வைத்துப் பார்!',NULL,NULL,'2026-11-02 05:33:51'),(123,13,3,'Pick up the spoon using the preferred hand','விருப்பமான கையால் கரண்டியை எடுக்கவும்','Child grasps spoon handle.','கரண்டியை கையில் எடுக்கவும்.','Pick up your spoon!','கரண்டியை எடு!',NULL,NULL,'2026-11-02 05:33:51'),(124,13,4,'Hold the spoon securely','கரண்டியை உறுதியாகப் பிடிக்கவும்','Child establishes palmar or digital grasp on handle.','கரண்டியின் கைப்பிடியை விரல்களால் கெட்டியாகப் பிடிக்கவும்.','Hold the spoon handle tight in your hand!','கரண்டியை உறுதியாகப் பிடி!',NULL,NULL,'2026-11-02 05:33:51'),(125,13,5,'Bring the spoon toward the food','கரண்டியை உணவை நோக்கி கொண்டு வரவும்','Child moves spoon bowl over dish.','கரண்டியை உணவு உள்ள கிண்ணத்தை நோக்கிக் கொண்டு வரவும்.','Bring the spoon over to your food!','கரண்டியை உணவின் பக்கம் கொண்டு வா!',NULL,NULL,'2026-11-02 05:33:51'),(126,13,6,'Place the spoon into the food','கரண்டியை உணவுக்குள் வைக்கவும்','Child lowers bowl of spoon into food.','கரண்டியின் குழியை உணவுக்குள் இறக்கவும்.','Lower the spoon into the food!','கரண்டியை உணவுக்குள் இறக்கு!',NULL,NULL,'2026-11-02 05:33:51'),(127,13,7,'Scoop an appropriate amount of food','தேவையான அளவு உணவை அள்ளவும்','Child scoops food without overloading.','சிந்தாதவாறு தேவையான அளவு உணவை கரண்டியில் அள்ளவும்.','Scoop up a yummy spoonful!','ஒரு கரண்டி உணவை அள்ளு!',NULL,NULL,'2026-11-02 05:33:51'),(128,13,8,'Lift the spoon while keeping the food on it','உணவு சிந்தாமல் கரண்டியை உயர்த்தவும்','Child lifts spoon horizontally without tilting.','உணவு கீழே சிந்தாமல் கரண்டியை நேராக மேலே உயர்த்தவும்.','Lift the spoon carefully so it does not spill!','சிந்தாமல் கரண்டியை மேலே தூக்கு!',NULL,NULL,'2026-11-02 05:33:51'),(129,13,9,'Move the spoon toward the mouth and open your mouth','கரண்டியை வாயருகே கொண்டு வந்து வாயைத் திறக்கவும்','Child transports spoon level and opens mouth.','கரண்டியை வாயின் அருகில் கொண்டு வந்து வாயைத் திறக்கவும்.','Bring the spoon up to your mouth and open wide!','கரண்டியை வாயருகே கொண்டு வா! வாயைத் திற!',NULL,NULL,'2026-11-02 05:33:51'),(130,13,10,'Place the spoon into the mouth','கரண்டியை வாய்க்குள் வைக்கவும்','Child places spoon bowl over tongue.','கரண்டியை வாய்க்குள் மெதுவாக வைக்கவும்.','Put the spoon gently in your mouth!','கரண்டியை வாயில் வை!',NULL,NULL,'2026-11-02 05:33:51'),(141,14,1,'Pick up toothbrush',NULL,'Child grasps toothbrush handle securely.',NULL,'Pick up your toothbrush by the handle!',NULL,NULL,NULL,'2026-11-02 05:33:51'),(142,14,2,'Apply toothpaste',NULL,'Child squeezes a pea-sized amount of toothpaste onto bristles.',NULL,'Put a tiny pea of toothpaste on top!',NULL,NULL,NULL,'2026-11-02 05:33:51'),(143,14,3,'Brush outside of teeth',NULL,'Child brushes front and lateral dental surfaces gently.',NULL,'Brush the outside of your teeth round and round!',NULL,NULL,NULL,'2026-11-02 05:33:51'),(144,14,4,'Brush chewing surfaces',NULL,'Child brushes horizontal biting surfaces of molars.',NULL,'Brush the tops of your chewing teeth!',NULL,NULL,NULL,'2026-11-02 05:33:51'),(145,14,5,'Brush inside surfaces',NULL,'Child brushes lingual and palatal dental surfaces.',NULL,'Brush the inside of your teeth gently!',NULL,NULL,NULL,'2026-11-02 05:33:51'),(146,14,6,'Rinse mouth with water',NULL,'Child takes sip of water, swishes, and expels into sink.',NULL,'Swish water in your mouth and spit!',NULL,NULL,NULL,'2026-11-02 05:33:51'),(147,14,7,'Rinse toothbrush and put away',NULL,'Child rinses brush bristles and returns brush to holder.',NULL,'Rinse your brush under the tap and smile!',NULL,NULL,NULL,'2026-11-02 05:33:51'),(151,15,1,'Turn on water tap',NULL,'Child turns on the water tap to initiate a gentle flow of water.',NULL,'Turn on the tap so the water runs!',NULL,NULL,NULL,'2026-11-02 08:16:05'),(152,15,2,'Wet hands under water',NULL,'Child places both hands under running water until thoroughly wet.',NULL,'Put your hands under the water to get them wet!',NULL,NULL,NULL,'2026-11-02 08:16:05'),(153,15,3,'Apply soap',NULL,'Child depresses soap pump or rubs soap bar to apply soap to palms.',NULL,'Push the pump to get bubbly soap!',NULL,NULL,NULL,'2026-11-02 08:16:05'),(154,15,4,'Rub palms and fingers',NULL,'Child rubs palms together, between fingers, and over backs of hands for 20 seconds.',NULL,'Rub your hands together to make lots of soapy bubbles!',NULL,NULL,NULL,'2026-11-02 08:16:05'),(155,15,5,'Rinse soap off',NULL,'Child holds hands under clean running water until all soap bubbles are rinsed away.',NULL,'Rinse all the bubbles away under the tap!',NULL,NULL,NULL,'2026-11-02 08:16:05'),(156,15,6,'Turn off water tap',NULL,'Child turns off the water tap securely to stop water flow.',NULL,'Turn off the tap nice and tight!',NULL,NULL,NULL,'2026-11-02 08:16:05'),(157,15,7,'Dry hands with towel',NULL,'Child uses clean hand towel to pat and wipe both hands dry.',NULL,'Dry your hands with the towel! Super clean!',NULL,NULL,NULL,'2026-11-02 08:16:05'),(201,2,1,'Look at the shirt','சட்டையைப் பார்க்கவும்','Child focuses attention on the shirt placed flat.','குழந்தையை தட்டையாக வைக்கப்பட்டுள்ள சட்டையைப் பார்க்கச் சொல்லவும்.','Look at your nice shirt!','உன் சட்டையை நன்றாகப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(202,2,2,'Pick up the shirt with both hands','இரு கைகளாலும் சட்டையை எடுக்கவும்','Child picks up the shirt holding with both hands.','இரு கைகளாலும் சட்டையை எடுக்கவும்.','Pick up your shirt with two hands!','இரு கைகளாலும் சட்டையை எடு!',NULL,NULL,'2026-11-03 09:20:48'),(203,2,3,'Identify the front and back of the shirt','முன்புறம் மற்றும் பின்புறத்தை அடையாளம் காணவும்','Child identifies collar and front buttons.','முன்பக்க பொத்தான்கள் மற்றும் காலரை அடையாளம் காணவும்.','Find the buttons in the front!','முன்பக்க பொத்தான்களைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(204,2,4,'Identify the collar/neck opening','காலர்/கழுத்துத் துவாரத்தை அடையாளம் காணவும்','Child locates the top collar area.','சட்டையின் காலர் பகுதியை அடையாளம் காணவும்.','Find the shirt collar!','சட்டையின் காலரைத் தொடு!',NULL,NULL,'2026-11-03 09:20:48'),(205,2,5,'Hold the shirt by the shoulder areas','தோள்பட்டைப் பகுதிகளைப் பிடிக்கவும்','Child holds shirt firmly by both shoulder seams.','தோள்பட்டைப் பகுதிகளை உறுதியாகப் பிடிக்கவும்.','Hold the shirt at the shoulders!','தோள்பட்டையில் சட்டையைப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(206,2,6,'Put one arm into the corresponding sleeve','ஒரு கையை சட்டைக் குழாயில் நுழைக்கவும்','Child inserts dominant or preferred arm into sleeve.','ஒரு கையை சட்டைக் குழாயில் நுழைக்கவும்.','Slide your arm into the sleeve!','ஒரு கையை சட்டைக்குள் நுழை!',NULL,NULL,'2026-11-03 09:20:48'),(207,2,7,'Pull the sleeve up toward the shoulder','சட்டைக் குழாயை தோள்பட்டை வரை இழுக்கவும்','Child pulls the sleeve securely up onto the shoulder.','சட்டையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the sleeve up to your shoulder!','தோள்பட்டை வரை சட்டையை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(208,2,8,'Put the other arm into the corresponding sleeve','மற்றொரு கையை அடுத்த குழாயில் நுழைக்கவும்','Child reaches behind or guides other arm into second sleeve.','மற்றொரு கையை இரண்டாவது சட்டைக் குழாயில் நுழைக்கவும்.','Slide your other arm into the sleeve!','அடுத்த கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:48'),(209,2,9,'Pull the second sleeve up toward the shoulder','இரண்டாவது குழாயை தோள்பட்டை வரை இழுக்கவும்','Child pulls the second sleeve completely up.','இரண்டாவது சட்டையையும் தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull that sleeve up to your shoulder too!','இரண்டாவது கையையும் மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(210,2,10,'Pull the shirt onto both shoulders','சட்டையை இரு தோள்களிலும் சரியாகப் போடவும்','Child positions the shirt comfortably across both shoulders.','சட்டையை இரு தோள்களிலும் சீராகப் பொருத்தவும்.','Settle the shirt on both shoulders!','சட்டையை தோள்களில் நேராக வை!',NULL,NULL,'2026-11-03 09:20:48'),(211,2,11,'Straighten the shirt at the shoulders','தோள்பட்டையில் சட்டையை நேராக்கவும்','Child smooths fabric over shoulders.','தோள்பட்டைப் பகுதியில் உள்ள சுருக்கங்களை நீக்கவும்.','Smooth out your shirt at the shoulders!','தோள்பட்டையை மெதுவாக சரிசெய்!',NULL,NULL,'2026-11-03 09:20:48'),(212,2,12,'Pull the front panels down','முன்பக்க விளிம்புகளை கீழே இழுக்கவும்','Child grasps both front panels and pulls downward.','முன்பக்க இரு விளிம்புகளையும் கீழ்நோக்கி இழுக்கவும்.','Pull the front of your shirt down!','முன்பக்கத்தை கீழே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(213,2,13,'Find the top button and corresponding buttonhole','முதல் பொத்தான் மற்றும் துளையைக் கண்டறியவும்','Child locates the highest button and its matching hole.','முதல் பொத்தானையும் அதன் காஜாவையும் கண்டறியவும்.','Find the top button and hole!','முதல் பொத்தானைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(214,2,14,'Hold the buttonhole with one hand','ஒரு கையால் பொத்தான் துளையைப் பிடிக்கவும்','Child holds the buttonhole fabric edge steady.','ஒரு கையால் காஜா துணியை கெட்டியாகப் பிடிக்கவும்.','Hold the buttonhole steady!','துளையை ஒரு கையால் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(215,2,15,'Hold the button with the other hand','மற்றொரு கையால் பொத்தானைப் பிடிக்கவும்','Child pinches the button using pincer grasp.','மற்றொரு கையால் பொத்தானை விரல்களால் பிடிக்கவும்.','Pinch the button with your fingers!','பொத்தானை விரலால் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(216,2,16,'Push the button through the buttonhole','பொத்தானை துளைக்குள் தள்ளவும்','Child pushes the edge of button through the slot.','பொத்தானை துளைக்குள் பாதியளவு தள்ளவும்.','Push the button through the hole!','பொத்தானை துளைக்குள் தள்ளு!',NULL,NULL,'2026-11-03 09:20:48'),(217,2,17,'Check that the button is secured','பொத்தான் மாட்டப்பட்டுள்ளதா என சரிபார்க்கவும்','Child pulls button through and confirms it is fastened.','பொத்தான் துளையில் சரியாக மாட்டப்பட்டுள்ளதா என உறுதிசெய்யவும்.','Pull it through! Button fastened!','பொத்தான் மாட்டியாச்சு! அருமை!',NULL,NULL,'2026-11-03 09:20:48'),(218,2,18,'Repeat the buttoning sequence from top to bottom','மேலிருந்து கீழ் நோக்கி மற்ற பொத்தான்களைப் போடவும்','Child proceeds to next button down and aligns with hole.','அடுத்தடுத்த பொத்தான்களை துளைகளோடு சீராக இணைக்கவும்.','Button the next button down!','அடுத்த பொத்தானையும் மாட்டு!',NULL,NULL,'2026-11-03 09:20:48'),(219,2,19,'Continue until all required buttons are fastened','அனைத்து பொத்தான்களையும் மாட்டி முடிக்கவும்','Child fastens all remaining buttons on the front placket.','முன்பக்க அனைத்து பொத்தான்களையும் வரிசையாக மாட்டவும்.','Fasten all the buttons all the way down!','எல்லா பொத்தான்களையும் மாட்டி முடி!',NULL,NULL,'2026-11-03 09:20:48'),(220,2,20,'Pull the shirt down toward the waist','சட்டையை இடுப்பு வரை கீழே இழுக்கவும்','Child pulls both front panels down flat.','சட்டையின் கீழ் பகுதியை இடுப்பு வரை இழுத்து விடவும்.','Pull your shirt down to your waist!','சட்டையை கீழே இழுத்து விடு!',NULL,NULL,'2026-11-03 09:20:48'),(221,2,21,'Straighten the collar','காலரை நேராக்கவும்','Child folds and aligns collar neatly around neck.','சட்டைக் காலரை நேராக மடித்து விடவும்.','Fix your collar nice and neat!','காலரை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(222,2,22,'Straighten the sleeves and front panels','கை மற்றும் முன்பகுதியை சரிசெய்யவும்','Child smooths front and cuffs.','கைப்பகுதி மற்றும் முன்பக்கத்தை சுருக்கமின்றி சரிசெய்யவும்.','Smooth your sleeves and front!','கைகளையும் சட்டையையும் நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(223,2,23,'Check that the shirt is correctly positioned and comfortable','சட்டை சரியாகவும் வசதியாகவும் உள்ளதா எனப் பார்க்கவும்','Child inspects completed shirt in mirror.','சட்டை முழுமையாக அழகாக உள்ளதா எனப் பார்க்கவும்.','Look at that! You look so handsome in your shirt!','அருமை! சட்டை அழகாக உள்ளது!',NULL,NULL,'2026-11-03 09:20:48'),(301,3,1,'Stand or sit in front of the jacket','ஜாக்கெட்டின் முன் நிற்கவும் அல்லது அமரவும்','Child takes stable posture facing the jacket.','ஜாக்கெட்டின் முன் நேராக நிற்கவும் அல்லது அமரவும்.','Stand or sit in front of your jacket!','ஜாக்கெட்டின் முன் அமர்ந்து கொள்!',NULL,NULL,'2026-11-03 09:20:48'),(302,3,2,'Look at the jacket','ஜாக்கெட்டைப் பார்க்கவும்','Child observes the open jacket and components.','திறந்துள்ள ஜாக்கெட்டை கவனமாகப் பார்க்கவும்.','Look at the jacket!','ஜாக்கெட்டைப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(303,3,3,'Pick up the jacket','ஜாக்கெட்டை எடுக்கவும்','Child lifts jacket using two hands.','இரு கைகளாலும் ஜாக்கெட்டை மேலே தூக்கவும்.','Pick up your jacket!','ஜாக்கெட்டை எடு!',NULL,NULL,'2026-11-03 09:20:48'),(304,3,4,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child distinguishes open zipper front from solid back.','ஜிப் உள்ள முன்புறத்தையும் பின்புறத்தையும் அடையாளம் காணவும்.','Find the front with the zipper!','ஜிப் இருக்கும் முன்பக்கத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(305,3,5,'Identify the collar/neck opening','காலர் பகுதியை அடையாளம் காணவும்','Child locates neck opening.','கழுத்து காலர் பகுதியைத் தொட்டுப் பார்க்கவும்.','Find the collar at the top!','மேலே உள்ள காலரைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(306,3,6,'Hold the jacket by the shoulders','தோள்பட்டைப் பகுதிகளைப் பிடிக்கவும்','Child grips shoulders of jacket.','ஜாக்கெட்டின் தோள்பட்டைகளைப் பிடிக்கவும்.','Hold the jacket by the shoulders!','தோள்பட்டைகளில் ஜாக்கெட்டைப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(307,3,7,'Put one arm into the corresponding sleeve','ஒரு கையை குழாயில் நுழைக்கவும்','Child slips first arm into sleeve.','ஒரு கையை ஜாக்கெட் குழாயில் நுழைக்கவும்.','Put your arm into the sleeve!','ஒரு கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:48'),(308,3,8,'Pull the sleeve toward the shoulder','தோள்பட்டை வரை குழாயை இழுக்கவும்','Child pulls sleeve completely on.','கைக்குழாயை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the sleeve up high!','தோள்பட்டை வரை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(309,3,9,'Put the other arm into the corresponding sleeve','மற்றொரு கையை அடுத்த குழாயில் நுழைக்கவும்','Child inserts second arm into other sleeve.','மற்றொரு கையை அடுத்த கைக்குழாயில் நுழைக்கவும்.','Put your other arm in the sleeve!','அடுத்த கையையும் உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:48'),(310,3,10,'Pull the second sleeve toward the shoulder','இரண்டாவது குழாயை தோள்பட்டை வரை இழுக்கவும்','Child pulls second sleeve up onto shoulder.','இரண்டாவது கையையும் தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull this sleeve up too!','இதையும் மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(311,3,11,'Pull the jacket onto both shoulders','ஜாக்கெட்டை இரு தோள்களிலும் சீராக்கவும்','Child settles jacket over both shoulders.','ஜாக்கெட்டை இரு தோள்களிலும் சீராகப் பொருத்தவும்.','Settle the jacket on your shoulders!','ஜாக்கெட்டை தோள்களில் நேராக வை!',NULL,NULL,'2026-11-03 09:20:48'),(312,3,12,'Straighten the jacket at the shoulders','தோள்பட்டையில் ஜாக்கெட்டை நேராக்கவும்','Child smooths fabric on shoulders.','தோள்பட்டைப் பகுதியில் உள்ள சுருக்கங்களை நீக்கவும்.','Smooth out the shoulders!','தோள்பட்டையை சரிசெய்!',NULL,NULL,'2026-11-03 09:20:48'),(313,3,13,'Bring both front sides of the jacket together','முன்பக்க இரு விளிம்புகளையும் ஒன்றாகக் கொண்டு வரவும்','Child aligns left and right zipper tracks.','இடது மற்றும் வலது ஜிப் பகுதிகளை ஒன்றாக இணைக்கவும்.','Bring the two front sides together!','இரு பக்கங்களையும் பக்கத்தில் கொண்டு வா!',NULL,NULL,'2026-11-03 09:20:48'),(314,3,14,'Find the zipper slider','ஜிப் ஸ்லைடரைக் கண்டறியவும்','Child locates the movable zipper slider.','நகரும் ஜிப் ஸ்லைடரைக் கண்டறியவும்.','Find the zipper slider at the bottom!','கீழே உள்ள ஜிப் ஸ்லைடரைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(315,3,15,'Find the zipper insertion pin','ஜிப் ஊசியைக் கண்டறியவும்','Child finds insertion pin on opposite track.','மறுபுறம் உள்ள ஜிப் முனைக் கம்பியைக் கண்டறியவும்.','Find the pin on the other side!','மறுபக்கக் கம்பியைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(316,3,16,'Hold the zipper slider with one hand','ஒரு கையால் ஜிப் ஸ்லைடரைப் பிடிக்கவும்','Child holds slider steady at bottom.','ஒரு கையால் ஸ்லைடரை கீழே கெட்டியாகப் பிடிக்கவும்.','Hold the zipper slider steady!','ஸ்லைடரை கெட்டியாகப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(317,3,17,'Hold the insertion pin with the other hand','மற்றொரு கையால் ஊசியைப் பிடிக்கவும்','Child grasps insertion pin with other hand.','மற்றொரு கையால் கம்பியைப் பிடிக்கவும்.','Hold the insertion pin!','கம்பியைப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(318,3,18,'Insert the pin fully into the zipper slider','ஊசியை ஸ்லைடருக்குள் முழுமையாக நுழைக்கவும்','Child pushes pin completely into base of slider.','கம்பியை ஸ்லைடருக்குள் கீழே வரை அழுத்தமாக நுழைக்கவும்.','Click the pin all the way into the slider!','கம்பியை உள்ளே அழுத்தி நுழை! கிளிக்!',NULL,NULL,'2026-11-03 09:20:48'),(319,3,19,'Hold the bottom of the jacket steady','ஜாக்கெட்டின் கீழ் பகுதியை அசையாமல் பிடிக்கவும்','Child anchors bottom edge of jacket.','ஜாக்கெட்டின் கீழ் விளிம்பை அசையாமல் பிடிக்கவும்.','Hold the bottom of the jacket tight!','கீழ் பகுதியை கெட்டியாகப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(320,3,20,'Pull the zipper slider upward','ஜிப் ஸ்லைடரை மேல்நோக்கி இழுக்கவும்','Child begins pulling slider up track.','ஸ்லைடரை மெதுவாக மேலே இழுக்கவும்.','Zip it up! Pull up!','ஜிப்பை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(321,3,21,'Continue pulling the zipper toward the chest','ஜிப்பை மார்பு வரை தொடர்ந்து இழுக்கவும்','Child pulls slider up past abdomen to chest.','ஜிப்பை மார்பு பகுதி வரை மேலே இழுத்துச் செல்லவும்.','Keep pulling up to your chest!','மார்பு வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(322,3,22,'Pull the zipper toward the neck','ஜிப்பை கழுத்து வரை இழுக்கவும்','Child pulls slider toward collar.','ஜிப்பை கழுத்து வரை மேலே கொண்டு வரவும்.','Pull up toward your neck!','கழுத்து வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(323,3,23,'Stop when the jacket is comfortably closed','வசதியாக மூடியவுடன் நிறுத்தவும்','Child ceases pulling at comfortable height.','போதுமான அளவு மூடியவுடன் ஜிப்பை இழுப்பதை நிறுத்தவும்.','Stop when it feels cozy!','போதுமானதும் நிறுத்து!',NULL,NULL,'2026-11-03 09:20:48'),(324,3,24,'Release the zipper','ஜிப்பை விடுவிக்கவும்','Child lets go of zipper pull.','ஜிப் பிடியை கையில் இருந்து விடவும்.','Let go of the zipper!','ஜிப்பை விட்டுவிடு!',NULL,NULL,'2026-11-03 09:20:48'),(325,3,25,'Straighten the jacket around the shoulders and waist','தோள்பட்டை மற்றும் இடுப்பில் நேராக்கவும்','Child smooths jacket front and waist.','ஜாக்கெட்டின் சுருக்கங்களை சரிசெய்து நேராக்கவும்.','Straighten your jacket nicely!','ஜாக்கெட்டை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(326,3,26,'Check that the jacket is properly positioned and comfortable','ஜாக்கெட் சரியாகவும் வசதியாகவும் உள்ளதா எனப் பார்க்கவும்','Child confirms warmth and proper fit.','ஜாக்கெட் வசதியாகப் பொருத்தப்பட்டுள்ளதா என உறுதிசெய்யவும்.','Zipped up and ready! Great job!','ஜாக்கெட் போட்டாச்சு! சபாஷ்!',NULL,NULL,'2026-11-03 09:20:48'),(401,4,1,'Move to a private changing area','தனிப்பட்ட உடை மாற்றும் அறைக்குச் செல்லவும்','Guide child to private space for dressing dignity.','குழந்தையை தனிப்பட்ட உடை மாற்றும் இடத்திற்கு அழைத்துச் செல்லவும்.','Let us step into your dressing area!','உடை மாற்றும் அறைக்கு வா!',NULL,NULL,'2026-11-03 09:20:48'),(402,4,2,'Pick up the vest','பனியனை எடுக்கவும்','Child picks up the clean vest.','சுத்தமான பனியனை கைகளில் எடுக்கவும்.','Pick up your vest!','பனியனை எடு!',NULL,NULL,'2026-11-03 09:20:48'),(403,4,3,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child distinguishes front lower scoop from back collar.','பின்பக்க லேபிளை அடையாளம் கண்டு முன்புறத்தை அறியவும்.','Find the tag on the back!','பின்பக்க லேபிளைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(404,4,4,'Identify the neck opening','கழுத்துத் துவாரத்தை அறியவும்','Child finds center neck hole.','நடுவில் உள்ள பெரிய கழுத்துத் துவாரத்தைக் கண்டறியவும்.','Find the neck hole!','கழுத்துத் துவாரத்தைப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(405,4,5,'Identify the right and left arm openings','இரு கை துவாரங்களையும் அறியவும்','Child locates both sleeveless arm openings.','இரு பக்கமும் உள்ள கைத் துவாரங்களை அடையாளம் காணவும்.','Find both arm holes!','இரு கை துவாரங்களையும் தொடு!',NULL,NULL,'2026-11-03 09:20:48'),(406,4,6,'Hold the vest near the shoulder areas','தோள்பட்டைப் பகுதிகளைப் பிடிக்கவும்','Child grasps vest by upper straps.','பனியனின் மேல் பட்டைகளைப் பிடிக்கவும்.','Hold the vest at the shoulders!','தோள்பட்டையில் பனியனைப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(407,4,7,'Lift the vest to chest level','பனியனை மார்பு உயரத்திற்கு உயர்த்தவும்','Child raises vest upward.','பனியனை மார்பு உயரத்திற்கு தூக்கவும்.','Lift the vest up to your chest!','மார்பு உயரத்திற்கு தூக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(408,4,8,'Put the head through the neck opening','தலையை துவாரத்திற்குள் நுழைக்கவும்','Child ducks head through neck opening.','தலையை கழுத்துத் துவாரத்திற்குள் நுழைக்கவும்.','Pop your head through the hole!','தலையை உள்ளே நுழை! பீக்கபூ!',NULL,NULL,'2026-11-03 09:20:48'),(409,4,9,'Pull the vest down over the head','தலையைக் கடந்து பனியனை கீழே இழுக்கவும்','Child brings vest down onto neck.','பனியனை கழுத்து வரை கீழே இறக்கவும்.','Pull the vest down over your head!','தலையைக் கடந்து கீழே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(410,4,10,'Find the right arm opening','வலது கைத் துவாரத்தைக் கண்டறியவும்','Child locates right strap armhole.','வலது கைத் துவாரத்தைக் கண்டறியவும்.','Find the right arm hole!','வலது துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(411,4,11,'Put the right arm through the opening','வலது கையை துவாரத்தில் நுழைக்கவும்','Child passes right arm through.','வலது கையை துவாரத்தின் வழியே வெளியே கொண்டு வரவும்.','Push your right arm through!','வலது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:48'),(412,4,12,'Pull the vest toward the right shoulder','பனியனை வலது தோள்பட்டை வரை இழுக்கவும்','Child sets strap onto right shoulder.','பட்டையை வலது தோள்பட்டையில் சீராக வைக்கவும்.','Pull the strap on your right shoulder!','தோள்பட்டை மேல் பட்டையை வை!',NULL,NULL,'2026-11-03 09:20:48'),(413,4,13,'Find the left arm opening','இடது கைத் துவாரத்தைக் கண்டறியவும்','Child locates left strap armhole.','இடது கைத் துவாரத்தைக் கண்டறியவும்.','Find the left arm hole!','இடது துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(414,4,14,'Put the left arm through the opening','இடது கையை துவாரத்தில் நுழைக்கவும்','Child passes left arm through.','இடது கையை துவாரத்தின் வழியே வெளியே கொண்டு வரவும்.','Push your left arm through!','இடது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:48'),(415,4,15,'Pull the vest toward the left shoulder','பனியனை இடது தோள்பட்டை வரை இழுக்கவும்','Child sets strap onto left shoulder.','பட்டையை இடது தோள்பட்டையில் சீராக வைக்கவும்.','Pull the strap on your left shoulder!','தோள்பட்டை மேல் பட்டையை வை!',NULL,NULL,'2026-11-03 09:20:48'),(416,4,16,'Pull the vest down over the chest','பனியனை மார்பின் மேல் கீழே இழுக்கவும்','Child smooths vest over chest.','பனியனை மார்புப் பகுதியில் கீழ்நோக்கி இழுக்கவும்.','Pull the vest down over your chest!','மார்பின் மேல் கீழே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(417,4,17,'Pull the vest down over the abdomen','பனியனை வயிற்றின் மேல் கீழே இழுக்கவும்','Child pulls lower edge past belly.','பனியனின் கீழ் விளிம்பை தொப்புளுக்குக் கீழே இழுக்கவும்.','Pull it all the way down over your tummy!','வயிற்றுக்கு கீழே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(418,4,18,'Straighten the vest around the shoulders','தோள்பட்டையில் பனியனை நேராக்கவும்','Child checks both straps are flat.','இரு தோள்பட்டைப் பட்டைகளும் தட்டையாக உள்ளதா எனப் பார்க்கவும்.','Fix the straps on your shoulders!','பட்டைகளை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(419,4,19,'Straighten the lower edge around the waist','இடுப்புப் பகுதியில் கீழ் விளிம்பை நேராக்கவும்','Child straightens bottom hem.','கீழ் விளிம்பை இடுப்பில் சுருக்கமின்றி சரிசெய்யவும்.','Straighten the bottom around your waist!','கீழ் விளிம்பை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(420,4,20,'Check that the vest is correctly positioned and comfortable','பனியன் வசதியாக உள்ளதா என சரிபார்க்கவும்','Child confirms undergarment comfort.','பனியன் வசதியாகப் பொருந்தியுள்ளதை உறுதிசெய்யவும்.','All done! You are comfy in your vest!','அருமை! பனியன் வசதியாக உள்ளது!',NULL,NULL,'2026-11-03 09:20:48'),(501,5,1,'Stand in front of the trousers','கால்சட்டையின் முன் நிற்கவும்','Ask the child to stand calmly facing the open trousers placed flat on the floor.','தரையில் விரிக்கப்பட்டுள்ள கால்சட்டைக்கு முன் குழந்தையை நேராக நிற்க வைக்கவும்.','Stand in front of your trousers!','கால்சட்டைக்கு முன் நில்!',NULL,NULL,'2026-11-03 09:20:48'),(502,5,2,'Look at the trousers','கால்சட்டையைப் பார்க்கவும்','Encourage the child to visually focus and point at the waistband and leg openings.','கால்சட்டையின் இடுப்புப் பட்டை மற்றும் கால் பகுதிகளைக் கூர்ந்து பார்க்கச் சொல்லவும்.','Look at your trousers!','கால்சட்டையைப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(503,5,3,'Pick up the trousers using both hands','இரு கைகளாலும் கால்சட்டையை எடுக்கவும்','Guide the child to bend down, hold the waistband with both hands, and lift the trousers up.','குனிந்து இரு கைகளாலும் கால்சட்டையின் மேல் விளிம்பைப் பிடித்துத் தூக்க வழிகாட்டவும்.','Pick up your trousers with both hands!','இரு கைகளாலும் கால்சட்டையை எடு!',NULL,NULL,'2026-11-03 09:20:48'),(504,5,4,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Help the child locate the white drawstring on the front and seams on the back.','முன்புற நாடா மற்றும் பின்பக்கப் பைகளைப் பார்த்து முன்பின் பக்கங்களை அடையாளம் காண உதவவும்.','Check the front drawstring and the back!','முன்பக்க நாடாவையும் பின்பக்கத்தையும் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(505,5,5,'Find the waistband','இடுப்புப் பட்டையைக் கண்டறியவும்','Guide the child to trace and hold the circular elastic waistband at the top.','மேல் பகுதியில் உள்ள இடுப்புப் பட்டையைத் தொட்டுக் கண்டறியச் சொல்லவும்.','Find the waistband at the top!','இடுப்புப் பட்டையைத் தொடு!',NULL,NULL,'2026-11-03 09:20:48'),(506,5,6,'Find the right leg opening','வலது கால் துவாரத்தைக் கண்டறியவும்','Prompt the child to point out the right leg opening at the bottom of the trousers.','வலது கால் நுழையும் கீழ் துவாரத்தைச் சுட்டிக்காட்ட உதவவும்.','Find the right leg hole!','வலது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(507,5,7,'Find the left leg opening','இடது கால் துவாரத்தைக் கண்டறியவும்','Prompt the child to identify and touch the left leg opening of the trousers.','இடது கால் நுழையும் துவாரத்தைத் தொட்டு அடையாளம் காணச் சொல்லவும்.','Find the left leg hole!','இடது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(508,5,8,'Hold the waistband open with both hands','இடுப்புப் பட்டையை இரு கைகளாலும் விரித்துப் பிடிக்கவும்','Ask the child to hold the left and right edges of the waistband open cleanly for stepping in.','கால் நுழைவதற்கு ஏதுவாக இடுப்புப் பட்டையை இரு கைகளாலும் அகலமாக விரித்துப் பிடிக்கச் சொல்லவும்.','Hold the waistband open wide!','இடுப்புப் பட்டையை அகலமாகப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(509,5,9,'Step your right leg into the right leg opening','வலது காலை வலது துவாரத்தில் நுழைக்கவும்','Support the child\'s balance as they lift their right foot into the right opening and extend it through.','சமநிலையுடன் வலது காலைத் தூக்கி வலது கால் துவாரத்தின் வழியே கீழே கொண்டு வர உதவவும்.','Step your right foot into the right leg hole!','வலது காலை வலது துளையில் வை!',NULL,NULL,'2026-11-03 09:20:48'),(510,5,10,'Step your left leg in and pull the trousers up','இடது காலை நுழைத்து கால்சட்டையை மேலே இழுக்கவும்','Guide the child to insert the left foot through the left opening, stand steadily, and pull the waistband evenly up to the waist.','இடது காலை மற்றொரு துவாரத்தில் நுழைத்து, நேராக நின்று இடுப்புப் பட்டையை மேலே இழுத்து சரிசெய்ய வழிகாட்டவும்.','Step your left foot in and pull your trousers up! Awesome!','இடது காலையும் உள்ளே வைத்து கால்சட்டையை மேலே இழு! சூப்பர்!',NULL,NULL,'2026-11-03 09:20:48'),(601,6,1,'Stand in front of the jeans','ஜீன்ஸின் முன் நிற்கவும்','Child faces jeans placed flat.','ஜீன்ஸுக்கு முன் நேராக நிற்கவும்.','Stand in front of your jeans!','ஜீன்ஸ் முன் நில்!',NULL,NULL,'2026-11-03 09:20:48'),(602,6,2,'Look at the jeans','ஜீன்ஸைப் பார்க்கவும்','Child observes waist and legs.','ஜீன்ஸின் அமைப்பைப் பார்க்கவும்.','Look at the jeans!','ஜீன்ஸைப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(603,6,3,'Pick up the jeans using both hands','இரு கைகளாலும் ஜீன்ஸை எடுக்கவும்','Child lifts jeans by waistband.','இரு கைகளாலும் ஜீன்ஸை எடுக்கவும்.','Pick up your jeans!','ஜீன்ஸை எடு!',NULL,NULL,'2026-11-03 09:20:48'),(604,6,4,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child identifies front zipper/button vs back pockets.','முன்பக்க ஜிப் மற்றும் பின்பக்க பைகளை அடையாளம் காணவும்.','Find the button in the front and pockets in the back!','முன்பக்க பொத்தானைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(605,6,5,'Find the waistband','இடுப்புப் பட்டையைக் கண்டறியவும்','Child locates top waistband.','இடுப்புப் பட்டையைத் தொடவும்.','Find the waistband!','இடுப்புப் பட்டையைத் தொடு!',NULL,NULL,'2026-11-03 09:20:48'),(606,6,6,'Find the right leg opening','வலது கால் துவாரத்தைக் கண்டறியவும்','Child finds right leg opening.','வலது கால் குழாயைக் கண்டறியவும்.','Find the right leg hole!','வலது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(607,6,7,'Find the left leg opening','இடது கால் துவாரத்தைக் கண்டறியவும்','Child finds left leg opening.','இடது கால் குழாயைக் கண்டறியவும்.','Find the left leg hole!','இடது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(608,6,8,'Hold the waistband with both hands','இரு கைகளாலும் இடுப்புப் பட்டையைப் பிடிக்கவும்','Child opens waistband wide.','இடுப்புப் பட்டையை இரு கைகளாலும் விரிக்கவும்.','Hold the waistband open wide!','இடுப்புப் பட்டையை விரித்துப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(609,6,9,'Step one foot into the correct leg opening','ஒரு காலை துவாரத்தில் வைக்கவும்','Child steps foot in.','ஒரு பாதத்தை உள்ளே வைக்கவும்.','Step one foot in!','ஒரு காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:48'),(610,6,10,'Push the foot through the leg opening','பாதத்தை துவாரம் வழியே வெளியே தள்ளவும்','Child pushes foot through cuff.','பாதத்தை கீழே வெளியே தள்ளவும்.','Push your foot through!','பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:48'),(611,6,11,'Step the other foot into the other leg opening','மற்றொரு காலை அடுத்த துவாரத்தில் வைக்கவும்','Child steps other foot in.','அடுத்த பாதத்தை உள்ளே வைக்கவும்.','Step your other foot in!','அடுத்த காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:48'),(612,6,12,'Push the second foot through','இரண்டாவது பாதத்தையும் வெளியே தள்ளவும்','Child pushes second foot through cuff.','இரண்டாவது பாதத்தை கீழே வெளியே தள்ளவும்.','Push your other foot through!','மற்றொரு பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:48'),(613,6,13,'Pull the jeans up to the knees','ஜீன்ஸை முழங்கால் வரை மேலே இழுக்கவும்','Child pulls denim up to knees.','ஜீன்ஸை முழங்கால் வரை இழுக்கவும்.','Pull the jeans up to your knees!','முழங்கால் வரை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(614,6,14,'Pull the jeans up toward the thighs','தொடை வரை ஜீன்ஸை மேலே இழுக்கவும்','Child gathers denim up to thighs.','ஜீன்ஸை தொடை வரை மேலே இழுக்கவும்.','Pull the jeans up to your thighs!','தொடை வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(615,6,15,'Stand upright safely','பாதுகாப்பாக நேராக நிற்கவும்','Child stands straight.','சமநிலையுடன் நேராக நிற்கவும்.','Stand up straight!','நேராக நில்!',NULL,NULL,'2026-11-03 09:20:48'),(616,6,16,'Pull the waistband up toward the waist','இடுப்புப் பட்டையை இடுப்பு வரை இழுக்கவும்','Child pulls jeans up over hips.','இடுப்புப் பட்டையை இடுப்பு வரை உயர்த்தவும்.','Pull the waistband up to your waist!','இடுப்பு வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(617,6,17,'Check that the waistband is positioned evenly','இடுப்புப் பட்டை சீராக உள்ளதா என சரிபார்க்கவும்','Child checks waistband level.','இடுப்புப் பட்டை சமமாக உள்ளதா எனப் பார்க்கவும்.','Make sure the waist is even!','இடுப்புப் பட்டையை சமமாக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(618,6,18,'Locate the zipper','ஜிப்பைக் கண்டறியவும்','Child finds front zipper.','முன்பக்க ஜிப்பைக் கண்டறியவும்.','Find the zipper!','ஜிப்பைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(619,6,19,'Hold the zipper pull','ஜிப் பிடியைப் பிடிக்கவும்','Child grasps zipper pull tab.','ஜிப் பிடியை விரல்களால் பிடிக்கவும்.','Hold the zipper tab!','ஜிப் பிடியைப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(620,6,20,'Pull the zipper upward until it is fully closed','ஜிப்பை முழுமையாக மேல்நோக்கி இழுக்கவும்','Child pulls zipper all the way to top stop.','ஜிப்பை மேல் வரை இழுத்து மூடவும்.','Zip it all the way up!','ஜிப்பை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(621,6,21,'Locate the button and buttonhole','பொத்தான் மற்றும் துளையைக் கண்டறியவும்','Child finds metal button and slot.','உலோகப் பொத்தானையும் துளையையும் அடையாளம் காணவும்.','Find the button and the hole!','பொத்தானையும் துளையையும் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(622,6,22,'Hold the waistband near the button','பொத்தானுக்கு அருகில் இடுப்புப் பட்டையைப் பிடிக்கவும்','Child braces buttonhole fabric.','துளை உள்ள பகுதியை ஒரு கையால் பிடிக்கவும்.','Hold the waistband near the button!','இடுப்புப் பட்டையை கெட்டியாகப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(623,6,23,'Insert the button into the buttonhole','பொத்தானை துளைக்குள் நுழைக்கவும்','Child pushes metal button through slot.','பொத்தானை துளைக்குள் தள்ளவும்.','Push the button through the hole!','பொத்தானை துளைக்குள் தள்ளு!',NULL,NULL,'2026-11-03 09:20:48'),(624,6,24,'Pull the waistband to secure the button','பொத்தானை உறுதியாக மாட்டவும்','Child pulls denim so button clicks in.','பொத்தான் முழுமையாக மாட்டப்பட்டுள்ளதை உறுதிசெய்யவும்.','Fasten the button tight!','பொத்தானை மாட்டிவிடு!',NULL,NULL,'2026-11-03 09:20:48'),(625,6,25,'Check that the zipper and button are secured','ஜிப் மற்றும் பொத்தான் பூட்டப்பட்டுள்ளதை சரிபார்க்கவும்','Child verifies button and zipper closure.','இரண்டும் சரியாக மூடப்பட்டுள்ளதா எனப் பார்க்கவும்.','Check your button and zipper!','பொத்தானும் ஜிப்பும் சரியா எனப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(626,6,26,'Straighten the waistband','இடுப்புப் பட்டையை நேராக்கவும்','Child levels waistband.','இடுப்புப் பட்டையை சுருக்கமின்றி நேராக்கவும்.','Straighten your waistband!','இடுப்புப் பட்டையை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(627,6,27,'Smooth the jeans around the hips and thighs','இடுப்பு மற்றும் தொடைகளில் நேராக்கவும்','Child smooths denim down legs.','சுருக்கங்களை கை வைத்து நேராக்கவும்.','Smooth down your jeans!','ஜீன்ஸை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(628,6,28,'Check that both legs are correctly positioned','இரு கால்களும் சரியாக உள்ளதா எனப் பார்க்கவும்','Child checks bottom hems.','கால் விளிம்புகள் சரியாக உள்ளதா எனப் பார்க்கவும்.','Check both legs look good!','இரு கால்களையும் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(629,6,29,'Check that the jeans are comfortable','ஜீன்ஸ் வசதியாக உள்ளதா என உறுதிசெய்யவும்','Child tests comfortable walking.','நடந்து பார்த்து வசதியை உறுதிசெய்யவும்.','You are rocking those jeans! Ready to go!','ஜீன்ஸ் அருமையாக உள்ளது! புறப்படலாம்!',NULL,NULL,'2026-11-03 09:20:48'),(701,7,1,'Stand in front of the shorts','அரைக்கால் சட்டையின் முன் நிற்கவும்','Child stands facing shorts.','அரைக்கால் சட்டைக்கு முன் நிற்கவும்.','Stand in front of your shorts!','அரைக்கால் சட்டை முன் நில்!',NULL,NULL,'2026-11-03 09:20:48'),(702,7,2,'Look at the shorts','அரைக்கால் சட்டையைப் பார்க்கவும்','Child looks at elastic waistband and legs.','அரைக்கால் சட்டையைப் பார்க்கவும்.','Look at the shorts!','அரைக்கால் சட்டையைப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(703,7,3,'Pick up the shorts using both hands','இரு கைகளாலும் சட்டையை எடுக்கவும்','Child lifts shorts.','இரு கைகளாலும் அரைக்கால் சட்டையை எடுக்கவும்.','Pick up your shorts!','சட்டையை எடு!',NULL,NULL,'2026-11-03 09:20:48'),(704,7,4,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child checks tag or seams.','பின்பக்க லேபிளை அடையாளம் காணவும்.','Find the tag on the back!','பின்பக்க லேபிளைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(705,7,5,'Find the waistband','இடுப்புப் பட்டையைக் கண்டறியவும்','Child finds stretchy waistband.','எலாஸ்டிக் இடுப்புப் பட்டையைத் தொடவும்.','Find the stretchy waistband!','எலாஸ்டிக் இடுப்புப் பட்டையைத் தொடு!',NULL,NULL,'2026-11-03 09:20:48'),(706,7,6,'Find the right leg opening','வலது கால் துவாரத்தைக் கண்டறியவும்','Child locates right leg hole.','வலது கால் துவாரத்தைக் கண்டறியவும்.','Find the right leg hole!','வலது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(707,7,7,'Find the left leg opening','இடது கால் துவாரத்தைக் கண்டறியவும்','Child locates left leg hole.','இடது கால் துவாரத்தைக் கண்டறியவும்.','Find the left leg hole!','இடது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(708,7,8,'Hold the waistband with both hands','இரு கைகளாலும் இடுப்புப் பட்டையைப் பிடிக்கவும்','Child holds waistband open.','இடுப்புப் பட்டையை இரு கைகளாலும் பிடிக்கவும்.','Hold the waistband with both hands!','இரு கைகளாலும் பட்டையைப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(709,7,9,'Open the waistband slightly','இடுப்புப் பட்டையை சற்று விரிக்கவும்','Child stretches elastic waistband open.','எலாஸ்டிக் பட்டையை சற்று அகலமாக விரிக்கவும்.','Stretch the waistband open!','பட்டையை அகலமாக விரி!',NULL,NULL,'2026-11-03 09:20:48'),(710,7,10,'Step one foot into the correct leg opening','ஒரு காலை துவாரத்தில் வைக்கவும்','Child steps foot in.','ஒரு பாதத்தை உள்ளே வைக்கவும்.','Step one foot into the leg hole!','ஒரு காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:48'),(711,7,11,'Push the foot through the opening','பாதத்தை துவாரம் வழியே வெளியே தள்ளவும்','Child pushes foot through cuff.','பாதத்தை வெளியே தள்ளவும்.','Push your foot through!','பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:48'),(712,7,12,'Step the other foot into the other leg opening','மற்றொரு காலை அடுத்த துவாரத்தில் வைக்கவும்','Child steps second foot in.','அடுத்த பாதத்தை மற்ற துவாரத்தில் வைக்கவும்.','Step your other foot in!','அடுத்த காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:48'),(713,7,13,'Push the second foot through','இரண்டாவது பாதத்தையும் வெளியே தள்ளவும்','Child pushes other foot through.','இரண்டாவது பாதத்தை வெளியே தள்ளவும்.','Push your other foot through!','மற்றொரு பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:48'),(714,7,14,'Pull the shorts upward to the knees','முழங்கால் வரை சட்டையை மேலே இழுக்கவும்','Child pulls shorts to knees.','சட்டையை முழங்கால் வரை இழுக்கவும்.','Pull the shorts up to your knees!','முழங்கால் வரை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(715,7,15,'Pull the shorts upward to the thighs','தொடை வரை சட்டையை மேலே இழுக்கவும்','Child pulls shorts onto thighs.','சட்டையை தொடை வரை இழுக்கவும்.','Pull the shorts up to your thighs!','தொடை வரை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(716,7,16,'Stand upright safely','பாதுகாப்பாக நேராக நிற்கவும்','Child stands straight.','சமநிலையுடன் நேராக நிற்கவும்.','Stand up tall!','நேராக நில்!',NULL,NULL,'2026-11-03 09:20:48'),(717,7,17,'Pull the waistband up to the waist','இடுப்புப் பட்டையை இடுப்பு வரை இழுக்கவும்','Child pulls waistband over hips to waist.','இடுப்புப் பட்டையை இடுப்பு வரை மேலே இழுக்கவும்.','Pull the waistband up to your waist!','இடுப்பு வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(718,7,18,'Check that the waistband is positioned evenly','இடுப்புப் பட்டை சீராக உள்ளதா எனப் பார்க்கவும்','Child checks waist alignment.','இடுப்புப் பட்டை சமமாக உள்ளதா எனப் பார்க்கவும்.','Make sure the waist is even!','இடுப்புப் பட்டையை சமமாக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(719,7,19,'Pull the front of the shorts upward if needed','தேவைப்பட்டால் முன்பகுதியை மேலே இழுக்கவும்','Child adjusts front rise.','முன்பகுதியை வசதியாக சரிசெய்யவும்.','Adjust the front if you need to!','முன்பக்கத்தை சரிசெய்!',NULL,NULL,'2026-11-03 09:20:48'),(720,7,20,'Pull the back of the shorts upward if needed','தேவைப்பட்டால் பின்பகுதியை மேலே இழுக்கவும்','Child adjusts back coverage.','பின்பகுதியை வசதியாக சரிசெய்யவும்.','Pull up the back too!','பின்பக்கத்தை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(721,7,21,'Straighten the waistband','இடுப்புப் பட்டையை நேராக்கவும்','Child smooths waistband flat.','இடுப்புப் பட்டையை நேராக்கவும்.','Straighten your waistband!','இடுப்புப் பட்டையை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(722,7,22,'Smooth the shorts around the hips and legs','இடுப்பு மற்றும் கால்களில் நேராக்கவும்','Child smooths fabric.','சுருக்கங்களை கை வைத்து நீக்கவும்.','Smooth down your shorts!','சுருக்கங்களை நீக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(723,7,23,'Check that both legs are correctly positioned','இரு கால்களும் சரியாக உள்ளதா எனப் பார்க்கவும்','Child checks hem position.','கால் பகுதிகள் சரியாக உள்ளதா எனப் பார்க்கவும்.','Make sure both legs look good!','இரு கால்களையும் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(724,7,24,'Check that the shorts are comfortable and secure','சட்டை வசதியாகவும் சரியாகவும் உள்ளதா எனப் பார்க்கவும்','Child verifies comfort.','அரைக்கால் சட்டை வசதியாக உள்ளதா என உறுதிசெய்யவும்.','Comfortable and ready! Great job!','சட்டை போட்டாச்சு! சபாஷ்!',NULL,NULL,'2026-11-03 09:20:48'),(801,8,1,'Sit in a stable position and look at the socks','நிலையாக அமர்ந்து காலுறைகளைப் பார்க்கவும்','Child sits securely on chair or floor and views socks.','குழந்தை நிலையாக அமர்ந்து காலுறைகளைப் பார்க்க வேண்டும்.','Sit nice and steady and look at your socks!','நிலையாக அமர்ந்து காலுறைகளைப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(802,8,2,'Pick up one sock','ஒரு காலுறையை எடுக்கவும்','Child selects and lifts one sock.','ஒரு காலுறையைக் கையில் எடுக்கவும்.','Pick up one sock!','ஒரு காலுறையை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(803,8,3,'Identify the top/opening of the sock','காலுறையின் மேல் துவாரத்தைக் கண்டறியவும்','Child finds opening cuff of sock.','காலுறையின் மேல் திறப்புப் பகுதியைத் தொடவும்.','Find the opening at the top!','மேலே உள்ள திறப்பைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(804,8,4,'Identify the heel area of the sock','குதிக்கால் பகுதியை அடையாளம் காணவும்','Child locates curved heel cup.','வளைந்த குதிக்கால் பகுதியை அடையாளம் காணவும்.','Find the heel curve on the sock!','குதிக்கால் வளைவைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(805,8,5,'Hold the sock opening with both hands','இரு கைகளாலும் காலுறை துவாரத்தைப் பிடிக்கவும்','Child places both thumbs inside sock opening.','இரு கட்டை விரல்களையும் காலுறைக்குள் வைத்துப் பிடிக்கவும்.','Hold the opening with both hands!','இரு கைகளாலும் திறப்பைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(806,8,6,'Stretch the sock opening slightly','துவாரத்தை சற்று விரிக்கவும்','Child stretches elastic cuff.','காலுறை திறப்பை சற்று அகலமாக விரிக்கவும்.','Stretch the sock open wide!','திறப்பை அகலமாக விரி!',NULL,NULL,'2026-11-03 09:20:49'),(807,8,7,'Open the sock sufficiently','காலுறைக்குள் பாதம் நுழைய போதுமான அளவு திறக்கவும்','Child scrunches sock ready for toes.','விரல்கள் நுழையும் வரை காலுறையைச் சுருக்கித் திறக்கவும்.','Scrunch the sock down to the toes!','காலுறையை விரிக்கவும்!',NULL,NULL,'2026-11-03 09:20:49'),(808,8,8,'Lift one foot toward the hands','ஒரு பாதத்தை கைகளை நோக்கி உயர்த்தவும்','Child flexes hip and knee to bring foot up.','ஒரு பாதத்தை மேலே உயர்த்தவும்.','Lift your foot up toward your hands!','பாதத்தை மேலே தூக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(809,8,9,'Place the toes into the sock opening','கால் விரல்களை காலுறைக்குள் வைக்கவும்','Child aligns toes with sock opening.','கால் விரல்களை காலுறைத் துவாரத்தில் வைக்கவும்.','Put your toes right into the sock!','விரல்களை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(810,8,10,'Push the toes further into the sock','விரல்களை காலுறையின் நுனி வரை தள்ளவும்','Child pushes toes fully into toe seam.','கால் விரல்களை காலுறையின் நுனி வரை தள்ளவும்.','Push your toes all the way to the tip!','நுனி வரை விரல்களைத் தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(811,8,11,'Pull the sock over the heel','குதிக்கால் மேல் காலுறையை இழுக்கவும்','Child guides heel cup past back of foot.','குதிக்கால் மேல் காலுறையை இழுத்து மாட்டவும்.','Pull the sock snug over your heel!','குதிக்கால் மேல் இழு!',NULL,NULL,'2026-11-03 09:20:49'),(812,8,12,'Pull the sock upward toward the ankle','காலுறையை கணுக்கால் வரை மேலே இழுக்கவும்','Child pulls cuff up around ankle/calf.','காலுறையை கணுக்கால் வரை மேலே இழுக்கவும்.','Pull the sock up around your ankle!','கணுக்கால் வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(813,8,13,'Smooth the sock around the toes','விரல் பகுதியில் காலுறையை நேராக்கவும்','Child smooths toe fabric flat.','விரல் பகுதியில் உள்ள சுருக்கங்களை நீக்கவும்.','Smooth the sock over your toes!','விரல் பகுதியை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(814,8,14,'Smooth the sock around the heel','குதிக்கால் பகுதியில் காலுறையை நேராக்கவும்','Child aligns heel cup snugly.','குதிக்கால் சரியாகப் பொருந்துமாறு சரிசெய்யவும்.','Make sure the heel fits snug!','குதிக்காலை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(815,8,15,'Straighten the sock around the ankle','கணுக்காலில் காலுறையை நேராக்கவும்','Child flattens upper cuff.','கணுக்காலில் உள்ள சுருக்கங்களை நீக்கவும்.','Straighten the sock around your ankle!','கணுக்காலில் நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(816,8,16,'Check that the heel is correctly positioned','குதிக்கால் சரியாக உள்ளதா என சரிபார்க்கவும்','Child inspects heel placement.','குதிக்கால் வளைவு சரியான இடத்தில் உள்ளதா எனப் பார்க்கவும்.','Look at the heel! Fits just right!','குதிக்கால் சரியாக உள்ளதா எனப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(817,8,17,'Repeat the same sequence with the other sock','மற்றொரு காலிலும் காலுறையை அவ்வாறே அணியவும்','Child repeats steps 2 through 16 for opposite foot.','மற்றொரு காலுறையையும் அடுத்த காலில் வரிசையாக அணியவும்.','Now put the second sock on your other foot!','அடுத்த காலுறையையும் அதேபோல் போடு!',NULL,NULL,'2026-11-03 09:20:49'),(818,8,18,'Check both socks for correct positioning and comfort','இரு காலுறைகளும் சரியாகவும் வசதியாகவும் உள்ளதா எனப் பார்க்கவும்','Child verifies comfort on both feet.','இரு கால்களிலும் காலுறைகள் வசதியாக உள்ளதை உறுதிசெய்யவும்.','Wiggle your toes! Both socks feel super cozy!','விரல்களை ஆட்டிப் பார்! காலுறைகள் அருமையாக உள்ளன!',NULL,NULL,'2026-11-03 09:20:49'),(911,9,11,'Check that the heel is inside the shoe','குதிக்கால் முழுமையாக உள்ளே உள்ளதா என சரிபார்க்கவும்','Child verifies heel is fully nested.','குதிக்கால் முழுமையாக காலணிக்குள் உள்ளதா எனப் பார்க்கவும்.','Make sure your heel is all the way in!','குதிக்கால் உள்ளே உள்ளதா எனப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(912,9,12,'Adjust the foot so that it is positioned comfortably','பாதம் வசதியாக இருக்குமாறு சரிசெய்யவும்','Child wiggles foot into aligned position.','பாதம் வலிக்காமல் வசதியாக உள்ளதா என சரிசெய்யவும்.','Wiggle your foot so it feels comfortable!','பாதத்தை வசதியாக சரிசெய்!',NULL,NULL,'2026-11-03 09:20:49'),(913,9,13,'Pull the Velcro strap across the top of the foot','வெல்க்ரோ பட்டையை பாதத்தின் மேல் இழுக்கவும்','Child pulls strap across instep tightly.','வெல்க்ரோ பட்டையை பாதத்தின் குறுக்கே இறுக்கமாக இழுக்கவும்.','Pull the velcro strap tight across your foot!','பட்டையை குறுக்கே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(914,9,14,'Press the Velcro strap down firmly','வெல்க்ரோ பட்டையை உறுதியாக அழுத்தவும்','Child presses velcro hook-and-loop together.','பட்டையை நன்றாக அழுத்தி ஒட்ட வைக்கவும்.','Press the velcro strap down firm!','பட்டையை அழுத்தி ஒட்டு!',NULL,NULL,'2026-11-03 09:20:49'),(915,9,15,'Check that the shoe is secure','காலணி காலில் உறுதியாக உள்ளதா என சரிபார்க்கவும்','Child tugs gently to ensure strap holds.','காலணி கழன்று விடாமல் உள்ளதா என உறுதிசெய்யவும்.','Make sure the shoe is on tight!','காலணி உறுதியாக உள்ளதா எனப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(916,9,16,'Repeat the same sequence with the other shoe','மற்றொரு காலணியையும் அவ்வாறே அணியவும்','Child repeats procedure for second foot.','மற்றொரு காலணியையும் அடுத்த காலில் வரிசையாக அணியவும்.','Now put on your other shoe the same way!','அடுத்த காலணியையும் அதேபோல் போடு!',NULL,NULL,'2026-11-03 09:20:49'),(917,9,17,'Check that both shoes are correctly positioned and stand up safely','இரு காலணிகளும் சரியாக உள்ளதா எனப் பார்த்து எழுந்து நிற்கவும்','Child stands up safely and tests balance.','பாதுகாப்பாக எழுந்து நின்று இரு காலணிகளையும் பார்க்கவும்.','Stand up tall and steady on both feet!','எழுந்து நேராக நில்!',NULL,NULL,'2026-11-03 09:20:49'),(918,9,18,'Check that both shoes feel comfortable and secure','இரு காலணிகளும் வசதியாகவும் சரியாகவும் உள்ளதா என உறுதிசெய்யவும்','Child takes test steps.','நடந்து பார்த்து இரு காலணிகளும் வசதியாக உள்ளதை உறுதிசெய்யவும்.','Stomp your feet! You are ready to walk and play!','குதித்துப் பார்! காலணிகள் சூப்பராக உள்ளன!',NULL,NULL,'2026-11-03 09:20:49'),(1001,10,1,'Sit in a stable position','நிலையாக அமரவும்','Child sits securely.','குழந்தை நிலையாக அமர வேண்டும்.','Sit nice and steady!','நிலையாக அமர்ந்து கொள்!',NULL,NULL,'2026-11-03 09:20:49'),(1002,10,2,'Identify the right and left shoe','வலது மற்றும் இடது காலணியை அடையாளம் காணவும்','Child distinguishes right and left shoe.','வலது மற்றும் இடது காலணிகளை அடையாளம் காணவும்.','Find the right shoe and the left shoe!','வலது மற்றும் இடது காலணியைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1003,10,3,'Pick up the correct shoe','சரியான காலணியை எடுக்கவும்','Child selects appropriate shoe.','அணிய வேண்டிய காலணியை எடுக்கவும்.','Pick up your shoe!','காலணியை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1004,10,4,'Loosen/open the shoelaces sufficiently','காலணிக் கயிறுகளை தளர்த்தவும்','Child loosens laces and pulls tongue forward.','கயிறுகளை தளர்த்தி நாக்குப் பகுதியை முன்னோக்கி இழுக்கவும்.','Loosen up the laces so it opens wide!','கயிறுகளை தளர்த்தி அகலமாக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1005,10,5,'Hold the shoe open','காலணியைத் திறந்து பிடிக்கவும்','Child holds collar open.','காலணியின் திறப்புப் பகுதியை அகலமாகப் பிடிக்கவும்.','Hold the shoe open with both hands!','இரு கைகளாலும் காலணியைத் திறந்து பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1006,10,6,'Place the toes into the shoe','கால் விரல்களை காலணிக்குள் வைக்கவும்','Child slides toes into opening.','கால் விரல்களை காலணிக்குள் வைக்கவும்.','Put your toes in!','விரல்களை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(1007,10,7,'Slide the foot forward','பாதத்தை முன்னோக்கி தள்ளவும்','Child pushes foot forward into toe box.','பாதத்தை காலணிக்குள் முன்னோக்கி நகர்த்தவும்.','Slide your foot all the way forward!','பாதத்தை முன்னால் தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(1008,10,8,'Push the heel down','குதிக்காலை கீழே அழுத்தவும்','Child pushes heel into rear footbed.','குதிக்காலை காலணிக்குள் கீழே அழுத்தவும்.','Push your heel down into the shoe!','குதிக்காலை கீழே அழுத்து!',NULL,NULL,'2026-11-03 09:20:49'),(1009,10,9,'Adjust the tongue of the shoe','காலணியின் நாக்குப் பகுதியை நேராக்கவும்','Child pulls tongue flat against instep.','நாக்குப் பகுதியை சுருக்கமின்றி நேராக இழுத்து விடவும்.','Pull the tongue straight and flat!','நாக்குப் பகுதியை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1010,10,10,'Pull the laces to adjust the shoe','கயிறுகளை இழுத்து காலணியை இறுக்கவும்','Child pulls criss-cross laces snug.','கயிறுகளை இழுத்து பாதம் நன்கு பொருந்துமாறு இறுக்கவும்.','Pull the laces snug around your foot!','கயிறுகளை இழுத்து இறுக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1011,10,11,'Tie the shoelaces securely','காலணிக் கயிறுகளை முடிச்சுப் போடவும்','Child ties knots and loops.','கயிறுகளை சுருக்குப் போட்டு முடிச்சு கட்டவும்.','Tie up your laces with a nice knot!','கயிறுகளை முடிச்சு போடு!',NULL,NULL,'2026-11-03 09:20:49'),(1012,10,12,'Repeat with the other shoe','மற்றொரு காலணியையும் அவ்வாறே அணியவும்','Child puts on second lace-up shoe.','மற்றொரு காலணியையும் அடுத்த காலில் அணியவும்.','Now put on your other lace shoe!','அடுத்த காலணியையும் போடு!',NULL,NULL,'2026-11-03 09:20:49'),(1013,10,13,'Check that both shoes are comfortable and secure','இரு காலணிகளும் வசதியாகவும் சரியாகவும் உள்ளதா என உறுதிசெய்யவும்','Child stands and verifies fit.','எழுந்து நின்று இரு காலணிகளும் வசதியாக உள்ளதை உறுதிசெய்யவும்.','Laced up tight and ready to run!','கயிறு கட்டியாச்சு! விளையாடப் போகலாம்!',NULL,NULL,'2026-11-03 09:20:49'),(1101,11,1,'Sit upright at the table','மேஜையில் நேராக அமரவும்','Child takes stable upright posture in chair.','குழந்தை நாற்காலியில் மேஜை முன் நேராக அமர வேண்டும்.','Sit up tall and straight at the table!','மேஜை முன் நேராக அமர்ந்து கொள்!',NULL,NULL,'2026-11-03 09:20:49'),(1102,11,2,'Position the plate within comfortable reach and look at the rice and gravy','தட்டை வசதியாக வைத்து உணவைப் பார்க்கவும்','Child positions food plate within forearm reach.','தட்டை கைகளுக்கு எட்டும் தூரத்தில் வைத்து உணவைப் பார்க்கவும்.','Put your plate in front of you and look at the yummy food!','தட்டை எட்டும் தூரத்தில் வைத்துப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(1103,11,3,'Take an appropriate amount of rice using the fingers','விரல்களால் தேவையான அளவு சாதத்தை எடுக்கவும்','Child uses fingers to gather small mound of rice.','கை விரல்களால் ஒரு பிடி சாதத்தை தனியாக எடுக்கவும்.','Gather a small portion of rice with your fingers!','விரல்களால் கொஞ்சம் சாதத்தை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1104,11,4,'Add an appropriate amount of gravy/curry','தேவையான அளவு குழம்பைச் சேர்க்கவும்','Child pulls curry over to the rice portion.','தேவையான அளவு குழம்பை அந்த சாதத்தோடு சேர்க்கவும்.','Mix a little bit of gravy into your rice!','கொஞ்சம் குழம்பை சாதத்தில் சேர்!',NULL,NULL,'2026-11-03 09:20:49'),(1105,11,5,'Mix the rice and gravy using the fingers','விரல்களால் சாதமும் குழம்பும் பிசையவும்','Child uses fingers to blend rice and gravy together.','விரல்களால் சாதத்தையும் குழம்பையும் நன்றாகப் பிசையவும்.','Mix the rice and gravy nicely together!','சாதத்தையும் குழம்பையும் பிசை!',NULL,NULL,'2026-11-03 09:20:49'),(1106,11,6,'Gather an appropriate-sized portion of the mixed rice','பிசைந்த சாதத்தை வாய் அளவிற்கு உருட்டவும்','Child gathers a bite-sized portion.','ஒரு வாய் அளவிற்கு தேவையான சாதத்தை விரல்களால் ஒன்றாகச் சேர்க்கவும்.','Gather a nice bite-sized portion!','ஒரு வாய் அளவு சாதத்தை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1107,11,7,'Shape/gather the food using the fingers and palm as appropriate','விரல்களால் சாதத்தை உருட்டிப் பிடிக்கவும்','Child shapes portion into manageable morsel.','விரல்களின் உதவியுடன் சாதத்தை சிறிய உருண்டையாக உருட்டவும்.','Shape it into a neat little bite with your fingers!','விரல்களால் சாதத்தை உருண்டை செய்!',NULL,NULL,'2026-11-03 09:20:49'),(1108,11,8,'Bring the food toward the mouth and open the mouth','உணவை வாயின் அருகில் கொண்டு வந்து வாயைத் திறக்கவும்','Child moves hand smoothly to open mouth.','உணவை வாயின் அருகில் கொண்டு வந்து வாயை அகலத் திறக்கவும்.','Bring the food to your mouth and open wide! Ahh!','உணவை வாயருகே கொண்டு வா! வாயைத் திற! ஆ!',NULL,NULL,'2026-11-03 09:20:49'),(1109,11,9,'Place the food into the mouth and move the hand away from the mouth','உணவை வாயில் வைத்து கையை எடுக்கவும்','Child deposits food using thumb push without touching lips with whole palm.','உணவை வாய்க்குள் வைத்து கையை வாயிலிருந்து அகற்றவும்.','Put the food in your mouth and move your hand back!','உணவை வாயில் வைத்து கையை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1110,11,10,'Chew and swallow the food','உணவை மென்று விழுங்கவும்','Child closes mouth, chews thoroughly, and swallows.','வாயை மூடி உணவை நன்றாக மென்று விழுங்கவும்.','Chew your food nicely and swallow!','நன்றாக மென்று விழுங்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1111,11,11,'Return the hand to the plate','கையை மீண்டும் தட்டிற்கு கொண்டு வரவும்','Child rests hand back near plate.','கையை மீண்டும் தட்டின் பக்கம் கொண்டு வரவும்.','Bring your hand back down to your plate!','கையை தட்டின் பக்கம் கொண்டு வா!',NULL,NULL,'2026-11-03 09:20:49'),(1112,11,12,'Repeat the sequence with the next portion','அடுத்த பிடி உணவிற்கும் அவ்வாறே செய்யவும்','Child gathers subsequent bite.','அடுத்த பிடி சாதத்தையும் குழம்புடன் சேர்த்து பிசைந்து எடுக்கவும்.','Now gather your next yummy bite!','அடுத்த பிடி சாதத்தை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1113,11,13,'Continue until the appropriate amount of food is eaten','போதுமான அளவு உணவு சாப்பிடும் வரை தொடரவும்','Child continues eating self-paced meal.','வயிறு நிறையும் வரை முறையாக சாப்பிட்டு முடிக்கவும்.','Keep eating until your tummy is happy and full!','வயிறு நிறையும் வரை சாப்பிடு!',NULL,NULL,'2026-11-03 09:20:49'),(1114,11,14,'Wipe/clean the hands','கைகளைத் துடைத்து சுத்தம் செய்யவும்','Child washes or wipes fingers with napkin.','சாப்பிட்டு முடித்ததும் கைகளைத் துடைத்து கழுவவும்.','Clean your hands with water and a towel! All done!','கைகளை நன்றாகக் கழுவித் துடைத்து விடு! அருமை!',NULL,NULL,'2026-11-03 09:20:49'),(1201,12,1,'Position the plate within comfortable reach and look at the breakfast item','தட்டை வசதியாக வைத்து சிற்றுண்டியைப் பார்க்கவும்','Child sits upright facing idli/dosa/roti.','குழந்தை நேராக அமர்ந்து தட்டில் உள்ள இட்லி, தோசையைப் பார்க்க வேண்டும்.','Sit upright and look at your delicious breakfast!','நேராக அமர்ந்து சிற்றுண்டியைப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(1202,12,2,'Reach toward the food with the preferred hand','விருப்பமான கையால் உணவை நோக்கி நீட்டவும்','Child extends preferred eating hand.','சாப்பிடும் கையை உணவு தட்டை நோக்கி நீட்டவும்.','Reach your hand toward the food!','கையை தட்டின் பக்கம் கொண்டு வா!',NULL,NULL,'2026-11-03 09:20:49'),(1203,12,3,'Pick up the food or an appropriate portion','உணவின் ஒரு பகுதியை எடுக்கவும்','Child grasps edge of breakfast food.','உணவின் ஒரு விளிம்பை விரல்களால் பிடிக்கவும்.','Pick up a piece of the food!','உணவின் ஒரு பகுதியை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1204,12,4,'Break the food into a manageable-sized piece when required','உணவை தேவையான சிறிய துண்டாகப் பிய்க்கவும்','Child uses fingers to tear off bite-sized morsel.','கை விரல்களால் ஒரு வாய் அளவிற்கு உணவைப் பிய்க்கவும்.','Tear off a small bite-sized piece!','சிறிய துண்டாகப் பிய்!',NULL,NULL,'2026-11-03 09:20:49'),(1205,12,5,'Hold the food securely using the fingers','விரல்களால் உணவை உறுதியாகப் பிடிக்கவும்','Child secures piece between thumb and fingers.','பிய்த்த உணவை விரல்களுக்கு இடையே கெட்டியாகப் பிடிக்கவும்.','Hold the piece securely with your fingers!','விரல்களால் உணவைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1206,12,6,'Add or dip into an appropriate accompaniment such as chutney or sambar, when applicable','சட்னி அல்லது சாம்பாரில் தொட்டு எடுக்கவும்','Child dips food lightly into chutney/sambar.','உணவை சட்னி அல்லது சாம்பாரில் தொட்டு எடுக்கவும்.','Dip your food into the yummy chutney or sambar!','சட்னி அல்லது சாம்பாரில் தொடு!',NULL,NULL,'2026-11-03 09:20:49'),(1207,12,7,'Bring the food toward the mouth and open the mouth','உணவை வாயருகே கொண்டு வந்து வாயைத் திறக்கவும்','Child transports food to open mouth.','உணவை வாயின் அருகில் கொண்டு வந்து வாயைத் திறக்கவும்.','Bring the food to your mouth and open wide! Ahh!','உணவை வாயருகே கொண்டு வா! வாயைத் திற!',NULL,NULL,'2026-11-03 09:20:49'),(1208,12,8,'Place the food into the mouth','உணவை வாய்க்குள் வைக்கவும்','Child places food onto tongue.','உணவை வாய்க்குள் மெதுவாக வைக்கவும்.','Put the bite into your mouth!','உணவை வாயில் வை!',NULL,NULL,'2026-11-03 09:20:49'),(1209,12,9,'Move the hand away from the mouth','கையை வாயிலிருந்து அகற்றவும்','Child releases food and moves hand down.','உணவை வாயில் வைத்ததும் கையை வெளியே கொண்டு வரவும்.','Move your hand away!','கையை வெளியே எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1210,12,10,'Chew and swallow the food','உணவை மென்று விழுங்கவும்','Child chews food well and swallows.','உணவை நன்றாக மென்று விழுங்கவும்.','Chew, chew, chew, and swallow!','மென்று விழுங்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1211,12,11,'Return the hand toward the plate','கையை மீண்டும் தட்டின் பக்கம் கொண்டு வரவும்','Child positions hand for next piece.','கையை மீண்டும் தட்டின் பக்கம் கொண்டு வரவும்.','Rest your hand by the plate!','கையை தட்டின் பக்கம் வை!',NULL,NULL,'2026-11-03 09:20:49'),(1212,12,12,'Pick up the next appropriate portion','அடுத்த துண்டு உணவை எடுக்கவும்','Child prepares next bite.','அடுத்த துண்டு உணவை பிய்த்து எடுக்கவும்.','Break off the next piece!','அடுத்த துண்டைப் பிய்!',NULL,NULL,'2026-11-03 09:20:49'),(1213,12,13,'Repeat the sequence until the appropriate amount is eaten','சாப்பிட்டு முடிக்கும் வரை தொடரவும்','Child finishes meal self-paced.','வயிறு நிறையும் வரை முறையாக சாப்பிட்டு முடிக்கவும்.','Keep eating until your tummy is happy!','வயிறு நிறையும் வரை சாப்பிடு!',NULL,NULL,'2026-11-03 09:20:49'),(1214,12,14,'Clean/wipe the hands','கைகளைத் துடைத்து சுத்தம் செய்யவும்','Child washes or wipes mouth and hands.','சாப்பிட்டதும் கைகளையும் வாயையும் சுத்தமாகத் துடைக்கவும்.','Wash and dry your hands! You did wonderful!','கைகளைக் கழுவித் துடைத்து விடு! மிக அருமை!',NULL,NULL,'2026-11-03 09:20:49'),(1311,13,11,'Close the lips around the spoon','கரண்டியின் மேல் உதடுகளை மூடவும்','Child seals upper lip over spoon bowl to clear food.','கரண்டியில் உள்ள உணவை எடுக்க உதடுகளை மூடவும்.','Close your lips over the spoon to take the food!','உதடுகளை மூடி உணவை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1312,13,12,'Remove the spoon from the mouth','கரண்டியை வாயிலிருந்து வெளியே எடுக்கவும்','Child withdraws spoon horizontally.','கரண்டியை வாயிலிருந்து வெளியே எடுக்கவும்.','Take the spoon out of your mouth!','கரண்டியை வெளியே எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1313,13,13,'Keep the food in the mouth','உணவை வாய்க்குள் வைத்திருக்கவும்','Child retains food bolus in oral cavity.','உணவை சிந்தாமல் வாய்க்குள் வைத்திருக்கவும்.','Keep the yummy food inside your mouth!','உணவை வாய்க்குள் வை!',NULL,NULL,'2026-11-03 09:20:49'),(1314,13,14,'Chew the food as needed','உணவை நன்றாக மெல்லவும்','Child masticates food thoroughly.','உணவை பற்களால் நன்றாக மெல்லவும்.','Chew your food nicely!','நன்றாக மெல்லு!',NULL,NULL,'2026-11-03 09:20:49'),(1315,13,15,'Swallow the food','உணவை விழுங்கவும்','Child swallows food completely.','உணவை முழுமையாக விழுங்கவும்.','Swallow the food down!','உணவை விழுங்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1316,13,16,'Lower the spoon toward the bowl/plate','கரண்டியை மீண்டும் கிண்ணத்தை நோக்கி இறக்கவும்','Child lowers empty spoon to food dish.','கரண்டியை மீண்டும் கிண்ணத்தை நோக்கி கீழே இறக்கவும்.','Lower your spoon back to the bowl!','கரண்டியை மீண்டும் கிண்ணத்துக்குக் கொண்டு வா!',NULL,NULL,'2026-11-03 09:20:49'),(1317,13,17,'Scoop the next appropriate amount of food','அடுத்த வாய் உணவை அள்ளவும்','Child scoops second bite.','அடுத்த வாய் உணவை கரண்டியில் அள்ளவும்.','Scoop up another delicious bite!','அடுத்த வாய் உணவை அள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(1318,13,18,'Repeat the sequence until the desired portion is eaten','சாப்பிட்டு முடிக்கும் வரை தொடரவும்','Child continues spoon feeding independently.','வயிறு நிறையும் வரை கரண்டியால் சாப்பிட்டு முடிக்கவும்.','Keep eating until your bowl is clean!','முழுமையாக சாப்பிட்டு முடி!',NULL,NULL,'2026-11-03 09:20:49'),(1319,13,19,'Place the spoon down when finished','சாப்பிட்டு முடித்ததும் கரண்டியை கீழே வைக்கவும்','Child rests spoon on plate or table.','சாப்பிட்டு முடித்ததும் கரண்டியை தட்டில் வைக்கவும்.','Put your spoon down on the table!','கரண்டியை கீழே வை!',NULL,NULL,'2026-11-03 09:20:49'),(1320,13,20,'Check that the eating area is reasonably clean','சாப்பிட்ட இடத்தை சரிபார்க்கவும்','Child checks table for dropped food.','சாப்பிட்ட மேஜை சுத்தமாக உள்ளதா எனப் பார்க்கவும்.','Look at the table! Nice and clean!','மேஜை சுத்தமாக உள்ளதா எனப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(1321,13,21,'Wipe the mouth/hands if needed','வாய் மற்றும் கைகளைத் துடைக்கவும்','Child uses napkin to clean mouth and hands.','வாய் மற்றும் கைகளை நாப்கினால் சுத்தமாகத் துடைக்கவும்.','Wipe your mouth and smile! Super job with the spoon!','வாயைத் துடைத்து சிரி! அருமையாக சாப்பிட்டாய்!',NULL,NULL,'2026-11-03 09:20:49'),(1601,16,1,'Move to a private changing area','தனிப்பட்ட அறைக்குச் செல்லவும்','Guide child to private area for dressing.','குழந்தையை தனிப்பட்ட உடை மாற்றும் இடத்திற்கு அழைத்துச் செல்லவும்.','Let us step into your changing area!','உடை மாற்றும் அறைக்கு வா!',NULL,NULL,'2026-11-03 09:20:48'),(1602,16,2,'Pick up the underwear','உள்ளாடையை எடுக்கவும்','Child picks up clean briefs.','சுத்தமான உள்ளாடையை எடுக்கவும்.','Pick up your clean underwear!','உள்ளாடையை எடு!',NULL,NULL,'2026-11-03 09:20:48'),(1603,16,3,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child finds waistband tag on back.','பின்பக்க லேபிளைக் கண்டறியவும்.','Find the tag on the back!','பின்பக்க லேபிளைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1604,16,4,'Identify the waistband','இடுப்புப் பட்டையைக் கண்டறியவும்','Child locates elastic top.','எலாஸ்டிக் இடுப்புப் பட்டையைத் தொடவும்.','Find the waistband!','இடுப்புப் பட்டையைத் தொடு!',NULL,NULL,'2026-11-03 09:20:48'),(1605,16,5,'Identify the right and left leg openings','இரு கால் துவாரங்களையும் அறியவும்','Child locates both leg openings.','இரு கால் துவாரங்களையும் அடையாளம் காணவும்.','Find both leg holes!','இரு துவாரங்களையும் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(1606,16,6,'Hold the waistband with both hands','இரு கைகளாலும் இடுப்புப் பட்டையைப் பிடிக்கவும்','Child grasps sides of waistband.','இடுப்புப் பட்டையை இரு கைகளாலும் பிடிக்கவும்.','Hold the waistband with both hands!','இரு கைகளாலும் பட்டையைப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1607,16,7,'Open the waistband','இடுப்புப் பட்டையை விரிக்கவும்','Child stretches opening wide.','இடுப்புப் பட்டையை விரிக்கவும்.','Stretch the waistband open wide!','பட்டையை அகலமாக விரி!',NULL,NULL,'2026-11-03 09:20:48'),(1608,16,8,'Step one foot into the corresponding leg opening','ஒரு காலை துவாரத்தில் வைக்கவும்','Child steps foot in.','ஒரு பாதத்தை உள்ளே வைக்கவும்.','Step one foot into the leg hole!','ஒரு காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:48'),(1609,16,9,'Push the foot through the opening','பாதத்தை துவாரம் வழியே வெளியே தள்ளவும்','Child extends foot completely through.','பாதத்தை வெளியே தள்ளவும்.','Push your foot all the way through!','பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:48'),(1610,16,10,'Step the other foot into the other leg opening','மற்றொரு காலை அடுத்த துவாரத்தில் வைக்கவும்','Child steps second foot in.','அடுத்த பாதத்தை மற்ற துவாரத்தில் வைக்கவும்.','Step your other foot in!','அடுத்த காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:48'),(1611,16,11,'Push the second foot through','இரண்டாவது பாதத்தையும் வெளியே தள்ளவும்','Child pushes foot through.','இரண்டாவது பாதத்தை வெளியே தள்ளவும்.','Push your other foot all the way through!','மறு பாதத்தையும் வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:48'),(1612,16,12,'Pull the underwear upward to the knees','முழங்கால் வரை மேலே இழுக்கவும்','Child pulls briefs to knees.','உள்ளாடையை முழங்கால் வரை இழுக்கவும்.','Pull up to your knees!','முழங்கால் வரை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(1613,16,13,'Pull the underwear upward toward the thighs','தொடை வரை மேலே இழுக்கவும்','Child pulls briefs onto thighs.','உள்ளாடையை தொடை வரை இழுக்கவும்.','Pull up to your thighs!','தொடை வரை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(1614,16,14,'Pull the waistband upward toward the waist','இடுப்பு வரை மேலே இழுக்கவும்','Child pulls waistband over hips to waist.','இடுப்புப் பட்டையை இடுப்பு வரை மேலே இழுக்கவும்.','Pull the waistband up to your waist!','இடுப்பு வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(1615,16,15,'Adjust the front and back','முன்புறம் மற்றும் பின்புறத்தை சரிசெய்யவும்','Child ensures coverage is balanced.','முன்புறமும் பின்புறமும் சீராக உள்ளதா என சரிசெய்யவும்.','Adjust the front and back evenly!','முன்பக்கமும் பின்பக்கமும் சரிசெய்!',NULL,NULL,'2026-11-03 09:20:48'),(1616,16,16,'Check that both legs are correctly positioned','இரு கால்களும் சரியாக உள்ளதா எனப் பார்க்கவும்','Child checks leg openings fit comfortably.','கால் துவாரங்கள் வசதியாக உள்ளதா எனப் பார்க்கவும்.','Make sure both legs feel comfy!','இரு கால்களையும் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(1617,16,17,'Straighten the waistband','இடுப்புப் பட்டையை நேராக்கவும்','Child flattens elastic waistband.','இடுப்புப் பட்டையை சுருக்கமின்றி நேராக்கவும்.','Straighten your waistband flat!','இடுப்புப் பட்டையை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(1618,16,18,'Smooth the underwear around the hips and thighs','இடுப்பு மற்றும் தொடைகளில் நேராக்கவும்','Child smooths fabric.','சுருக்கங்களை கை வைத்து நீக்கவும்.','Smooth down the sides!','பக்கவாட்டில் நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(1619,16,19,'Check that the underwear is comfortable and secure','உள்ளாடை வசதியாகவும் சரியாகவும் உள்ளதா என உறுதிசெய்யவும்','Child confirms comfort.','உள்ளாடை வசதியாக உள்ளதை உறுதிசெய்யவும்.','Comfortable and snug! Great job!','உள்ளாடை வசதியாக உள்ளது! சபாஷ்!',NULL,NULL,'2026-11-03 09:20:48'),(1620,16,20,'Put the outer clothing over the undergarment','உள்ளாடையின் மேல் வெளிப்புற உடையை அணியவும்','Child is ready for pants or shorts.','இப்போது கால்சட்டை அணியத் தயாராகலாம்.','Now you are ready for your shorts or trousers!','இப்போது கால்சட்டை போடலாம்!',NULL,NULL,'2026-11-03 09:20:48'),(1701,17,1,'Look at the T-shirt','டி-சர்ட்டைப் பார்க்கவும்','Child focuses attention on the T-shirt placed flat.','குழந்தையை தட்டையாக வைக்கப்பட்டுள்ள டி-சர்ட்டைப் பார்க்கச் சொல்லவும்.','Look at your pretty T-shirt!','உன் அழகான டி-சர்ட்டைப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(1702,17,2,'Pick up the T-shirt using both hands','இரு கைகளாலும் டி-சர்ட்டை எடுக்கவும்','Child picks up the T-shirt using both hands.','இரு கைகளாலும் டி-சர்ட்டை எடுக்கவும்.','Pick up your T-shirt with two hands!','இரு கைகளாலும் டி-சர்ட்டை எடு!',NULL,NULL,'2026-11-03 09:20:48'),(1703,17,3,'Identify the front and back of the T-shirt','முன்புறம் மற்றும் பின்புறத்தை அடையாளம் காணவும்','Child identifies front design or back tag.','முன்பக்க வடிவமைப்பு அல்லது பின்பக்க லேபிளை அடையாளம் காணவும்.','Find the front picture and back tag!','முன்பக்க படத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1704,17,4,'Identify the neck opening','கழுத்துத் துவாரத்தை அடையாளம் காணவும்','Child locates the neck opening.','கழுத்துத் துவாரத்தைத் தொட்டுப் பார்க்கவும்.','Find the neck hole!','கழுத்துத் துவாரத்தைத் தொடு!',NULL,NULL,'2026-11-03 09:20:48'),(1705,17,5,'Hold the T-shirt near the shoulder areas','தோள்பட்டைப் பகுதிகளைப் பிடிக்கவும்','Child grips T-shirt near shoulder seams.','தோள்பட்டைப் பகுதிகளை இரு கைகளாலும் பிடிக்கவும்.','Hold the T-shirt at the shoulders!','தோள்பட்டையில் டி-சர்ட்டைப் பிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1706,17,6,'Lift the T-shirt to chest level','டி-சர்ட்டை மார்பு உயரத்திற்கு உயர்த்தவும்','Child lifts T-shirt to chest level.','டி-சர்ட்டை மார்பு உயரத்திற்கு தூக்கவும்.','Lift the T-shirt up high to your chest!','மார்பு உயரத்திற்கு தூக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(1707,17,7,'Put the head through the neck opening','தலையை கழுத்துத் துவாரத்தில் நுழைக்கவும்','Child guides head through collar opening.','தலையை கழுத்துத் துவாரத்திற்குள் நுழைக்கவும்.','Pop your head through the neck hole! Peekaboo!','தலையை உள்ளே நுழை! எட்டிப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(1708,17,8,'Pull the T-shirt down over the head','தலையைக் கடந்து கீழே இழுக்கவும்','Child pulls collar down onto neck.','டி-சர்ட்டை கழுத்து வரை கீழே இழுக்கவும்.','Pull the shirt down over your head!','தலையைக் கடந்து கீழே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(1709,17,9,'Find the right sleeve opening','வலது கை துவாரத்தைக் கண்டறியவும்','Child locates right sleeve.','வலது கைத் துவாரத்தைக் கண்டறியவும்.','Find the right sleeve hole!','வலது கைத் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1710,17,10,'Put the right arm through the right sleeve','வலது கையை வலது குழாயில் நுழைக்கவும்','Child pushes right hand and arm through.','வலது கையை குழாயில் நுழைத்து வெளியே கொண்டு வரவும்.','Push your right arm through the sleeve!','வலது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:48'),(1711,17,11,'Pull the right sleeve toward the shoulder','வலது கையை தோள்பட்டை வரை இழுக்கவும்','Child pulls right sleeve up.','வலது கை சட்டையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the sleeve up on your right shoulder!','தோள்பட்டை வரை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(1712,17,12,'Find the left sleeve opening','இடது கை துவாரத்தைக் கண்டறியவும்','Child locates left sleeve.','இடது கைத் துவாரத்தைக் கண்டறியவும்.','Find the left sleeve hole!','இடது கைத் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1713,17,13,'Put the left arm through the left sleeve','இடது கையை இடது குழாயில் நுழைக்கவும்','Child pushes left hand and arm through.','இடது கையை குழாயில் நுழைத்து வெளியே கொண்டு வரவும்.','Push your left arm through the sleeve!','இடது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:48'),(1714,17,14,'Pull the left sleeve toward the shoulder','இடது கையை தோள்பட்டை வரை இழுக்கவும்','Child pulls left sleeve up.','இடது கை சட்டையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the sleeve up on your left shoulder!','தோள்பட்டை வரை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(1715,17,15,'Pull the front of the T-shirt down','முன்பகுதியை கீழே இழுக்கவும்','Child pulls front hem down over torso.','முன்பக்க விளிம்பைப் பிடித்து கீழ்நோக்கி இழுக்கவும்.','Pull the front of your shirt down!','முன்பக்கத்தை கீழே இழு!',NULL,NULL,'2026-11-03 09:20:48'),(1716,17,16,'Pull the back of the T-shirt down','பின்பகுதியை கீழே இழுக்கவும்','Child reaches back and pulls hem down.','பின்பக்க விளிம்பைப் பிடித்து கீழே இழுத்து விடவும்.','Pull the back of your shirt down smooth!','பின்பக்கத்தை கீழே இழுத்து விடு!',NULL,NULL,'2026-11-03 09:20:48'),(1717,17,17,'Straighten the T-shirt around the shoulders','தோள்பட்டையில் நேராக்கவும்','Child smooths fabric on shoulders.','தோள்பட்டைப் பகுதியில் உள்ள சுருக்கங்களை சரிசெய்யவும்.','Fix your shirt at the shoulders!','தோள்பட்டையை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(1718,17,18,'Straighten the T-shirt around the waist','இடுப்பில் நேராக்கவும்','Child adjusts lower hem around waist.','இடுப்புப் பகுதியில் சட்டையை சுருக்கமின்றி சரிசெய்யவும்.','Straighten your shirt at the waist!','இடுப்பில் நேராக்கு!',NULL,NULL,'2026-11-03 09:20:48'),(1719,17,19,'Check that the T-shirt is correctly positioned and comfortable','டி-சர்ட் வசதியாகவும் சரியாகவும் உள்ளதா எனப் பார்க்கவும்','Child inspects fit.','டி-சர்ட் வசதியாக உள்ளதா என சரிபார்த்து மகிழவும்.','Look in the mirror! You look wonderful!','கண்ணாடியில் பார்! மிக அழகாக உள்ளது!',NULL,NULL,'2026-11-03 09:20:48'),(1801,18,1,'Stand or sit in front of the top','மேலாடையின் முன் நிற்கவும் அல்லது அமரவும்','Child faces top placed flat.','மேலாடைக்கு முன் நேராக நிற்கவும் அல்லது அமரவும்.','Stand or sit in front of your top!','மேலாடையின் முன் அமர்ந்து கொள்!',NULL,NULL,'2026-11-03 09:20:48'),(1802,18,2,'Look at the top','மேலாடையைப் பார்க்கவும்','Child observes open top and buttons.','திறந்துள்ள மேலாடையைப் பார்க்கவும்.','Look at the top!','மேலாடையைப் பார்!',NULL,NULL,'2026-11-03 09:20:48'),(1803,18,3,'Pick up the top using both hands','இரு கைகளாலும் மேலாடையை எடுக்கவும்','Child lifts top.','இரு கைகளாலும் மேலாடையை எடுக்கவும்.','Pick up your top with two hands!','இரு கைகளாலும் மேலாடையை எடு!',NULL,NULL,'2026-11-03 09:20:48'),(1804,18,4,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child finds buttons on front.','முன்பக்க பொத்தான்களை அடையாளம் காணவும்.','Find the front with buttons!','பொத்தான்கள் உள்ள முன்பக்கத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1805,18,5,'Identify the collar/neck opening','காலர் பகுதியை அடையாளம் காணவும்','Child locates collar.','காலர் பகுதியைத் தொடவும்.','Find the collar at the top!','மேலே உள்ள காலரைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1806,18,6,'Identify the right sleeve','வலது கைக்குழாயை அறியவும்','Child locates right sleeve.','வலது கைக்குழாயைக் கண்டறியவும்.','Find the right sleeve!','வலது கைக் குழாயைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1807,18,7,'Identify the left sleeve','இடது கைக்குழாயை அறியவும்','Child locates left sleeve.','இடது கைக்குழாயைக் கண்டறியவும்.','Find the left sleeve!','இடது கைக் குழாயைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:48'),(1808,18,8,'Put the right arm into the right sleeve','வலது கையை வலது குழாயில் நுழைக்கவும்','Child inserts right arm into sleeve.','வலது கையை குழாயில் நுழைக்கவும்.','Slide your right arm in!','வலது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:48'),(1809,18,9,'Pull the right sleeve toward the shoulder','வலது குழாயை தோள்பட்டை வரை இழுக்கவும்','Child pulls right sleeve up.','வலது கையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the right sleeve up high!','தோள்பட்டை வரை இழு!',NULL,NULL,'2026-11-03 09:20:48'),(1810,18,10,'Put the left arm into the left sleeve','இடது கையை இடது குழாயில் நுழைக்கவும்','Child inserts left arm into sleeve.','இடது கையை குழாயில் நுழைக்கவும்.','Slide your left arm in!','இடது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:49'),(1811,18,11,'Pull the left sleeve toward the shoulder','இடது குழாயை தோள்பட்டை வரை இழுக்கவும்','Child pulls left sleeve up.','இடது கையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the left sleeve up high!','தோள்பட்டை வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(1812,18,12,'Pull the top onto both shoulders','மேலாடையை இரு தோள்களிலும் சீராக்கவும்','Child positions top across shoulders.','மேலாடையை இரு தோள்களிலும் சீராகப் பொருத்தவும்.','Settle the top on both shoulders!','தோள்களில் மேலாடையை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1813,18,13,'Straighten the top around the shoulders','தோள்பட்டையில் நேராக்கவும்','Child smooths fabric on shoulders.','தோள்பட்டைப் பகுதியில் உள்ள சுருக்கங்களை நீக்கவும்.','Smooth out the shoulders!','தோள்பட்டையை சரிசெய்!',NULL,NULL,'2026-11-03 09:20:49'),(1814,18,14,'Bring the two front panels together','முன்பக்க இரு விளிம்புகளையும் ஒன்றாகக் கொண்டு வரவும்','Child aligns button and buttonhole edges.','முன்பக்க இரு விளிம்புகளையும் ஒன்றாக இணைக்கவும்.','Bring the front sides together!','இரு பக்கங்களையும் இணை!',NULL,NULL,'2026-11-03 09:20:49'),(1815,18,15,'Locate the top button and corresponding buttonhole','முதல் பொத்தான் மற்றும் துளையைக் கண்டறியவும்','Child finds top button and hole.','முதல் பொத்தானையும் அதன் காஜாவையும் கண்டறியவும்.','Find the top button and hole!','முதல் பொத்தானையும் துளையையும் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1816,18,16,'Hold the buttonhole with one hand','ஒரு கையால் பொத்தான் துளையைப் பிடிக்கவும்','Child holds buttonhole fabric.','ஒரு கையால் காஜா துணியை கெட்டியாகப் பிடிக்கவும்.','Hold the buttonhole steady!','துளையை கெட்டியாகப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1817,18,17,'Hold the button with the other hand','மற்றொரு கையால் பொத்தானைப் பிடிக்கவும்','Child grasps button with pincer grip.','மற்றொரு கையால் பொத்தானை விரல்களால் பிடிக்கவும்.','Hold the button with your fingers!','பொத்தானைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1818,18,18,'Push the button through the buttonhole','பொத்தானை துளைக்குள் தள்ளவும்','Child pushes button through hole.','பொத்தானை துளைக்குள் தள்ளவும்.','Push the button halfway through!','பொத்தானை உள்ளே தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(1819,18,19,'Pull the button completely through','பொத்தானை முழுமையாக வெளியே இழுக்கவும்','Child pulls button through to secure.','பொத்தானை மறுபுறம் இழுத்து மாட்டவும்.','Pull the button completely through!','வெளியே இழுத்து மாட்டிவிடு!',NULL,NULL,'2026-11-03 09:20:49'),(1820,18,20,'Check that the button is secured','பொத்தான் மாட்டப்பட்டுள்ளதை சரிபார்க்கவும்','Child confirms button is fastened.','பொத்தான் சரியாக மாட்டப்பட்டுள்ளதா எனப் பார்க்கவும்.','Good! Button is fastened!','பொத்தான் மாட்டியாச்சு!',NULL,NULL,'2026-11-03 09:20:49'),(1821,18,21,'Repeat the same sequence for the next button','அடுத்த பொத்தானையும் அவ்வாறே மாட்டவும்','Child fastens second button.','அடுத்த பொத்தானையும் துளையோடு இணைத்து மாட்டவும்.','Now do the next button down!','அடுத்த பொத்தானையும் மாட்டு!',NULL,NULL,'2026-11-03 09:20:49'),(1822,18,22,'Continue buttoning from top to bottom','மேலிருந்து கீழ் நோக்கி தொடர்ந்து மாட்டவும்','Child fastens all buttons.','வரிசையாக அனைத்து பொத்தான்களையும் மாட்டவும்.','Button all the way down!','கீழ் வரை எல்லா பொத்தான்களையும் மாட்டு!',NULL,NULL,'2026-11-03 09:20:49'),(1823,18,23,'Pull the top down toward the waist','மேலாடையை இடுப்பு வரை கீழே இழுக்கவும்','Child pulls panels down.','மேலாடையின் கீழ் பகுதியை இடுப்பு வரை இழுத்து விடவும்.','Pull your top down to your waist!','கீழே இழுத்து விடு!',NULL,NULL,'2026-11-03 09:20:49'),(1824,18,24,'Straighten the collar','காலரை நேராக்கவும்','Child adjusts collar neatly.','காலரை சுருக்கமின்றி நேராக்கவும்.','Fix your collar neat and tidy!','காலரை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1825,18,25,'Straighten both sleeves','இரு கைகளையும் நேராக்கவும்','Child smooths sleeves.','இரு கைகளிலும் உள்ள சுருக்கங்களை நீக்கவும்.','Smooth down both sleeves!','கைகளை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1826,18,26,'Check that all required buttons are fastened and the top is positioned comfortably','அனைத்து பொத்தான்களும் மாட்டப்பட்டு வசதியாக உள்ளதா எனப் பார்க்கவும்','Child confirms complete fit.','அனைத்து பொத்தான்களும் மாட்டப்பட்டு வசதியாக உள்ளதா என உறுதிசெய்யவும்.','All buttoned up and looking lovely!','அனைத்தும் சரியாக உள்ளது! மிக அழகு!',NULL,NULL,'2026-11-03 09:20:49'),(1901,19,1,'Stand or sit in front of the jacket','ஜாக்கெட்டின் முன் நிற்கவும் அல்லது அமரவும்','Child faces flat jacket.','ஜாக்கெட்டின் முன் நேராக நிற்கவும் அல்லது அமரவும்.','Stand or sit in front of your jacket!','ஜாக்கெட் முன் நில்!',NULL,NULL,'2026-11-03 09:20:49'),(1902,19,2,'Look at the jacket','ஜாக்கெட்டைப் பார்க்கவும்','Child looks at open jacket.','திறந்துள்ள ஜாக்கெட்டைப் பார்க்கவும்.','Look at the jacket!','ஜாக்கெட்டைப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(1903,19,3,'Pick up the jacket','ஜாக்கெட்டை எடுக்கவும்','Child picks up jacket.','இரு கைகளாலும் ஜாக்கெட்டை எடுக்கவும்.','Pick up your jacket!','ஜாக்கெட்டை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(1904,19,4,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child identifies front zipper.','முன்பக்க ஜிப்பை அடையாளம் காணவும்.','Find the front with the zipper!','ஜிப் உள்ள முன்பக்கத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1905,19,5,'Identify the collar/neck opening','காலர் பகுதியை அடையாளம் காணவும்','Child locates collar.','காலர் பகுதியைத் தொடவும்.','Find the collar at the top!','காலரைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1906,19,6,'Identify the right sleeve','வலது கைக்குழாயை அறியவும்','Child finds right sleeve.','வலது கைக்குழாயைக் கண்டறியவும்.','Find the right sleeve!','வலது கைக் குழாயைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1907,19,7,'Identify the left sleeve','இடது கைக்குழாயை அறியவும்','Child finds left sleeve.','இடது கைக்குழாயைக் கண்டறியவும்.','Find the left sleeve!','இடது கைக் குழாயைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1908,19,8,'Put the right arm into the right sleeve','வலது கையை வலது குழாயில் நுழைக்கவும்','Child slips right arm in.','வலது கையை குழாயில் நுழைக்கவும்.','Slide your right arm into the sleeve!','வலது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:49'),(1909,19,9,'Pull the right sleeve toward the shoulder','வலது குழாயை தோள்பட்டை வரை இழுக்கவும்','Child pulls sleeve up.','வலது கை சட்டையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the sleeve up high on your shoulder!','தோள்பட்டை வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(1910,19,10,'Put the left arm into the left sleeve','இடது கையை இடது குழாயில் நுழைக்கவும்','Child slips left arm in.','இடது கையை குழாயில் நுழைக்கவும்.','Slide your left arm into the sleeve!','இடது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:49'),(1911,19,11,'Pull the left sleeve toward the shoulder','இடது குழாயை தோள்பட்டை வரை இழுக்கவும்','Child pulls sleeve up.','இடது கை சட்டையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the left sleeve up high too!','இதையும் மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(1912,19,12,'Pull the jacket onto both shoulders','ஜாக்கெட்டை இரு தோள்களிலும் சீராக்கவும்','Child settles jacket.','ஜாக்கெட்டை இரு தோள்களிலும் சீராகப் பொருத்தவும்.','Settle the jacket on both shoulders!','தோள்களில் ஜாக்கெட்டை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1913,19,13,'Straighten the jacket around the shoulders','தோள்பட்டையில் நேராக்கவும்','Child smooths fabric.','தோள்பட்டைப் பகுதியில் உள்ள சுருக்கங்களை நீக்கவும்.','Smooth out the shoulders!','தோள்பட்டையை சரிசெய்!',NULL,NULL,'2026-11-03 09:20:49'),(1914,19,14,'Bring the two front sides together','முன்பக்க இரு விளிம்புகளையும் ஒன்றாகக் கொண்டு வரவும்','Child aligns zipper tracks.','இரு ஜிப் விளிம்புகளையும் ஒன்றாகக் கொண்டு வரவும்.','Bring the front zipper sides together!','இரு பக்கங்களையும் இணை!',NULL,NULL,'2026-11-03 09:20:49'),(1915,19,15,'Locate the zipper slider','ஜிப் ஸ்லைடரைக் கண்டறியவும்','Child locates slider.','நகரும் ஜிப் ஸ்லைடரைக் கண்டறியவும்.','Find the zipper slider at the bottom!','கீழே உள்ள ஜிப் ஸ்லைடரைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1916,19,16,'Locate the zipper insertion pin','ஜிப் ஊசியைக் கண்டறியவும்','Child finds insertion pin.','மறுபுறம் உள்ள கம்பியைக் கண்டறியவும்.','Find the insertion pin on the other side!','மறுபக்கக் கம்பியைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1917,19,17,'Hold the zipper slider with one hand','ஒரு கையால் ஜிப் ஸ்லைடரைப் பிடிக்கவும்','Child holds slider steady.','ஒரு கையால் ஸ்லைடரை கெட்டியாகப் பிடிக்கவும்.','Hold the zipper slider steady!','ஸ்லைடரை கெட்டியாகப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1918,19,18,'Hold the insertion pin with the other hand','மற்றொரு கையால் ஊசியைப் பிடிக்கவும்','Child holds pin.','மற்றொரு கையால் கம்பியைப் பிடிக்கவும்.','Hold the pin with your other hand!','கம்பியைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1919,19,19,'Insert the pin completely into the zipper slider','ஊசியை ஸ்லைடருக்குள் முழுமையாக நுழைக்கவும்','Child pushes pin to bottom of slider.','கம்பியை ஸ்லைடருக்குள் கீழே வரை அழுத்தமாக நுழைக்கவும்.','Push the pin all the way into the slider!','கம்பியை உள்ளே தள்ளு! கிளிக்!',NULL,NULL,'2026-11-03 09:20:49'),(1920,19,20,'Hold the bottom of the jacket steady','ஜாக்கெட்டின் கீழ் பகுதியை அசையாமல் பிடிக்கவும்','Child anchors bottom edge.','ஜாக்கெட்டின் கீழ் விளிம்பை அசையாமல் பிடிக்கவும்.','Hold the bottom of the jacket steady!','கீழ் பகுதியை கெட்டியாகப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(1921,19,21,'Pull the zipper slider upward','ஜிப் ஸ்லைடரை மேல்நோக்கி இழுக்கவும்','Child pulls slider up.','ஸ்லைடரை மெதுவாக மேலே இழுக்கவும்.','Pull the zipper up!','ஜிப்பை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(1922,19,22,'Continue pulling the zipper toward the chest','ஜிப்பை மார்பு வரை தொடர்ந்து இழுக்கவும்','Child pulls zipper past tummy to chest.','ஜிப்பை மார்பு பகுதி வரை மேலே இழுத்துச் செல்லவும்.','Zip up past your tummy to your chest!','மார்பு வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(1923,19,23,'Pull the zipper toward the neck','ஜிப்பை கழுத்து வரை இழுக்கவும்','Child pulls toward neck.','ஜிப்பை கழுத்து வரை மேலே கொண்டு வரவும்.','Pull up toward your neck!','கழுத்து வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(1924,19,24,'Release the zipper when the jacket is comfortably closed','வசதியாக மூடியவுடன் ஜிப்பை விடுவிக்கவும்','Child lets go of zipper tab.','போதுமான அளவு மூடியவுடன் ஜிப்பை விடவும்.','Stop and let go when it feels cozy!','போதுமானதும் ஜிப்பை விட்டுவிடு!',NULL,NULL,'2026-11-03 09:20:49'),(1925,19,25,'Straighten the jacket around the shoulders','தோள்பட்டையில் நேராக்கவும்','Child smooths shoulders.','தோள்பட்டைப் பகுதியில் உள்ள சுருக்கங்களை நீக்கவும்.','Smooth out your shoulders!','தோள்பட்டையை சரிசெய்!',NULL,NULL,'2026-11-03 09:20:49'),(1926,19,26,'Straighten the jacket around the waist','இடுப்பில் நேராக்கவும்','Child smooths bottom hem.','இடுப்புப் பகுதியில் சுருக்கங்களை நீக்கவும்.','Straighten around your waist!','இடுப்பில் நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(1927,19,27,'Check that the zipper is fully secured and the jacket is comfortable','ஜிப் சரியாகவும் வசதியாகவும் உள்ளதா எனப் பார்க்கவும்','Child confirms proper fit.','ஜாக்கெட் வசதியாக உள்ளதா என உறுதிசெய்யவும்.','All zipped up and cozy warm!','ஜாக்கெட் போட்டாச்சு! அருமை!',NULL,NULL,'2026-11-03 09:20:49'),(2001,20,1,'Stand or sit in front of the frock','பிராக்கின் முன் நிற்கவும் அல்லது அமரவும்','Child takes stable position facing frock.','பிராக் ஆடையின் முன் நேராக நிற்கவும் அல்லது அமரவும்.','Stand or sit in front of your dress!','உன் அழகான ஆடையின் முன் அமர்ந்து கொள்!',NULL,NULL,'2026-11-03 09:20:49'),(2002,20,2,'Look at the frock','பிராக்கைப் பார்க்கவும்','Child looks at dress design and openings.','பிராக் ஆடையைப் பார்க்கவும்.','Look at the pretty frock!','ஆடையைப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2003,20,3,'Pick up the frock using both hands','இரு கைகளாலும் பிராக்கை எடுக்கவும்','Child lifts frock with two hands.','இரு கைகளாலும் ஆடையை எடுக்கவும்.','Pick up your frock with both hands!','இரு கைகளாலும் ஆடையை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(2004,20,4,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child finds front bodice and back tag.','முன்பக்க அமைப்பையும் பின்பக்க லேபிளையும் அடையாளம் காணவும்.','Find the front and back of the dress!','முன்பக்கத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2005,20,5,'Identify the neck opening','கழுத்துத் துவாரத்தை அறியவும்','Child locates neck hole.','கழுத்துத் துவாரத்தைக் கண்டறியவும்.','Find the neck opening at the top!','கழுத்துத் துவாரத்தைத் தொடு!',NULL,NULL,'2026-11-03 09:20:49'),(2006,20,6,'Identify the right sleeve','வலது கைக்குழாயை அறியவும்','Child finds right sleeve.','வலது கைக்குழாயைக் கண்டறியவும்.','Find the right sleeve!','வலது கைக் குழாயைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2007,20,7,'Identify the left sleeve','இடது கைக்குழாயை அறியவும்','Child finds left sleeve.','இடது கைக்குழாயைக் கண்டறியவும்.','Find the left sleeve!','இடது கைக் குழாயைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2008,20,8,'Hold the frock near the shoulders','தோள்பட்டைப் பகுதிகளைப் பிடிக்கவும்','Child holds dress by shoulders.','ஆடையின் தோள்பட்டைப் பகுதிகளைப் பிடிக்கவும்.','Hold the frock by the shoulders!','தோள்பட்டையில் ஆடையைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2009,20,9,'Lift the frock to chest level','பிராக்கை மார்பு உயரத்திற்கு உயர்த்தவும்','Child raises dress up.','ஆடையை மார்பு உயரத்திற்கு தூக்கவும்.','Lift the dress up high to your chest!','மார்பு உயரத்திற்கு தூக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2010,20,10,'Put the head through the neck opening','தலையை கழுத்துத் துவாரத்தில் நுழைக்கவும்','Child ducks head into neck hole.','தலையை கழுத்துத் துவாரத்திற்குள் நுழைக்கவும்.','Pop your head through the neck hole! Peekaboo!','தலையை உள்ளே நுழை! பீக்கபூ!',NULL,NULL,'2026-11-03 09:20:49'),(2011,20,11,'Pull the frock down over the head','தலையைக் கடந்து பிராக்கை கீழே இழுக்கவும்','Child brings dress down around neck.','ஆடையை கழுத்து வரை கீழே இழுக்கவும்.','Pull the frock down around your neck!','தலையைக் கடந்து கீழே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2012,20,12,'Find the right sleeve opening','வலது கை துவாரத்தைக் கண்டறியவும்','Child locates right armhole.','வலது கைத் துவாரத்தைக் கண்டறியவும்.','Find the right sleeve hole!','வலது கைத் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2013,20,13,'Put the right arm through the right sleeve','வலது கையை வலது குழாயில் நுழைக்கவும்','Child passes right arm through.','வலது கையை குழாயில் நுழைத்து வெளியே கொண்டு வரவும்.','Push your right arm through!','வலது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:49'),(2014,20,14,'Pull the right sleeve toward the shoulder','வலது குழாயை தோள்பட்டை வரை இழுக்கவும்','Child pulls right sleeve up onto shoulder.','வலது கையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the sleeve up on your shoulder!','தோள்பட்டை வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2015,20,15,'Find the left sleeve opening','இடது கை துவாரத்தைக் கண்டறியவும்','Child locates left armhole.','இடது கைத் துவாரத்தைக் கண்டறியவும்.','Find the left sleeve hole!','இடது கைத் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2016,20,16,'Put the left arm through the left sleeve','இடது கையை இடது குழாயில் நுழைக்கவும்','Child passes left arm through.','இடது கையை குழாயில் நுழைத்து வெளியே கொண்டு வரவும்.','Push your left arm through!','இடது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:49'),(2017,20,17,'Pull the left sleeve toward the shoulder','இடது குழாயை தோள்பட்டை வரை இழுக்கவும்','Child pulls left sleeve onto shoulder.','இடது கையை தோள்பட்டை வரை மேலே இழுக்கவும்.','Pull the other sleeve up on your shoulder!','இதையும் மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2018,20,18,'Pull the upper part of the frock down over the trunk','மேற்பகுதியை உடல் மீது கீழே இழுக்கவும்','Child pulls bodice down over torso.','ஆடையின் மேற்பகுதியை உடல் மீது கீழ்நோக்கி இழுக்கவும்.','Pull the top of the frock down over your body!','உடல் மீது கீழே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2019,20,19,'Pull the front of the frock down','பிராக்கின் முன்பகுதியை கீழே இழுக்கவும்','Child smooths front skirt down.','ஆடையின் முன்பக்கத்தை கீழ்நோக்கி இழுக்கவும்.','Pull the front of the dress down!','முன்பக்கத்தை கீழே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2020,20,20,'Pull the back of the frock down','பிராக்கின் பின்பகுதியை கீழே இழுக்கவும்','Child smooths back skirt down.','ஆடையின் பின்பக்கத்தை கீழ்நோக்கி இழுக்கவும்.','Pull the back of the dress down!','பின்பக்கத்தை கீழே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2021,20,21,'Straighten the frock around the shoulders','தோள்பட்டையில் நேராக்கவும்','Child smooths shoulders.','தோள்பட்டைப் பகுதியில் சுருக்கங்களை நீக்கவும்.','Fix the frock at your shoulders!','தோள்பட்டையை சரிசெய்!',NULL,NULL,'2026-11-03 09:20:49'),(2022,20,22,'Straighten the frock around the waist/hips','இடுப்பு மற்றும் கீழ் பகுதியில் நேராக்கவும்','Child adjusts waistline.','இடுப்புப் பகுதியில் ஆடையை சுருக்கமின்றி சரிசெய்யவும்.','Straighten around your waist!','இடுப்பில் நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2023,20,23,'Smooth the lower part of the frock','பாவாடைப் பகுதியை நேராக்கவும்','Child smooths flair of dress.','ஆடையின் கீழ் பாவாடைப் பகுதியை சுருக்கமின்றி சரிசெய்யவும்.','Smooth out your pretty dress!','ஆடையை அழகாக நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2024,20,24,'Check that the frock is correctly positioned, comfortable, and ready to wear','பிராக் வசதியாகவும் அழகாகவும் உள்ளதா எனப் பார்க்கவும்','Child spins or checks mirror.','கண்ணாடியில் பார்த்து ஆடை அழகாக உள்ளதை உறுதிசெய்யவும்.','Twirl around! You look like a princess!','சுற்றிப் பார்! இளவரசி போல அழகாக உள்ளாய்!',NULL,NULL,'2026-11-03 09:20:49'),(2101,21,1,'Move to a private changing area','தனிப்பட்ட உடை மாற்றும் அறைக்குச் செல்லவும்','Guide child to private area for dignity.','குழந்தையை தனிப்பட்ட உடை மாற்றும் இடத்திற்கு அழைத்துச் செல்லவும்.','Let us step into your private changing space!','உடை மாற்றும் அறைக்கு வா!',NULL,NULL,'2026-11-03 09:20:49'),(2102,21,2,'Pick up the vest/camisole','கேமிசோலை எடுக்கவும்','Child picks up clean camisole.','சுத்தமான கேமிசோல் உள்சட்டையை எடுக்கவும்.','Pick up your clean camisole!','கேமிசோலை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(2103,21,3,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child finds back tag.','பின்பக்க லேபிளை அடையாளம் காணவும்.','Find the tag on the back!','பின்பக்க லேபிளைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2104,21,4,'Identify the neck opening','கழுத்துத் துவாரத்தை அறியவும்','Child locates neck scoop.','கழுத்துத் துவாரத்தைக் கண்டறியவும்.','Find the neck hole!','கழுத்துத் துவாரத்தைத் தொடு!',NULL,NULL,'2026-11-03 09:20:49'),(2105,21,5,'Identify the right and left arm openings/straps','இரு தோள்பட்டைப் பட்டைகளையும் அறியவும்','Child finds shoulder straps.','இரு தோள்பட்டைப் பட்டைகளையும் அடையாளம் காணவும்.','Find both shoulder straps!','இரு பட்டைகளையும் தொடு!',NULL,NULL,'2026-11-03 09:20:49'),(2106,21,6,'Hold the garment near the shoulder areas','தோள்பட்டைப் பகுதிகளைப் பிடிக்கவும்','Child holds straps.','கேமிசோலின் மேல் பட்டைகளைப் பிடிக்கவும்.','Hold the camisole by the straps!','பட்டைகளில் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2107,21,7,'Lift the garment to chest level','மார்பு உயரத்திற்கு உயர்த்தவும்','Child lifts camisole.','கேமிசோலை மார்பு உயரத்திற்கு தூக்கவும்.','Lift it up to your chest!','மார்பு உயரத்திற்கு தூக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2108,21,8,'Put the head through the neck opening','தலையை கழுத்துத் துவாரத்தில் நுழைக்கவும்','Child ducks head through neck hole.','தலையை கழுத்துத் துவாரத்திற்குள் நுழைக்கவும்.','Pop your head through the neck hole! Peekaboo!','தலையை உள்ளே நுழை! எட்டிப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2109,21,9,'Pull the garment down over the head','தலையைக் கடந்து கீழே இழுக்கவும்','Child brings camisole onto neck.','கேமிசோலை கழுத்து வரை கீழே இழுக்கவும்.','Pull it down around your neck!','தலையைக் கடந்து கீழே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2110,21,10,'Find the right arm opening/strap','வலது கைத் துவாரத்தைக் கண்டறியவும்','Child finds right strap.','வலது பட்டையைக் கண்டறியவும்.','Find the right strap hole!','வலது பட்டையைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2111,21,11,'Put the right arm through the opening','வலது கையை துவாரத்தில் நுழைக்கவும்','Child puts right arm through.','வலது கையை துவாரத்தில் நுழைத்து வெளியே கொண்டு வரவும்.','Push your right arm through!','வலது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:49'),(2112,21,12,'Adjust the garment toward the right shoulder','வலது தோள்பட்டையில் பட்டையை வைக்கவும்','Child positions strap on right shoulder.','பட்டையை வலது தோள்பட்டையில் சீராக வைக்கவும்.','Settle the strap on your right shoulder!','தோள்பட்டை மேல் பட்டையை வை!',NULL,NULL,'2026-11-03 09:20:49'),(2113,21,13,'Find the left arm opening/strap','இடது கைத் துவாரத்தைக் கண்டறியவும்','Child finds left strap.','இடது பட்டையைக் கண்டறியவும்.','Find the left strap hole!','இடது பட்டையைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2114,21,14,'Put the left arm through the opening','இடது கையை துவாரத்தில் நுழைக்கவும்','Child puts left arm through.','இடது கையை துவாரத்தில் நுழைத்து வெளியே கொண்டு வரவும்.','Push your left arm through!','இடது கையை உள்ளே நுழை!',NULL,NULL,'2026-11-03 09:20:49'),(2115,21,15,'Adjust the garment toward the left shoulder','இடது தோள்பட்டையில் பட்டையை வைக்கவும்','Child positions strap on left shoulder.','பட்டையை இடது தோள்பட்டையில் சீராக வைக்கவும்.','Settle the strap on your left shoulder!','தோள்பட்டை மேல் பட்டையை வை!',NULL,NULL,'2026-11-03 09:20:49'),(2116,21,16,'Pull the garment down over the chest','மார்பின் மேல் கீழே இழுக்கவும்','Child smooths fabric over chest.','கேமிசோலை மார்புப் பகுதியில் கீழ்நோக்கி இழுக்கவும்.','Pull the camisole down over your chest!','மார்பின் மேல் கீழே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2117,21,17,'Pull it down over the abdomen','வயிற்றின் மேல் கீழே இழுக்கவும்','Child pulls lower hem past tummy.','கேமிசோலின் கீழ் விளிம்பை தொப்புளுக்குக் கீழே இழுக்கவும்.','Pull it all the way down over your tummy!','வயிற்றுக்கு கீழே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2118,21,18,'Straighten the shoulder straps/upper portion','தோள்பட்டைப் பட்டைகளை நேராக்கவும்','Child smooths flat straps.','தோள்பட்டைப் பட்டைகள் முறுக்காமல் தட்டையாக உள்ளதா என சரிசெய்யவும்.','Make sure both straps are straight and flat!','பட்டைகளை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2119,21,19,'Straighten the lower edge around the waist','இடுப்புப் பகுதியில் கீழ் விளிம்பை நேராக்கவும்','Child smooths hem around waist.','கீழ் விளிம்பை இடுப்பில் சுருக்கமின்றி சரிசெய்யவும்.','Straighten the bottom around your waist!','கீழ் விளிம்பை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2120,21,20,'Check that the garment is correctly positioned and comfortable','உள்சட்டை வசதியாக உள்ளதா என சரிபார்க்கவும்','Child confirms comfort.','கேமிசோல் வசதியாக உள்ளதை உறுதிசெய்யவும்.','Comfy and neat! Ready for your top or dress!','உள்சட்டை போட்டாச்சு! அருமை!',NULL,NULL,'2026-11-03 09:20:49'),(2201,22,1,'Stand or sit in front of the skirt','பாவாடorder முன் நிற்கவும் அல்லது அமரவும்','Child faces skirt placed flat.','பாவாடைக்கு முன் நேராக நிற்கவும் அல்லது அமரவும்.','Stand or sit in front of your skirt!','பாவாடை முன் அமர்ந்து கொள்!',NULL,NULL,'2026-11-03 09:20:49'),(2202,22,2,'Look at the skirt','பாவாடையைப் பார்க்கவும்','Child examines skirt waistband and ties.','பாவாடையின் இடுப்புப் பட்டை மற்றும் நாடாவைப் பார்க்கவும்.','Look at the skirt!','பாவாடையைப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2203,22,3,'Pick up the skirt using both hands','இரு கைகளாலும் பாவாடையை எடுக்கவும்','Child lifts skirt with two hands.','இரு கைகளாலும் பாவாடையை எடுக்கவும்.','Pick up your skirt with both hands!','இரு கைகளாலும் பாவாடையை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(2204,22,4,'Identify the front and back of the skirt','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child locates front drawstring cords.','முன்பக்க நாடாவையும் பின்பக்க அமைப்பையும் அடையாளம் காணவும்.','Find the drawstrings in the front!','முன்பக்க நாடாவைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2205,22,5,'Find the waistband','இடுப்புப் பட்டையைக் கண்டறியவும்','Child locates top waistband.','மேல் இடுப்புப் பட்டையைத் தொடவும்.','Find the waistband at the top!','இடுப்புப் பட்டையைத் தொடு!',NULL,NULL,'2026-11-03 09:20:49'),(2206,22,6,'Find the two ends of the drawstring','நாடாவின் இரு முனைகளையும் கண்டறியவும்','Child locates untied cords.','நாடாவின் இரு முனைகளையும் கைகளில் எடுக்கவும்.','Find both ends of the string!','இரு நாடா முனைகளையும் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2207,22,7,'Hold the waistband with both hands','இரு கைகளாலும் இடுப்புப் பட்டையைப் பிடிக்கவும்','Child holds waistband open.','இடுப்புப் பட்டையை இரு கைகளாலும் பிடிக்கவும்.','Hold the waistband with both hands!','இரு கைகளாலும் பட்டையைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2208,22,8,'Open the waistband sufficiently','இடுப்புப் பட்டையை போதுமான அளவு விரிக்கவும்','Child widens opening.','இடுப்புப் பட்டையை கால்கள் நுழையுமாறு விரிக்கவும்.','Open the waistband nice and wide!','பட்டையை அகலமாக விரி!',NULL,NULL,'2026-11-03 09:20:49'),(2209,22,9,'Step one foot into the skirt','ஒரு காலை பாவாடைக்குள் வைக்கவும்','Child steps first foot in.','ஒரு பாதத்தை பாவாடைக்குள் வைக்கவும்.','Step one foot into the skirt!','ஒரு காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(2210,22,10,'Step the other foot into the skirt','மற்றொரு காலையும் பாவாடைக்குள் வைக்கவும்','Child steps second foot in.','அடுத்த பாதத்தையும் பாவாடைக்குள் வைக்கவும்.','Step your other foot in too!','அடுத்த காலையும் உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(2211,22,11,'Pull the skirt upward to the knees','முழங்கால் வரை பாவாடையை மேலே இழுக்கவும்','Child gathers skirt to knees.','பாவாடையை முழங்கால் வரை மேலே இழுக்கவும்.','Pull the skirt up to your knees!','முழங்கால் வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2212,22,12,'Pull the skirt upward toward the hips','இடுப்பு வரை பாவாடையை மேலே இழுக்கவும்','Child gathers skirt past thighs to hips.','பாவாடையை தொடை வழியே இடுப்பு வரை மேலே இழுக்கவும்.','Pull the skirt up to your hips!','இடுப்பு வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2213,22,13,'Pull the waistband up to the waist','இடுப்புப் பட்டையை இடுப்பில் வைக்கவும்','Child positions waistband at natural waist.','இடுப்புப் பட்டையை இடுப்பில் சரியாகப் பொருத்தவும்.','Pull the waistband right up to your waist!','இடுப்பில் சரியாக வை!',NULL,NULL,'2026-11-03 09:20:49'),(2214,22,14,'Check that the waistband is positioned evenly','இடுப்புப் பட்டை சீராக உள்ளதா என சரிபார்க்கவும்','Child checks waist is level.','இடுப்புப் பட்டை சரிசமமாக உள்ளதா எனப் பார்க்கவும்.','Make sure the waistband is even!','இடுப்புப் பட்டையை சமமாக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2215,22,15,'Find both ends of the drawstring','நாடாவின் இரு முனைகளையும் எடுக்கவும்','Child takes left and right cords.','இரு நாடா முனைகளையும் கைகளில் எடுக்கவும்.','Hold both ends of the string!','இரு நாடாக்களையும் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2216,22,16,'Hold one end in each hand','ஒவ்வொரு கையிலும் ஒரு முனையைப் பிடிக்கவும்','Child separates cords.','ஒவ்வொரு கையிலும் ஒரு நாடாவைப் பிடிக்கவும்.','Hold one string in each hand!','ஒவ்வொரு கையிலும் ஒரு நாடாவைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2217,22,17,'Pull the two ends to adjust the waistband','இடுப்புக்கு தகுந்தவாறு நாடாக்களை இழுக்கவும்','Child tightens cords laterally.','இடுப்புக்குத் தகுந்தவாறு இரு நாடாக்களையும் இழுத்து இறுக்கவும்.','Pull both strings to tighten the waist!','நாடாக்களை இழுத்து இறுக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2218,22,18,'Cross one drawstring over the other','ஒரு நாடாவை மற்றொன்றின் மேல் குறுக்காக வைக்கவும்','Child crosses strings forming an X.','ஒரு நாடாவை மற்றொன்றின் மீது குறுக்காக வைக்கவும்.','Cross one string over the other!','நாடாக்களை குறுக்காக வை!',NULL,NULL,'2026-11-03 09:20:49'),(2219,22,19,'Make a loop with one end','ஒரு முனையில் சுருக்கு வளையம் செய்யவும்','Child forms loop like bunny ear.','ஒரு நாடாவில் சிறிய வளையம் உருவாக்கவும்.','Make a loop like a bunny ear!','ஒரு முயல் காது போல வளையம் செய்!',NULL,NULL,'2026-11-03 09:20:49'),(2220,22,20,'Wrap the other end around the loop','மற்றொரு நாடாவை வளையத்தைச் சுற்றி சுற்றவும்','Child winds second string around loop base.','மற்றொரு நாடாவை அந்த வளையத்தைச் சுற்றி சுற்றவும்.','Wrap the other string around the loop!','சுற்றி வளைத்து எடு!',NULL,NULL,'2026-11-03 09:20:49'),(2221,22,21,'Push the end through to form a knot/bow','முனையை துளை வழியே தள்ளி முடிச்சு போடவும்','Child pushes loop through.','நாடாவை நடுவில் தள்ளி முடிச்சு உருவாக்கவும்.','Push it through to make the bow!','உள்ளே தள்ளி முடிச்சு போடு!',NULL,NULL,'2026-11-03 09:20:49'),(2222,22,22,'Pull the loops/ends to secure the drawstring','முடிச்சை இறுக்க இரு வளையங்களையும் இழுக்கவும்','Child pulls loops tight.','முடிச்சை உறுதியாக இழுத்து இறுக்கவும்.','Pull both loops tight!','இரு பக்கமும் இழுத்து கெட்டியாக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2223,22,23,'Check that the skirt is secure','பாவாடை நழுவாமல் உள்ளதா என சரிபார்க்கவும்','Child verifies bow holds waistband firmly.','பாவாடை நழுவாமல் சரியாக உள்ளதா என உறுதிசெய்யவும்.','Make sure the skirt stays on safely!','சரியாக உள்ளதா எனப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2224,22,24,'Straighten the waistband','இடுப்புப் பட்டையை நேராக்கவும்','Child smooths gathers.','இடுப்புப் பட்டையை சுருக்கமின்றி நேராக்கவும்.','Straighten your waistband!','இடுப்புப் பட்டையை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2225,22,25,'Smooth the skirt around the hips','இடுப்பில் பாவாடையை நேராக்கவும்','Child smooths upper skirt.','இடுப்புப் பகுதியில் பாவாடையை சுருக்கமின்றி சரிசெய்யவும்.','Smooth down around your hips!','இடுப்பில் நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2226,22,26,'Straighten the lower part of the skirt','பாவாடையின் கீழ் பகுதியை நேராக்கவும்','Child smooths lower hem.','பாவாடையின் கீழ் விளிம்பை சுருக்கமின்றி சரிசெய்யவும்.','Smooth down the skirt flair!','பாவாடையை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2227,22,27,'Check that the skirt is comfortable and correctly positioned','பாவாடை வசதியாகவும் சரியாகவும் உள்ளதா எனப் பார்க்கவும்','Child spins and confirms comfort.','சுற்றிப் பார்த்து பாவாடை வசதியாக உள்ளதை உறுதிசெய்யவும்.','Tied perfectly! You look lovely in your skirt!','அருமையாக முடிச்சு போட்டாச்சு! மிக அழகு!',NULL,NULL,'2026-11-03 09:20:49'),(2301,23,1,'Stand or sit in front of the shorts','அரைக்கால் சட்டையின் முன் நிற்கவும் அல்லது அமரவும்','Child faces shorts placed flat.','அரைக்கால் சட்டைக்கு முன் நேராக நிற்கவும் அல்லது அமரவும்.','Stand or sit in front of your shorts!','அரைக்கால் சட்டை முன் நில்!',NULL,NULL,'2026-11-03 09:20:49'),(2302,23,2,'Look at the shorts','அரைக்கால் சட்டையைப் பார்க்கவும்','Child observes shorts.','அரைக்கால் சட்டையைப் பார்க்கவும்.','Look at the shorts!','அரைக்கால் சட்டையைப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2303,23,3,'Pick up the shorts using both hands','இரு கைகளாலும் சட்டையை எடுக்கவும்','Child lifts shorts.','இரு கைகளாலும் அரைக்கால் சட்டையை எடுக்கவும்.','Pick up your shorts with both hands!','இரு கைகளாலும் சட்டையை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(2304,23,4,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child finds back tag.','பின்பக்க லேபிளை அடையாளம் காணவும்.','Find the tag on the back!','பின்பக்க லேபிளைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2305,23,5,'Find the waistband','இடுப்புப் பட்டையைக் கண்டறியவும்','Child locates elastic waistband.','எலாஸ்டிக் இடுப்புப் பட்டையைத் தொடவும்.','Find the waistband!','இடுப்புப் பட்டையைத் தொடு!',NULL,NULL,'2026-11-03 09:20:49'),(2306,23,6,'Find the right leg opening','வலது கால் துவாரத்தைக் கண்டறியவும்','Child finds right opening.','வலது கால் துவாரத்தைக் கண்டறியவும்.','Find the right leg hole!','வலது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2307,23,7,'Find the left leg opening','இடது கால் துவாரத்தைக் கண்டறியவும்','Child finds left opening.','இடது கால் துவாரத்தைக் கண்டறியவும்.','Find the left leg hole!','இடது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2308,23,8,'Hold the waistband with both hands','இரு கைகளாலும் இடுப்புப் பட்டையைப் பிடிக்கவும்','Child grips waistband.','இடுப்புப் பட்டையை இரு கைகளாலும் பிடிக்கவும்.','Hold the waistband with both hands!','இரு கைகளாலும் பட்டையைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2309,23,9,'Open the waistband slightly','இடுப்புப் பட்டையை சற்று விரிக்கவும்','Child stretches opening wide.','எலாஸ்டிக் பட்டையை சற்று அகலமாக விரிக்கவும்.','Stretch the waistband open!','பட்டையை அகலமாக விரி!',NULL,NULL,'2026-11-03 09:20:49'),(2310,23,10,'Step one foot into the correct leg opening','ஒரு காலை துவாரத்தில் வைக்கவும்','Child steps foot in.','ஒரு பாதத்தை உள்ளே வைக்கவும்.','Step one foot into the leg hole!','ஒரு காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(2311,23,11,'Push the foot through the opening','பாதத்தை துவாரம் வழியே வெளியே தள்ளவும்','Child pushes foot through cuff.','பாதத்தை வெளியே தள்ளவும்.','Push your foot through!','பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(2312,23,12,'Step the other foot into the other leg opening','மற்றொரு காலை அடுத்த துவாரத்தில் வைக்கவும்','Child steps other foot in.','அடுத்த பாதத்தை மற்ற துவாரத்தில் வைக்கவும்.','Step your other foot in!','அடுத்த காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(2313,23,13,'Push the second foot through','இரண்டாவது பாதத்தையும் வெளியே தள்ளவும்','Child pushes foot through.','இரண்டாவது பாதத்தை வெளியே தள்ளவும்.','Push your other foot through!','மற்றொரு பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(2314,23,14,'Pull the shorts upward to the knees','முழங்கால் வரை சட்டையை மேலே இழுக்கவும்','Child pulls shorts to knees.','சட்டையை முழங்கால் வரை இழுக்கவும்.','Pull the shorts up to your knees!','முழங்கால் வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2315,23,15,'Pull the shorts upward to the thighs','தொடை வரை சட்டையை மேலே இழுக்கவும்','Child pulls shorts onto thighs.','சட்டையை தொடை வரை இழுக்கவும்.','Pull the shorts up to your thighs!','தொடை வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2316,23,16,'Stand upright safely','பாதுகாப்பாக நேராக நிற்கவும்','Child stands straight.','சமநிலையுடன் நேராக நிற்கவும்.','Stand up tall and steady!','நேராக நில்!',NULL,NULL,'2026-11-03 09:20:49'),(2317,23,17,'Pull the waistband up toward the waist','இடுப்புப் பட்டையை இடுப்பு வரை இழுக்கவும்','Child raises waistband to waist.','இடுப்புப் பட்டையை இடுப்பு வரை மேலே இழுக்கவும்.','Pull the waistband up to your waist!','இடுப்பு வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2318,23,18,'Check that the waistband is positioned evenly','இடுப்புப் பட்டை சீராக உள்ளதா எனப் பார்க்கவும்','Child checks waist is level.','இடுப்புப் பட்டை சமமாக உள்ளதா எனப் பார்க்கவும்.','Make sure the waist is even!','இடுப்புப் பட்டையை சமமாக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2319,23,19,'Pull the front of the shorts upward if necessary','தேவைப்பட்டால் முன்பகுதியை மேலே இழுக்கவும்','Child adjusts front.','முன்பகுதியை வசதியாக சரிசெய்யவும்.','Adjust the front if you need to!','முன்பக்கத்தை சரிசெய்!',NULL,NULL,'2026-11-03 09:20:49'),(2320,23,20,'Pull the back of the shorts upward if necessary','தேவைப்பட்டால் பின்பகுதியை மேலே இழுக்கவும்','Child adjusts back.','பின்பகுதியை வசதியாக சரிசெய்யவும்.','Pull up the back too!','பின்பக்கத்தை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2321,23,21,'Straighten the waistband','இடுப்புப் பட்டையை நேராக்கவும்','Child flattens waistband.','இடுப்புப் பட்டையை நேராக்கவும்.','Straighten your waistband flat!','இடுப்புப் பட்டையை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2322,23,22,'Smooth the shorts around the hips and legs','இடுப்பு மற்றும் கால்களில் நேராக்கவும்','Child smooths fabric.','சுருக்கங்களை கை வைத்து நீக்கவும்.','Smooth down your shorts!','சுருக்கங்களை நீக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2323,23,23,'Check that both legs are correctly positioned','இரு கால்களும் சரியாக உள்ளதா எனப் பார்க்கவும்','Child checks cuffs.','கால் பகுதிகள் சரியாக உள்ளதா எனப் பார்க்கவும்.','Make sure both legs look great!','இரு கால்களையும் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2324,23,24,'Check that the shorts are secure and comfortable','சட்டை வசதியாகவும் சரியாகவும் உள்ளதா எனப் பார்க்கவும்','Child confirms comfort.','அரைக்கால் சட்டை வசதியாக உள்ளதா என உறுதிசெய்யவும்.','Comfortable and cute! Great job!','சட்டை போட்டாச்சு! சபாஷ்!',NULL,NULL,'2026-11-03 09:20:49'),(2401,24,1,'Stand or sit in front of the jeans','ஜீன்ஸின் முன் நிற்கவும் அல்லது அமரவும்','Child faces jeans placed flat.','ஜீன்ஸுக்கு முன் நேராக நிற்கவும் அல்லது அமரவும்.','Stand or sit in front of your jeans!','ஜீன்ஸ் முன் நில்!',NULL,NULL,'2026-11-03 09:20:49'),(2402,24,2,'Look at the jeans','ஜீன்ஸைப் பார்க்கவும்','Child looks at waist and legs.','ஜீன்ஸின் அமைப்பைப் பார்க்கவும்.','Look at the jeans!','ஜீன்ஸைப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2403,24,3,'Pick up the jeans using both hands','இரு கைகளாலும் ஜீன்ஸை எடுக்கவும்','Child lifts jeans.','இரு கைகளாலும் ஜீன்ஸை எடுக்கவும்.','Pick up your jeans with both hands!','இரு கைகளாலும் ஜீன்ஸை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(2404,24,4,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child finds front zipper and back pockets.','முன்பக்க ஜிப் மற்றும் பின்பக்க பைகளை அடையாளம் காணவும்.','Find the zipper in the front and pockets on the back!','முன்பக்க ஜிப்பைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2405,24,5,'Find the waistband','இடுப்புப் பட்டையைக் கண்டறியவும்','Child locates top waistband.','இடுப்புப் பட்டையைத் தொடவும்.','Find the waistband at the top!','இடுப்புப் பட்டையைத் தொடு!',NULL,NULL,'2026-11-03 09:20:49'),(2406,24,6,'Find the right leg opening','வலது கால் துவாரத்தைக் கண்டறியவும்','Child finds right leg hole.','வலது கால் குழாயைக் கண்டறியவும்.','Find the right leg hole!','வலது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2407,24,7,'Find the left leg opening','இடது கால் துவாரத்தைக் கண்டறியவும்','Child finds left leg hole.','இடது கால் குழாயைக் கண்டறியவும்.','Find the left leg hole!','இடது கால் துவாரத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2408,24,8,'Hold the waistband with both hands','இரு கைகளாலும் இடுப்புப் பட்டையைப் பிடிக்கவும்','Child grips waistband.','இடுப்புப் பட்டையை இரு கைகளாலும் பிடிக்கவும்.','Hold the waistband with both hands!','இரு கைகளாலும் பட்டையைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2409,24,9,'Open the waistband','இடுப்புப் பட்டையை விரிக்கவும்','Child opens waist wide.','இடுப்புப் பட்டையை அகலமாக விரிக்கவும்.','Open the waistband wide!','பட்டையை அகலமாக விரி!',NULL,NULL,'2026-11-03 09:20:49'),(2410,24,10,'Step one foot into the correct leg opening','ஒரு காலை துவாரத்தில் வைக்கவும்','Child steps foot in.','ஒரு பாதத்தை உள்ளே வைக்கவும்.','Step one foot into the leg hole!','ஒரு காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(2411,24,11,'Push the foot through the leg opening','பாதத்தை துவாரம் வழியே வெளியே தள்ளவும்','Child pushes foot through cuff.','பாதத்தை கீழே வெளியே தள்ளவும்.','Push your foot all the way through!','பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(2412,24,12,'Step the other foot into the other leg opening','மற்றொரு காலை அடுத்த துவாரத்தில் வைக்கவும்','Child steps other foot in.','அடுத்த பாதத்தை உள்ளே வைக்கவும்.','Step your other foot in!','அடுத்த காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(2413,24,13,'Push the second foot through','இரண்டாவது பாதத்தையும் வெளியே தள்ளவும்','Child pushes second foot through cuff.','இரண்டாவது பாதத்தை கீழே வெளியே தள்ளவும்.','Push your other foot all the way through!','மற்றொரு பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(2414,24,14,'Pull the jeans up to the knees','ஜீன்ஸை முழங்கால் வரை மேலே இழுக்கவும்','Child pulls denim to knees.','ஜீன்ஸை முழங்கால் வரை இழுக்கவும்.','Pull the jeans up to your knees!','முழங்கால் வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2415,24,15,'Pull the jeans upward toward the thighs','தொடை வரை ஜீன்ஸை மேலே இழுக்கவும்','Child pulls denim onto thighs.','ஜீன்ஸை தொடை வரை மேலே இழுக்கவும்.','Pull the jeans up to your thighs!','தொடை வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2416,24,16,'Stand upright safely','பாதுகாப்பாக நேராக நிற்கவும்','Child stands tall and balanced.','சமநிலையுடன் நேராக நிற்கவும்.','Stand up tall and steady!','நேராக நில்!',NULL,NULL,'2026-11-03 09:20:49'),(2417,24,17,'Pull the waistband up toward the waist','இடுப்புப் பட்டையை இடுப்பு வரை இழுக்கவும்','Child pulls waistband over hips.','இடுப்புப் பட்டையை இடுப்பு வரை உயர்த்தவும்.','Pull the waistband up to your waist!','இடுப்பு வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2418,24,18,'Check that the waistband is positioned evenly','இடுப்புப் பட்டை சீராக உள்ளதா என சரிபார்க்கவும்','Child checks level waistband.','இடுப்புப் பட்டை சமமாக உள்ளதா எனப் பார்க்கவும்.','Make sure the waistband is even!','இடுப்புப் பட்டையை சமமாக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2419,24,19,'Locate the zipper','ஜிப்பைக் கண்டறியவும்','Child finds front zipper.','முன்பக்க ஜிப்பைக் கண்டறியவும்.','Find the zipper!','ஜிப்பைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2420,24,20,'Hold the zipper pull','ஜிப் பிடியைப் பிடிக்கவும்','Child grasps pull tab.','ஜிப் பிடியை விரல்களால் பிடிக்கவும்.','Hold the zipper tab!','ஜிப் பிடியைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2421,24,21,'Pull the zipper upward','ஜிப்பை மேல்நோக்கி இழுக்கவும்','Child starts pulling slider.','ஜிப்பை மேல்நோக்கி இழுக்கவும்.','Pull the zipper upward!','ஜிப்பை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2422,24,22,'Continue pulling until the zipper is fully closed','ஜிப்பை முழுமையாக மூடும் வரை தொடர்ந்து இழுக்கவும்','Child pulls zipper to top stop.','ஜிப்பை முழுமையாக மேல் வரை இழுத்து மூடவும்.','Keep pulling until it is fully zipped!','மேல் வரை முழுமையாக இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2423,24,23,'Locate the button','பொத்தானைக் கண்டறியவும்','Child finds button.','பொத்தானைக் கண்டறியவும்.','Find the button!','பொத்தானைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2424,24,24,'Locate the corresponding buttonhole','பொத்தான் துளையைக் கண்டறியவும்','Child finds matching hole.','பொத்தான் துளையைக் கண்டறியவும்.','Find the buttonhole!','துளையைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2425,24,25,'Hold the waistband near the button','பொத்தானுக்கு அருகில் இடுப்புப் பட்டையைப் பிடிக்கவும்','Child braces buttonhole fabric.','துளை உள்ள பகுதியை ஒரு கையால் பிடிக்கவும்.','Hold the waistband near the button!','இடுப்புப் பட்டையை கெட்டியாகப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2426,24,26,'Push the button through the buttonhole','பொத்தானை துளைக்குள் நுழைக்கவும்','Child pushes button through hole.','பொத்தானை துளைக்குள் தள்ளவும்.','Push the button through the hole!','பொத்தானை துளைக்குள் தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(2427,24,27,'Pull the waistband to secure the button','பொத்தானை உறுதியாக மாட்டவும்','Child pulls denim to fasten.','பொத்தான் முழுமையாக மாட்டப்பட்டுள்ளதை உறுதிசெய்யவும்.','Pull to fasten the button tight!','பொத்தானை மாட்டிவிடு!',NULL,NULL,'2026-11-03 09:20:49'),(2428,24,28,'Check that the zipper and button are secured','ஜிப் மற்றும் பொத்தான் பூட்டப்பட்டுள்ளதை சரிபார்க்கவும்','Child confirms closures.','இரண்டும் சரியாக மூடப்பட்டுள்ளதா எனப் பார்க்கவும்.','Check that your button and zipper are fastened!','பொத்தானும் ஜிப்பும் சரியா எனப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2429,24,29,'Straighten the waistband and smooth jeans comfortably','இடுப்பு மற்றும் கால்களில் நேராக்கி வசதியை உறுதிசெய்யவும்','Child smooths denim down legs.','சுருக்கங்களை கை வைத்து நேராக்கி வசதியை உறுதிசெய்யவும்.','Smooth them down! You look fantastic in your jeans!','ஜீன்ஸ் மிக அருமையாக உள்ளது!',NULL,NULL,'2026-11-03 09:20:49'),(2501,25,1,'Move to a private changing area','தனிப்பட்ட அறைக்குச் செல்லவும்','Guide child to private area for dignity.','குழந்தையை தனிப்பட்ட உடை மாற்றும் இடத்திற்கு அழைத்துச் செல்லவும்.','Let us step into your private dressing space!','உடை மாற்றும் அறைக்கு வா!',NULL,NULL,'2026-11-03 09:20:49'),(2502,25,2,'Pick up the underwear','உள்ளாடையை எடுக்கவும்','Child picks up clean panties.','சுத்தமான உள்ளாடையை எடுக்கவும்.','Pick up your clean panties!','உள்ளாடையை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(2503,25,3,'Identify the front and back','முன்புறம் மற்றும் பின்புறத்தை அறியவும்','Child finds back tag.','பின்பக்க லேபிளை அடையாளம் காணவும்.','Find the tag on the back!','பின்பக்க லேபிளைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2504,25,4,'Identify the waistband','இடுப்புப் பட்டையைக் கண்டறியவும்','Child locates elastic top.','எலாஸ்டிக் இடுப்புப் பட்டையைத் தொடவும்.','Find the waistband!','இடுப்புப் பட்டையைத் தொடு!',NULL,NULL,'2026-11-03 09:20:49'),(2505,25,5,'Identify the right and left leg openings','இரு கால் துவாரங்களையும் அறியவும்','Child locates both leg openings.','இரு கால் துவாரங்களையும் அடையாளம் காணவும்.','Find both leg holes!','இரு துவாரங்களையும் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2506,25,6,'Hold the waistband with both hands','இரு கைகளாலும் இடுப்புப் பட்டையைப் பிடிக்கவும்','Child grips waistband sides.','இடுப்புப் பட்டையை இரு கைகளாலும் பிடிக்கவும்.','Hold the waistband with both hands!','இரு கைகளாலும் பட்டையைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2507,25,7,'Open the waistband','இடுப்புப் பட்டையை விரிக்கவும்','Child stretches opening wide.','இடுப்புப் பட்டையை விரிக்கவும்.','Stretch the waistband open wide!','பட்டையை அகலமாக விரி!',NULL,NULL,'2026-11-03 09:20:49'),(2508,25,8,'Step one foot into the corresponding leg opening','ஒரு காலை துவாரத்தில் வைக்கவும்','Child steps foot in.','ஒரு பாதத்தை உள்ளே வைக்கவும்.','Step one foot into the leg hole!','ஒரு காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(2509,25,9,'Push the foot through the opening','பாதத்தை துவாரம் வழியே வெளியே தள்ளவும்','Child extends foot completely through.','பாதத்தை வெளியே தள்ளவும்.','Push your foot all the way through!','பாதத்தை வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(2510,25,10,'Step the other foot into the other leg opening','மற்றொரு காலை அடுத்த துவாரத்தில் வைக்கவும்','Child steps second foot in.','அடுத்த பாதத்தை மற்ற துவாரத்தில் வைக்கவும்.','Step your other foot in!','அடுத்த காலை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(2511,25,11,'Push the second foot through','இரண்டாவது பாதத்தையும் வெளியே தள்ளவும்','Child pushes foot through.','இரண்டாவது பாதத்தை வெளியே தள்ளவும்.','Push your other foot all the way through!','மறு பாதத்தையும் வெளியே தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(2512,25,12,'Pull the underwear upward to the knees','முழங்கால் வரை மேலே இழுக்கவும்','Child pulls panties to knees.','உள்ளாடையை முழங்கால் வரை இழுக்கவும்.','Pull up to your knees!','முழங்கால் வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2513,25,13,'Pull the underwear upward toward the thighs','தொடை வரை மேலே இழுக்கவும்','Child pulls panties onto thighs.','உள்ளாடையை தொடை வரை இழுக்கவும்.','Pull up to your thighs!','தொடை வரை இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2514,25,14,'Pull the waistband upward toward the waist','இடுப்பு வரை மேலே இழுக்கவும்','Child pulls waistband to waist.','இடுப்புப் பட்டையை இடுப்பு வரை மேலே இழுக்கவும்.','Pull the waistband up to your waist!','இடுப்பு வரை மேலே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2515,25,15,'Adjust the front and back','முன்புறம் மற்றும் பின்புறத்தை சரிசெய்யவும்','Child balances coverage.','முன்புறமும் பின்புறமும் சீராக உள்ளதா என சரிசெய்யவும்.','Adjust the front and back evenly!','முன்பக்கமும் பின்பக்கமும் சரிசெய்!',NULL,NULL,'2026-11-03 09:20:49'),(2516,25,16,'Check that both legs are correctly positioned','இரு கால்களும் சரியாக உள்ளதா எனப் பார்க்கவும்','Child checks leg openings fit comfortably.','கால் துவாரங்கள் வசதியாக உள்ளதா எனப் பார்க்கவும்.','Make sure both legs feel comfy!','இரு கால்களையும் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2517,25,17,'Straighten the waistband around the waist','இடுப்புப் பட்டையை நேராக்கவும்','Child flattens elastic.','இடுப்புப் பட்டையை சுருக்கமின்றி நேராக்கவும்.','Straighten your waistband flat!','இடுப்புப் பட்டையை நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2518,25,18,'Smooth the underwear around the hips and thighs','இடுப்பு மற்றும் தொடைகளில் நேராக்கவும்','Child smooths fabric.','சுருக்கங்களை கை வைத்து நீக்கவும்.','Smooth down the sides!','பக்கவாட்டில் நேராக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2519,25,19,'Check that the underwear is comfortable and secure','உள்ளாடை வசதியாகவும் சரியாகவும் உள்ளதா என உறுதிசெய்யவும்','Child confirms comfort.','உள்ளாடை வசதியாக உள்ளதை உறுதிசெய்யவும்.','Snug and comfortable! Great job!','உள்ளாடை வசதியாக உள்ளது! சபாஷ்!',NULL,NULL,'2026-11-03 09:20:49'),(2520,25,20,'Put the outer clothing over the undergarment','உள்ளாடையின் மேல் வெளிப்புற உடையை அணியவும்','Child is ready for skirt or pants.','இப்போது பாவாடை அல்லது கால்சட்டை அணியத் தயாராகலாம்.','Now you are ready for your skirt or pants!','இப்போது அடுத்த உடை போடலாம்!',NULL,NULL,'2026-11-03 09:20:49'),(2601,26,1,'Sit in a stable position and look at the shoes','நிலையாக அமர்ந்து காலணிகளைப் பார்க்கவும்','Child sits steadily facing pair of slip-on shoes.','குழந்தை நிலையாக அமர்ந்து ஸ்லிப்-ஆன் காலணிகளைப் பார்க்க வேண்டும்.','Sit steady and look at your slip-on shoes!','நிலையாக அமர்ந்து காலணிகளைப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2602,26,2,'Identify the right and left shoe','வலது மற்றும் இடது காலணியை அடையாளம் காணவும்','Child distinguishes right and left orientation.','வலது மற்றும் இடது காலணிகளை அடையாளம் காணவும்.','Find the right shoe and the left shoe!','வலது மற்றும் இடது காலணியைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2603,26,3,'Pick up the correct shoe','சரியான காலணியை எடுக்கவும்','Child lifts shoe for chosen foot.','அணிய வேண்டிய காலணியைக் கையில் எடுக்கவும்.','Pick up the shoe for your foot!','காலணியை எடு!',NULL,NULL,'2026-11-03 09:20:49'),(2604,26,4,'Identify the front of the shoe','காலணியின் முன்புறத்தை அடையாளம் காணவும்','Child locates front toe area.','காலணியின் முன் விரல் பகுதியைக் கண்டறியவும்.','Find the front where your toes go!','முன்பக்கத்தைக் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2605,26,5,'Hold the shoe open','காலணியை இரு கைகளாலும் திறந்து பிடிக்கவும்','Child holds sides of opening.','காலணியின் திறப்புப் பகுதியை இரு கைகளாலும் பிடிக்கவும்.','Hold the shoe collar open!','காலணியைத் திறந்து பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2606,26,6,'Lift the corresponding foot','பாதத்தை உயர்த்தவும்','Child brings foot to shoe entrance.','பாதத்தை காலணியின் முன் உயர்த்தவும்.','Lift your foot up to the shoe!','பாதத்தை மேலே தூக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2607,26,7,'Place the toes into the shoe','கால் விரல்களை காலணிக்குள் வைக்கவும்','Child guides toes in.','கால் விரல்களை காலணிக்குள் வைக்கவும்.','Put your toes inside the shoe!','விரல்களை உள்ளே வை!',NULL,NULL,'2026-11-03 09:20:49'),(2608,26,8,'Slide the foot forward','பாதத்தை முன்னோக்கி தள்ளவும்','Child glides foot into front of shoe.','பாதத்தை காலணிக்குள் முன்னோக்கி நகர்த்தவும்.','Slide your foot forward!','பாதத்தை முன்னால் தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(2609,26,9,'Push the heel down into the shoe','குதிக்காலை காலணிக்குள் கீழே அழுத்தவும்','Child presses heel firmly into shoe.','குதிக்காலை காலணியின் தரைப்பகுதி வரை கீழே அழுத்தவும்.','Push your heel down in!','குதிக்காலை கீழே அழுத்து!',NULL,NULL,'2026-11-03 09:20:49'),(2610,26,10,'Check that the entire foot is inside','முழுப் பாதமும் காலணிக்குள் உள்ளதா எனப் பார்க்கவும்','Child confirms heel and foot are fully seated.','முழுப் பாதமும் உள்ளே சென்றுள்ளதை உறுதிசெய்யவும்.','Make sure your whole foot is inside!','பாதம் முழுமையாக உள்ளே உள்ளதா எனப் பார்!',NULL,NULL,'2026-11-03 09:20:49'),(2611,26,11,'Adjust the shoe if necessary','தேவைப்பட்டால் காலணியை சரிசெய்யவும்','Child pulls back tab or adjusts fit.','தேவைப்பட்டால் காலணியின் பின் பகுதியை சரிசெய்யவும்.','Fix the back if you need to!','பின்பக்கத்தை சரிசெய்!',NULL,NULL,'2026-11-03 09:20:49'),(2612,26,12,'Repeat with the other shoe','மற்றொரு காலணியையும் அவ்வாறே அணியவும்','Child puts second slip-on shoe on.','மற்றொரு காலணியையும் அடுத்த காலில் அணியவும்.','Now put on the other shoe!','அடுத்த காலணியையும் போடு!',NULL,NULL,'2026-11-03 09:20:49'),(2613,26,13,'Check that both shoes are correctly positioned, stand safely, and are comfortable','இரு காலணிகளும் வசதியாகவும் சரியாகவும் உள்ளதா எனப் பார்க்கவும்','Child stands and confirms comfort.','எழுந்து நின்று இரு காலணிகளும் வசதியாக உள்ளதை உறுதிசெய்யவும்.','All slipped on! Walk around, you are ready!','காலணிகள் போட்டாச்சு! அருமை!',NULL,NULL,'2026-11-03 09:20:49'),(2701,27,1,'Find both laces','இரு கயிறுகளையும் கண்டறியவும்','Child locates left and right shoe laces.','இடது மற்றும் வலது கயிறுகளை அடையாளம் காணவும்.','Find both of your shoelaces!','இரு காலணிக் கயிறுகளையும் கண்டுபிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2702,27,2,'Hold one lace in each hand','ஒவ்வொரு கையிலும் ஒரு கயிற்றைப் பிடிக்கவும்','Child grips left lace in left hand, right lace in right hand.','ஒவ்வொரு கையிலும் ஒரு கயிற்றைப் பிடிக்கவும்.','Hold one lace in each hand!','இரு கைகளிலும் கயிறுகளைப் பிடி!',NULL,NULL,'2026-11-03 09:20:49'),(2703,27,3,'Cross the laces','கயிறுகளை குறுக்காக வைக்கவும்','Child crosses laces to make an X.','கயிறுகளை ஒன்றன் மேல் ஒன்றாக குறுக்காக வைக்கவும்.','Cross the laces to make a big X!','கயிறுகளை குறுக்காக வை! X போல!',NULL,NULL,'2026-11-03 09:20:49'),(2704,27,4,'Make the first knot','முதல் முடிச்சை உருவாக்கவும்','Child tucks one lace under and pulls tight.','ஒரு கயிற்றை கீழே நுழைத்து இழுத்து முதல் முடிச்சு போடவும்.','Tuck one under and pull tight for the first knot!','கீழே நுழைத்து இழு! முதல் முடிச்சு!',NULL,NULL,'2026-11-03 09:20:49'),(2705,27,5,'Make one loop','ஒரு சுருக்கு வளையம் செய்யவும்','Child folds one lace into a loop (bunny ear).','ஒரு கயிற்றில் முயல் காது போல சிறிய வளையம் செய்யவும்.','Make a loop like a bunny ear!','ஒரு முயல் காது வளையம் செய்!',NULL,NULL,'2026-11-03 09:20:49'),(2706,27,6,'Wrap the other lace around the loop','மற்றொரு கயிற்றை வளையத்தைச் சுற்றி சுற்றவும்','Child winds second lace around base of loop.','மற்றொரு கயிற்றை அந்த வளையத்தைச் சுற்றி சுற்றவும்.','Wrap the other lace all the way around the loop!','சுற்றி வளைத்து எடு!',NULL,NULL,'2026-11-03 09:20:49'),(2707,27,7,'Push the lace through','கயிற்றை துளை வழியே தள்ளவும்','Child pushes middle of wrapped lace through opening.','கயிற்றை துளை வழியே தள்ளி வெளியே கொண்டு வரவும்.','Push the lace through the little hole!','துளை வழியே உள்ளே தள்ளு!',NULL,NULL,'2026-11-03 09:20:49'),(2708,27,8,'Make the second loop','இரண்டாவது வளையத்தை உருவாக்கவும்','Child grasps the emerging second loop.','இரண்டாவது வளையத்தைப் பிடித்து வெளியே இழுக்கவும்.','Pull the second bunny ear out!','இரண்டாவது முயல் காதை வெளியே இழு!',NULL,NULL,'2026-11-03 09:20:49'),(2709,27,9,'Pull both loops tight','இரு வளையங்களையும் இறுக்கமாக இழுக்கவும்','Child pulls both loops outward until snug.','இரு வளையங்களையும் பக்கவாட்டில் இழுத்து முடிச்சை இறுக்கவும்.','Pull both loops tight, tight, tight!','இரு வளையங்களையும் இழுத்து இறுக்கு!',NULL,NULL,'2026-11-03 09:20:49'),(2710,27,10,'Check your shoelace','காலணிக் கயிற்றைச் சரிபார்க்கவும்','Child confirms knot is secure.','முடிச்சு அவிழாமல் உறுதியாக உள்ளதா என சரிபார்க்கவும்.','Look at your beautiful bow! You tied your shoes!','அழகான முடிச்சு போட்டாச்சு! சபாஷ்!',NULL,NULL,'2026-11-03 09:20:49');
/*!40000 ALTER TABLE `task_steps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `therapist_children`
--

DROP TABLE IF EXISTS `therapist_children`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `therapist_children` (
  `therapist_id` bigint NOT NULL,
  `child_id` bigint NOT NULL,
  `assigned_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`therapist_id`,`child_id`),
  KEY `fk_tc_child` (`child_id`),
  CONSTRAINT `fk_tc_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_tc_therapist` FOREIGN KEY (`therapist_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `therapist_children`
--

LOCK TABLES `therapist_children` WRITE;
/*!40000 ALTER TABLE `therapist_children` DISABLE KEYS */;
INSERT INTO `therapist_children` VALUES (2500,2,'2026-11-17 08:15:35'),(2502,1,'2026-11-17 07:55:32'),(2502,3,'2026-12-08 06:33:37');
/*!40000 ALTER TABLE `therapist_children` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `therapy_sessions`
--

DROP TABLE IF EXISTS `therapy_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `therapy_sessions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `session_code` varchar(100) NOT NULL,
  `child_id` bigint NOT NULL,
  `conducted_by_user_id` bigint NOT NULL,
  `activity_id` bigint NOT NULL,
  `session_type` varchar(30) NOT NULL,
  `environment` varchar(50) DEFAULT 'CLINIC',
  `start_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `end_time` timestamp NULL DEFAULT NULL,
  `total_duration_seconds` int DEFAULT '0',
  `summary_notes` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_code` (`session_code`),
  KEY `fk_ts_child` (`child_id`),
  KEY `fk_ts_user` (`conducted_by_user_id`),
  KEY `fk_ts_activity` (`activity_id`),
  CONSTRAINT `fk_ts_activity` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`),
  CONSTRAINT `fk_ts_child` FOREIGN KEY (`child_id`) REFERENCES `children` (`id`),
  CONSTRAINT `fk_ts_user` FOREIGN KEY (`conducted_by_user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `therapy_sessions`
--

LOCK TABLES `therapy_sessions` WRITE;
/*!40000 ALTER TABLE `therapy_sessions` DISABLE KEYS */;
INSERT INTO `therapy_sessions` VALUES (1,'SESS-1794903417550',2,2500,17,'CLINIC_THERAPY','CLINIC','2026-11-17 02:46:58','2026-11-17 02:48:51',113,NULL),(2,'SESS-1794974870168',2,2500,11,'CLINIC_THERAPY','CLINIC','2026-11-17 22:37:50','2026-11-17 22:40:24',153,NULL),(3,'SESS-1794975221479',2,2500,27,'CLINIC_THERAPY','CLINIC','2026-11-17 22:43:41',NULL,0,NULL),(4,'SESS-1794975675610',2,2500,10,'CLINIC_THERAPY','CLINIC','2026-11-17 22:51:16','2026-11-17 22:52:59',103,NULL),(6,'SESS-1796203937000',2,2500,17,'CLINIC_THERAPY','CLINIC','2026-12-02 04:02:17','2026-12-02 04:03:26',69,NULL),(7,'SESS-1796204331923',1,2502,1,'CLINIC_THERAPY','CLINIC','2026-12-02 04:08:52','2026-12-02 04:10:14',81,NULL),(8,'SESS-1796711724537',3,2502,17,'CLINIC_THERAPY','CLINIC','2026-12-08 01:05:25','2026-12-08 01:07:49',144,NULL);
/*!40000 ALTER TABLE `therapy_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `user_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `fk_ur_role` (`role_id`),
  CONSTRAINT `fk_ur_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ur_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES (2500,1),(2502,1),(2501,2),(2503,2),(2504,2),(2505,2),(4,4);
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `profile_photo_url` varchar(500) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `must_change_password` tinyint(1) DEFAULT '0',
  `designation` varchar(150) DEFAULT NULL,
  `department` varchar(150) DEFAULT NULL,
  `license_id` varchar(100) DEFAULT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `experience` varchar(100) DEFAULT NULL,
  `qualification` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2506 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (4,'admin','$2a$10$5vZrjEeVhNBH3S1U/Xh7IeHZjV3kv5CFXpc5rWrBddjEvX5DGyySC','System Administrator','admin@selfora.org','+919999999999',NULL,1,'2026-10-05 03:13:16','2026-12-10 00:17:40',0,NULL,NULL,NULL,NULL,NULL,NULL),(2500,'therapist1','$2a$10$zy6rNTDpjC8b/0/JLPwgMem.r2R7pHbWmUUqIYgZMjXksKykmdYey','Dr. Sarah Jenkins (OT)','sarah.jenkins@selfora.org','+919999999999',NULL,1,'2026-11-17 00:37:15','2026-12-10 00:17:40',0,NULL,NULL,NULL,NULL,NULL,NULL),(2501,'caregiver1','$2a$10$AKwyxnSXe79yGJhQgqMYrOU0d5hIl63pjpNpf5318LZ9YJ9V6Ho5a','Priya Sharma (Parent)','priya.sharma@example.com','+919999999999',NULL,1,'2026-11-17 00:37:15','2026-12-10 00:17:40',0,NULL,NULL,NULL,NULL,NULL,NULL),(2502,'layn','$2a$10$ZiM4kej6kAhYfXdj1PpD6uwrE5xYsyk6JJ3QXTonRWJ42uAPy0Q4q','Layn','layna4115@gmail.com','6374258264',NULL,1,'2026-11-17 00:39:40','2026-11-17 02:23:17',0,NULL,NULL,NULL,NULL,NULL,NULL),(2503,'akash@gmail.com','$2a$10$ZEIdXsG44iBf.j3huuIpqe4sp32VDm2UM8XPTunPg0mJdXklcQ/lq','mother','akash@gmail.com','9791856769',NULL,1,'2026-11-17 02:25:33','2026-11-17 02:33:15',0,NULL,NULL,NULL,NULL,NULL,NULL),(2504,'layna@gmail.com','$2a$10$TdC3gOAZbzkwZa9eZTZa1uB32Hb3BseUCXsTutFeE4/AzeYfdUd8q','layna','layna@gmail.com','9876543210',NULL,1,'2026-11-17 02:45:36','2026-11-17 02:52:38',0,NULL,NULL,NULL,NULL,NULL,NULL),(2505,'varshioccupationaltherapist@gmail.com','$2a$10$4ijveD0HzrHitEAnjvlVOuQhtbFFQ0oZbbzV1e.QTrgnuwSuVVuNu','Varshini.B','varshioccupationaltherapist@gmail.com','9092329220',NULL,1,'2026-12-08 01:03:37','2026-12-08 01:04:24',0,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14 12:03:34
