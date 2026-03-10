-- MySQL dump 10.13  Distrib 9.6.0, for macos26.2 (arm64)
--
-- Host: localhost    Database: ecein
-- ------------------------------------------------------
-- Server version	9.6.0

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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'e79c2aee-16fe-11f1-9513-29647c42d66b:1-65';

--
-- Table structure for table `album_photos`
--

DROP TABLE IF EXISTS `album_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `album_photos` (
  `album_id` int NOT NULL,
  `publication_id` int NOT NULL,
  PRIMARY KEY (`album_id`,`publication_id`),
  KEY `publication_id` (`publication_id`),
  CONSTRAINT `album_photos_ibfk_1` FOREIGN KEY (`album_id`) REFERENCES `albums` (`id`) ON DELETE CASCADE,
  CONSTRAINT `album_photos_ibfk_2` FOREIGN KEY (`publication_id`) REFERENCES `publications` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `album_photos`
--

LOCK TABLES `album_photos` WRITE;
/*!40000 ALTER TABLE `album_photos` DISABLE KEYS */;
/*!40000 ALTER TABLE `album_photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `albums`
--

DROP TABLE IF EXISTS `albums`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `albums` (
  `id` int NOT NULL AUTO_INCREMENT,
  `utilisateur_id` int NOT NULL,
  `nom` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `couverture` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_creation` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `utilisateur_id` (`utilisateur_id`),
  CONSTRAINT `albums_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `albums`
--

LOCK TABLES `albums` WRITE;
/*!40000 ALTER TABLE `albums` DISABLE KEYS */;
/*!40000 ALTER TABLE `albums` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appels`
--

DROP TABLE IF EXISTS `appels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appels` (
  `id` int NOT NULL AUTO_INCREMENT,
  `appelant_id` int NOT NULL,
  `receveur_id` int NOT NULL,
  `conversation_id` int NOT NULL,
  `type` enum('audio','video') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'audio',
  `statut` enum('sonnerie','en_cours','termine','refuse','manque') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sonnerie',
  `date_debut` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_fin` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `conversation_id` (`conversation_id`),
  KEY `idx_receveur_statut` (`receveur_id`,`statut`),
  KEY `idx_appelant` (`appelant_id`),
  CONSTRAINT `appels_ibfk_1` FOREIGN KEY (`appelant_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `appels_ibfk_2` FOREIGN KEY (`receveur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `appels_ibfk_3` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appels`
--

LOCK TABLES `appels` WRITE;
/*!40000 ALTER TABLE `appels` DISABLE KEYS */;
INSERT INTO `appels` VALUES (1,6,1,1,'video','termine','2026-03-03 14:44:35','2026-03-03 14:44:37'),(2,6,1,1,'audio','termine','2026-03-03 14:44:38','2026-03-03 14:44:41');
/*!40000 ALTER TABLE `appels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commentaires`
--

DROP TABLE IF EXISTS `commentaires`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commentaires` (
  `id` int NOT NULL AUTO_INCREMENT,
  `publication_id` int NOT NULL,
  `utilisateur_id` int NOT NULL,
  `contenu` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_commentaire` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `utilisateur_id` (`utilisateur_id`),
  KEY `idx_publication` (`publication_id`),
  CONSTRAINT `commentaires_ibfk_1` FOREIGN KEY (`publication_id`) REFERENCES `publications` (`id`) ON DELETE CASCADE,
  CONSTRAINT `commentaires_ibfk_2` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commentaires`
--

LOCK TABLES `commentaires` WRITE;
/*!40000 ALTER TABLE `commentaires` DISABLE KEYS */;
INSERT INTO `commentaires` VALUES (1,1,3,'Félicitations Jean ! C\'est un excellent résultat. Quel algorithme as-tu utilisé ?','2026-03-03 13:46:06'),(2,1,5,'Très bien ! Tu devrais penser à publier ces résultats.','2026-03-03 13:46:06'),(3,2,2,'Super Marie ! Tu vas adorer l\'expérience en entreprise !','2026-03-03 13:46:06'),(4,3,6,'dingue genial','2026-03-03 13:47:00'),(5,5,1,'suer cv','2026-03-03 14:29:52'),(6,5,1,'super cv','2026-03-03 14:29:54');
/*!40000 ALTER TABLE `commentaires` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `connexions`
--

DROP TABLE IF EXISTS `connexions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `connexions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `demandeur_id` int NOT NULL,
  `destinataire_id` int NOT NULL,
  `statut` enum('en_attente','accepte','refuse') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en_attente',
  `date_demande` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_reponse` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_connexion` (`demandeur_id`,`destinataire_id`),
  KEY `idx_demandeur` (`demandeur_id`),
  KEY `idx_destinataire` (`destinataire_id`),
  CONSTRAINT `connexions_ibfk_1` FOREIGN KEY (`demandeur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `connexions_ibfk_2` FOREIGN KEY (`destinataire_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `connexions`
--

LOCK TABLES `connexions` WRITE;
/*!40000 ALTER TABLE `connexions` DISABLE KEYS */;
INSERT INTO `connexions` VALUES (1,2,3,'accepte','2026-03-03 13:46:06','2026-03-03 13:46:06'),(2,2,4,'accepte','2026-03-03 13:46:06','2026-03-03 13:46:06'),(3,3,5,'accepte','2026-03-03 13:46:06','2026-03-03 13:46:06'),(4,4,5,'en_attente','2026-03-03 13:46:06',NULL),(5,1,6,'accepte','2026-03-03 14:31:34','2026-03-03 14:44:30'),(6,1,5,'en_attente','2026-03-03 14:31:35',NULL),(7,1,4,'en_attente','2026-03-03 14:31:37',NULL);
/*!40000 ALTER TABLE `connexions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conversation_participants`
--

DROP TABLE IF EXISTS `conversation_participants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conversation_participants` (
  `conversation_id` int NOT NULL,
  `utilisateur_id` int NOT NULL,
  `date_ajout` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`conversation_id`,`utilisateur_id`),
  KEY `utilisateur_id` (`utilisateur_id`),
  CONSTRAINT `conversation_participants_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conversation_participants_ibfk_2` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conversation_participants`
--

LOCK TABLES `conversation_participants` WRITE;
/*!40000 ALTER TABLE `conversation_participants` DISABLE KEYS */;
INSERT INTO `conversation_participants` VALUES (1,1,'2026-03-03 14:44:33'),(1,6,'2026-03-03 14:44:33');
/*!40000 ALTER TABLE `conversation_participants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conversations`
--

DROP TABLE IF EXISTS `conversations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conversations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `est_groupe` tinyint(1) DEFAULT '0',
  `date_creation` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conversations`
--

LOCK TABLES `conversations` WRITE;
/*!40000 ALTER TABLE `conversations` DISABLE KEYS */;
INSERT INTO `conversations` VALUES (1,NULL,0,'2026-03-03 14:44:33');
/*!40000 ALTER TABLE `conversations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emplois`
--

DROP TABLE IF EXISTS `emplois`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emplois` (
  `id` int NOT NULL AUTO_INCREMENT,
  `publie_par` int NOT NULL,
  `titre` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entreprise` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('cdi','cdd','stage','alternance','freelance','benevole') COLLATE utf8mb4_unicode_ci NOT NULL,
  `lieu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `salaire` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_debut` date DEFAULT NULL,
  `date_limite` date DEFAULT NULL,
  `lien_candidature` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_publication` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `actif` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `publie_par` (`publie_par`),
  KEY `idx_type` (`type`),
  KEY `idx_date` (`date_publication`),
  CONSTRAINT `emplois_ibfk_1` FOREIGN KEY (`publie_par`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emplois`
--

LOCK TABLES `emplois` WRITE;
/*!40000 ALTER TABLE `emplois` DISABLE KEYS */;
INSERT INTO `emplois` VALUES (1,1,'Développeur Full-Stack (Stage)','Startup TechParis','Nous recherchons un stagiaire développeur full-stack pour rejoindre notre équipe. Stack : React, Node.js, MongoDB. Durée : 6 mois.','stage','Paris 10e','1200€/mois','2026-04-01','2026-03-20',NULL,'rh@techparis.fr','2026-03-03 13:46:06',1),(2,1,'Ingénieur Data Science (Alternance)','BNP Paribas','Rejoignez l\'équipe Data Science de BNP Paribas en alternance. Python, R, ML requis.','alternance','Paris 9e','1500€/mois','2026-09-01','2026-06-30',NULL,'alternance@bnpparibas.com','2026-03-03 13:46:06',1),(3,5,'Enseignant Vacataire - Mathématiques','ECE Paris','L\'ECE Paris recrute des enseignants vacataires en mathématiques pour l\'année 2026-2027.','cdd','Paris 15e','Selon convention','2026-09-01','2026-05-31',NULL,'rh@ece.fr','2026-03-03 13:46:06',1);
/*!40000 ALTER TABLE `emplois` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evenements`
--

DROP TABLE IF EXISTS `evenements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evenements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `organisateur_id` int NOT NULL,
  `titre` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `lieu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_debut` datetime NOT NULL,
  `date_fin` datetime DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lien` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `est_officiel` tinyint(1) DEFAULT '0',
  `date_publication` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `organisateur_id` (`organisateur_id`),
  KEY `idx_date` (`date_debut`),
  CONSTRAINT `evenements_ibfk_1` FOREIGN KEY (`organisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evenements`
--

LOCK TABLES `evenements` WRITE;
/*!40000 ALTER TABLE `evenements` DISABLE KEYS */;
INSERT INTO `evenements` VALUES (1,1,'Portes Ouvertes ECE Paris 2026','Venez découvrir l\'ECE Paris ! Visite des locaux, rencontres avec les étudiants et les enseignants, présentation des formations.','ECE Paris - 37 Quai de Grenelle, 75015 Paris','2026-03-14 10:00:00','2026-03-14 17:00:00',NULL,NULL,1,'2026-03-03 13:46:06'),(2,1,'Forum Emploi ECE 2026','Forum annuel emploi et alternance. Plus de 50 entreprises partenaires présentes pour rencontrer les étudiants ECE.','ECE Paris - Grand Amphithéâtre','2026-03-21 09:00:00','2026-03-21 18:00:00',NULL,NULL,1,'2026-03-03 13:46:06'),(3,5,'Séminaire : Intelligence Artificielle et Éthique','Conférence sur les enjeux éthiques de l\'IA animée par Dr. Sophie Leblanc.','ECE Paris - Salle de conférence A','2026-03-10 14:00:00','2026-03-10 17:00:00',NULL,NULL,0,'2026-03-03 13:46:06');
/*!40000 ALTER TABLE `evenements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `formations`
--

DROP TABLE IF EXISTS `formations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `formations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `utilisateur_id` int NOT NULL,
  `etablissement` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `diplome` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `domaine` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_debut` date NOT NULL,
  `date_fin` date DEFAULT NULL,
  `en_cours` tinyint(1) DEFAULT '0',
  `description` text COLLATE utf8mb4_unicode_ci,
  `lieu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_utilisateur` (`utilisateur_id`),
  CONSTRAINT `formations_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `formations`
--

LOCK TABLES `formations` WRITE;
/*!40000 ALTER TABLE `formations` DISABLE KEYS */;
INSERT INTO `formations` VALUES (1,2,'ECE Paris','Diplôme d\'ingénieur','Informatique et Systèmes','2022-09-01',NULL,1,'Formation d\'ingénieur en 5 ans, spécialité Génie Informatique',NULL),(2,2,'Lycée Louis le Grand','Baccalauréat Scientifique','Mathématiques','2019-09-01','2022-06-30',0,'Bac S mention Très Bien',NULL),(3,3,'ECE Paris','Diplôme d\'ingénieur','Finance & Technologie','2021-09-01',NULL,1,'Formation en apprentissage chez BNP Paribas',NULL),(4,5,'Université Paris-Saclay','Doctorat','Mathématiques Appliquées','2015-09-01','2019-06-30',0,'Thèse sur l\'optimisation convexe',NULL);
/*!40000 ALTER TABLE `formations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `conversation_id` int NOT NULL,
  `expediteur_id` int NOT NULL,
  `contenu` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `lu` tinyint(1) DEFAULT '0',
  `date_envoi` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_conversation` (`conversation_id`),
  KEY `idx_expediteur` (`expediteur_id`),
  CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`expediteur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `utilisateur_id` int NOT NULL,
  `expediteur_id` int DEFAULT NULL,
  `type` enum('demande_ami','ami_accepte','reaction','commentaire','partage','evenement','emploi','systeme') COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `lien` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lue` tinyint(1) DEFAULT '0',
  `date_notification` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `expediteur_id` (`expediteur_id`),
  KEY `idx_utilisateur` (`utilisateur_id`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`expediteur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,2,3,'reaction','Marie Martin a réagi à votre publication.','index.php#post-1',0,'2026-03-03 13:46:06'),(2,2,5,'reaction','Sophie Leblanc a réagi à votre publication.','index.php#post-1',0,'2026-03-03 13:46:06'),(3,3,2,'commentaire','Jean Dupont a commenté votre publication.','index.php#post-2',0,'2026-03-03 13:46:06'),(4,2,3,'ami_accepte','Marie Martin a accepté votre demande de connexion.','reseau.php',0,'2026-03-03 13:46:06'),(5,5,6,'reaction','Emmanuel ZERBIB a réagi à votre publication.','index.php#post-3',0,'2026-03-03 13:46:55'),(6,5,6,'commentaire','Emmanuel ZERBIB a commenté votre publication.','index.php#post-3',0,'2026-03-03 13:47:00'),(7,6,1,'demande_ami','ECE In Administrateur souhaite se connecter avec vous.','reseau.php#section-demandes',1,'2026-03-03 14:31:34'),(8,5,1,'demande_ami','ECE In Administrateur souhaite se connecter avec vous.','reseau.php#section-demandes',0,'2026-03-03 14:31:35'),(9,4,1,'demande_ami','ECE In Administrateur souhaite se connecter avec vous.','reseau.php#section-demandes',0,'2026-03-03 14:31:37'),(10,1,6,'ami_accepte','Emmanuel ZERBIB a accepté votre invitation.','reseau.php',0,'2026-03-03 14:44:30');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projets`
--

DROP TABLE IF EXISTS `projets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `utilisateur_id` int NOT NULL,
  `titre` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `date_debut` date DEFAULT NULL,
  `date_fin` date DEFAULT NULL,
  `en_cours` tinyint(1) DEFAULT '0',
  `lien` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_utilisateur` (`utilisateur_id`),
  CONSTRAINT `projets_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projets`
--

LOCK TABLES `projets` WRITE;
/*!40000 ALTER TABLE `projets` DISABLE KEYS */;
/*!40000 ALTER TABLE `projets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `publications`
--

DROP TABLE IF EXISTS `publications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `utilisateur_id` int NOT NULL,
  `type` enum('statut','photo','video','cv','evenement','partage') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'statut',
  `contenu` text COLLATE utf8mb4_unicode_ci,
  `fichier` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lieu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `humeur` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `visibilite` enum('public','amis','prive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'public',
  `publication_originale_id` int DEFAULT NULL,
  `date_publication` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_modification` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `publication_originale_id` (`publication_originale_id`),
  KEY `idx_utilisateur` (`utilisateur_id`),
  KEY `idx_date` (`date_publication`),
  CONSTRAINT `publications_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `publications_ibfk_2` FOREIGN KEY (`publication_originale_id`) REFERENCES `publications` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publications`
--

LOCK TABLES `publications` WRITE;
/*!40000 ALTER TABLE `publications` DISABLE KEYS */;
INSERT INTO `publications` VALUES (1,2,'statut','Très content d\'avoir terminé mon projet de machine learning ! L\'algorithme atteint 95% de précision sur le jeu de données de test. 🎉',NULL,NULL,NULL,'public',NULL,'2026-03-03 13:46:06',NULL),(2,3,'statut','Première semaine d\'alternance chez BNP Paribas terminée ! L\'équipe est super et les projets sont vraiment stimulants. #FinTech #Alternance',NULL,NULL,NULL,'public',NULL,'2026-03-03 13:46:06',NULL),(3,5,'statut','Conférence sur l\'optimisation convexe à l\'École Polytechnique la semaine prochaine. Inscriptions ouvertes !',NULL,NULL,NULL,'public',NULL,'2026-03-03 13:46:06',NULL),(4,2,'statut','Qui serait intéressé par un groupe d\'étude pour les examens de fin de semestre ?',NULL,NULL,NULL,'amis',NULL,'2026-03-03 13:46:06',NULL),(5,1,'cv','je cherche une alternance....','uploads/photos/file_69a6e23ef25fc7.63077957.jpg','PAris 14eme','','public',NULL,'2026-03-03 14:29:35',NULL),(6,1,'partage','',NULL,NULL,NULL,'public',5,'2026-03-03 14:29:58',NULL),(7,1,'partage','',NULL,NULL,NULL,'public',5,'2026-03-03 14:30:00',NULL);
/*!40000 ALTER TABLE `publications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reactions`
--

DROP TABLE IF EXISTS `reactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `publication_id` int NOT NULL,
  `utilisateur_id` int NOT NULL,
  `type` enum('jaime','bravo','soutien','interessant') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'jaime',
  `date_reaction` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_reaction` (`publication_id`,`utilisateur_id`),
  KEY `utilisateur_id` (`utilisateur_id`),
  CONSTRAINT `reactions_ibfk_1` FOREIGN KEY (`publication_id`) REFERENCES `publications` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reactions_ibfk_2` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reactions`
--

LOCK TABLES `reactions` WRITE;
/*!40000 ALTER TABLE `reactions` DISABLE KEYS */;
INSERT INTO `reactions` VALUES (1,1,3,'bravo','2026-03-03 13:46:06'),(2,1,5,'interessant','2026-03-03 13:46:06'),(3,2,2,'jaime','2026-03-03 13:46:06'),(4,3,2,'interessant','2026-03-03 13:46:06'),(5,3,3,'interessant','2026-03-03 13:46:06'),(6,3,6,'jaime','2026-03-03 13:46:55'),(7,5,1,'jaime','2026-03-03 14:29:49');
/*!40000 ALTER TABLE `reactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `utilisateurs`
--

DROP TABLE IF EXISTS `utilisateurs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `utilisateurs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pseudo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mot_de_passe` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prenom` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('auteur','administrateur') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auteur',
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'assets/images/default_avatar.png',
  `image_fond` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'assets/images/default_bg.jpg',
  `titre` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biographie` text COLLATE utf8mb4_unicode_ci,
  `localisation` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `site_web` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telephone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_naissance` date DEFAULT NULL,
  `date_inscription` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `derniere_connexion` datetime DEFAULT NULL,
  `actif` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `pseudo` (`pseudo`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_email` (`email`),
  KEY `idx_pseudo` (`pseudo`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `utilisateurs`
--

LOCK TABLES `utilisateurs` WRITE;
/*!40000 ALTER TABLE `utilisateurs` DISABLE KEYS */;
INSERT INTO `utilisateurs` VALUES (1,'admin','admin@ece.fr','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Administrateur','ECE In','administrateur','uploads/avatars/profile_1.jpg','assets/images/default_bg.jpg','Administrateur ECE In','Compte administrateur du réseau social ECE In.',NULL,NULL,NULL,NULL,'2026-03-03 13:46:06','2026-03-03 14:43:52',1),(2,'jdupont','jean.dupont@edu.ece.fr','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Dupont','Jean','auteur','uploads/avatars/profile_2.jpg','assets/images/default_bg.jpg','Étudiant ING2 - Génie Informatique','Passionné de développement web et d\'intelligence artificielle.',NULL,NULL,NULL,NULL,'2026-03-03 13:46:06',NULL,1),(3,'mmartin','marie.martin@edu.ece.fr','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Martin','Marie','auteur','uploads/avatars/profile_3.jpg','assets/images/default_bg.jpg','Étudiante ING3 - Finance & Technologie','Étudiante en apprentissage chez BNP Paribas, passionnée de fintech.',NULL,NULL,NULL,NULL,'2026-03-03 13:46:06',NULL,1),(4,'lpetit','lucas.petit@edu.ece.fr','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Petit','Lucas','auteur','uploads/avatars/profile_4.jpg','assets/images/default_bg.jpg','Étudiant ING1 - Systèmes Embarqués','Fan de robotique et de systèmes embarqués.',NULL,NULL,NULL,NULL,'2026-03-03 13:46:06',NULL,1),(5,'sleblanc','sophie.leblanc@ece.fr','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Leblanc','Sophie','auteur','uploads/avatars/profile_5.jpg','assets/images/default_bg.jpg','Enseignante - Mathématiques Appliquées','Professeur à l\'ECE Paris, chercheuse en optimisation.',NULL,NULL,NULL,NULL,'2026-03-03 13:46:06',NULL,1),(6,'Manu','manu@edu.ece.fr','$2y$12$75mbOp.D2t9ndcKcfkgvB.2YgO6qYGB/kEN.o8beSvPSHWkO2Fiqq','ZERBIB','Emmanuel','auteur','uploads/avatars/profile_6.jpg','assets/images/default_bg.jpg',NULL,NULL,NULL,NULL,NULL,NULL,'2026-03-03 13:46:32','2026-03-03 14:44:26',1);
/*!40000 ALTER TABLE `utilisateurs` ENABLE KEYS */;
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

-- Dump completed on 2026-03-03 14:46:58
